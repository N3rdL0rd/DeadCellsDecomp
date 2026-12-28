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
import ui.hud.Count;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class PerkSelect extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var source: Entity;
    public var perkAllowBypass: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var hero: en.Hero;
    public var fbMain: FlowBox;
    public var title: Text;
    public var reset: Text;
    public var line: HSprite;
    public var gt: HSprite;
    public var gb: HSprite;
    public var perkMask: h2d.Mask;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var perkInter: h2d.Interactive;
    public var perkFlow: h2d.Flow;
    public var selection: h2d.TileGroup.ScaleGrid;
    public var fCount: h2d.Flow;
    public var count: Count;
    public var perks: Array<{ var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; }>;
    public var curPerkId: Int;
    public var brutFirstPerk: { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; };
    public var tactFirstPerk: { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; };
    public var survFirstPerk: { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; };
    public var neutFirstPerk: { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; };
    public var cpBaseX: Float;
    public var onClose: (Void -> Void);

    public function new(hero: en.Hero, source: Entity) {
        this.onClose = null;
        this.cpBaseX = Math.NaN;
        super(Main.ME);
        this.hero = hero;
        this.source = source;
        if (Std.is(source, en.inter.npc.PerkMaster)) {
            this.perkAllowBypass = (cast source : en.inter.npc.PerkMaster).perkAllowBypass;
        } else {
            this.perkAllowBypass = new haxe.ds.StringMap<Dynamic>();
        }
        pr.Game.ME.modalPause(false);
        pr.Game.ME.hud.hideRight(null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("perkSelect", true);
        this.fbMain = FlowBox.createBoxValidationWithBiomeParam(null, cast 8, cast 10);
        this.root.addChildAt(this.fbMain, 0);
        this.fbMain.set_isVertical(true);
        this.fbMain.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "Title", null), null, this.fbMain, null);
        var var23: Int = this.getMaxPerksHere();
        var23 -= this.hero.inventory.countItemGroup(12);
        if (var23 == 0) {
            this.title.set_text(Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null));
        } else {
            var title2: Text = this.title;
            var23 = this.getMaxPerksHere();
            var23 -= this.hero.inventory.countItemGroup(12);
            var var166: String;
            if (var23 > 1) {
                var langT: GetText;
                langT = Lang.t;
                var23 = this.getMaxPerksHere();
                var23 -= this.hero.inventory.countItemGroup(12);
                var166 = langT.get("CHOISISSEZ ::n:: MUTATIONS", { _n: var23 });
            } else {
                var166 = Lang.t.get("CHOISISSEZ 1 MUTATION", null);
            }
            title2.set_text(var166);
        }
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
        var var56: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
        var56[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de catégorie", null), cond: (null : (Void -> Bool)) };
        var56[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        var56[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var56));
        this.fCount = new h2d.Flow(null);
        this.fCount.set_horizontalAlign(h2d.FlowAlign.Right);
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconGold"), this.fCount);
        this.count.setValue(pr.Game.ME.data.money, false);
        var count2: Count = this.count;
        var get2: Int = cast(Text.COLORS.get("GO"), Int);
        count2.text.set_textColor(get2);
        this.perkMask = new h2d.Mask(0, 0, this.fbMain);
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.perkMask.addChild(this.boxScroller);
        var var77: Null<Float> = 0.5;
        var var78: Null<Float> = 0.5;
        var perkMask3: h2d.Mask = this.perkMask;
        if (var78 == null) {
            var78 = 0.0;
        }
        if (var77 == null) {
            var77 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "sliderButtonOff");
        if (perkMask3 != null) {
            perkMask3.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var77, Float);
        pivot3.centerFactorY = cast(var78, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite3.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite3;
        this.perkInter = new h2d.Interactive(0.0, 0.0, this.perkMask, null);
        this.perkInter.onWheel = function(e: hxd.Event) {
        var var39: Bool;
        var var14: HSprite;
        var pivot2: Float;
        var var53: UIBox;
        var var18: Float;
        var var66: Float;
        var var73: h2d.Flow;
        var var77: Float;
        var hSprite2: Float;
        var var85: h2d.Flow;
        var var89: Float;
        var var93: Float;
        var var96: Float;
        var var98: h2d.Flow;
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
            var39 = arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer;
        } else {
            var39 = true;
        }
        if (var39) {
            return;
        }
        if (e.wheelDelta > 0.0) {
            var perkFlowY: Float = this.perkFlow.y;
            if (!(-this.perkFlow.get_outerHeight() + this.perkMask.height < perkFlowY)) {
                if (e.wheelDelta < 1.0 && this.perkFlow.y < 0.0) {
                    var14 = this.sliderScroller;
                    pivot2 = this.boxScroller.y;
                    var53 = this.boxScroller;
                    var18 = var53.hei + Std.int(var53.padV * var53.get_pixelScale()) * 2;
                    var66 = this.perkFlow.y / (this.perkFlow.get_outerHeight() - this.perkMask.height);
                    var14.posChanged = true;
                    var14.y = pivot2 + var18 * -var66;
                    if (e.wheelDelta > 0.0) {
                        var73 = this.perkFlow;
                        var77 = this.get_pixelScale() * 20.0;
                        hSprite2 = var73.y - Std.int(var77);
                        var73.posChanged = true;
                        var73.y = hSprite2;
                    } else {
                        if (e.wheelDelta < 1.0) {
                            var85 = this.perkFlow;
                            var89 = this.get_pixelScale() * 20.0;
                            var93 = var85.y + Std.int(var89);
                            var85.posChanged = true;
                            var85.y = var93;
                        }
                    }
                    var96 = this.perkFlow.y;
                    if (var96 > 0.0) {
                        var98 = this.perkFlow;
                        var98.posChanged = true;
                        var98.y = 0.0;
                    }
                    var102 = this.perkFlow.y;
                    if (var102 < -this.perkFlow.get_outerHeight() + this.perkMask.height) {
                        var110 = this.perkFlow;
                        var111 = this.perkFlow.get_outerHeight();
                        var114 = this.perkMask.height;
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
                    _tween = Tweenie.inlineL357(var24, var127, var28, null, var119 + (var121 + Std.int(var126) * 2) * -(this.perkFlow.y / (this.perkFlow.get_outerHeight() - this.perkMask.height)), 200.0);
                }
            } else {
                var14 = this.sliderScroller;
                pivot2 = this.boxScroller.y;
                var53 = this.boxScroller;
                var18 = var53.hei + Std.int(var53.padV * var53.get_pixelScale()) * 2;
                var66 = this.perkFlow.y / (this.perkFlow.get_outerHeight() - this.perkMask.height);
                var14.posChanged = true;
                var14.y = pivot2 + var18 * -var66;
                if (e.wheelDelta > 0.0) {
                    var73 = this.perkFlow;
                    var77 = this.get_pixelScale() * 20.0;
                    hSprite2 = var73.y - Std.int(var77);
                    var73.posChanged = true;
                    var73.y = hSprite2;
                } else {
                    if (e.wheelDelta < 1.0) {
                        var85 = this.perkFlow;
                        var89 = this.get_pixelScale() * 20.0;
                        var93 = var85.y + Std.int(var89);
                        var85.posChanged = true;
                        var85.y = var93;
                    }
                }
                var96 = this.perkFlow.y;
                if (var96 > 0.0) {
                    var98 = this.perkFlow;
                    var98.posChanged = true;
                    var98.y = 0.0;
                }
                var102 = this.perkFlow.y;
                if (var102 < -this.perkFlow.get_outerHeight() + this.perkMask.height) {
                    var110 = this.perkFlow;
                    var111 = this.perkFlow.get_outerHeight();
                    var114 = this.perkMask.height;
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
                _tween = Tweenie.inlineL357(var24, var127, var28, null, var119 + (var121 + Std.int(var126) * 2) * -(this.perkFlow.y / (this.perkFlow.get_outerHeight() - this.perkMask.height)), 200.0);
            }
        } else {
            if (e.wheelDelta < 1.0 && this.perkFlow.y < 0.0) {
                var14 = this.sliderScroller;
                pivot2 = this.boxScroller.y;
                var53 = this.boxScroller;
                var18 = var53.hei + Std.int(var53.padV * var53.get_pixelScale()) * 2;
                var66 = this.perkFlow.y / (this.perkFlow.get_outerHeight() - this.perkMask.height);
                var14.posChanged = true;
                var14.y = pivot2 + var18 * -var66;
                if (e.wheelDelta > 0.0) {
                    var73 = this.perkFlow;
                    var77 = this.get_pixelScale() * 20.0;
                    hSprite2 = var73.y - Std.int(var77);
                    var73.posChanged = true;
                    var73.y = hSprite2;
                } else {
                    if (e.wheelDelta < 1.0) {
                        var85 = this.perkFlow;
                        var89 = this.get_pixelScale() * 20.0;
                        var93 = var85.y + Std.int(var89);
                        var85.posChanged = true;
                        var85.y = var93;
                    }
                }
                var96 = this.perkFlow.y;
                if (var96 > 0.0) {
                    var98 = this.perkFlow;
                    var98.posChanged = true;
                    var98.y = 0.0;
                }
                var102 = this.perkFlow.y;
                if (var102 < -this.perkFlow.get_outerHeight() + this.perkMask.height) {
                    var110 = this.perkFlow;
                    var111 = this.perkFlow.get_outerHeight();
                    var114 = this.perkMask.height;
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
                _tween = Tweenie.inlineL357(var24, var127, var28, null, var119 + (var121 + Std.int(var126) * 2) * -(this.perkFlow.y / (this.perkFlow.get_outerHeight() - this.perkMask.height)), 200.0);
            }
        }
    };
        this.perkFlow = new h2d.Flow(this.perkMask);
        this.perkFlow.set_isVertical(true);
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.perkFlow);
        this.perkFlow.getProperties(this.selection).set_isAbsolute(true);
        var var271: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>);
        for (var95 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }>)) {
            if (var95.group == 12 && this.isVisible(var95.id) && var95.droppable) {
                var271.push(var95);
            }
        }
        var perkItems: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = var271;
        var var97: ((Dynamic, Dynamic) -> Int) = (__anon_37307 == null ? null : __anon_37307);
        perkItems.sort(var97);
        this.perks = ([] : Array<{ var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; }>);
        var texts: Array<Text> = ([] : Array<Text>);
        var lines: Array<HSprite> = ([] : Array<HSprite>);
        this.addPerk(null);
        var lastGroup: String = null;
        var l: HSprite;
        for (p in perkItems) {
            if (lastGroup != p.tier1) {
                if (p.tier1 == "Brutality") {
                    texts.push(Assets.makeText(GetText.inlineL113(Lang.t, "{Mutations ::name::@BR}", { _name: Lang.getTierName(p.tier1) }), null, true, this.perkFlow));
                } else {
                    if (p.tier1 == "Tactic") {
                        texts.push(Assets.makeText(GetText.inlineL113(Lang.t, "{Mutations ::name::@TA}", { _name: Lang.getTierName(p.tier1) }), null, true, this.perkFlow));
                    } else {
                        if (p.tier1 == "Survival") {
                            texts.push(Assets.makeText(GetText.inlineL113(Lang.t, "{Mutations ::name::@SU}", { _name: Lang.getTierName(p.tier1) }), null, true, this.perkFlow));
                        } else {
                            texts.push(Assets.makeText(GetText.inlineL113(Lang.t, "Mutations Générales", null), null, true, this.perkFlow));
                        }
                    }
                }
                var perkFlow6: h2d.Flow;
                perkFlow6 = this.perkFlow;
                l = new HSprite(Assets.ui, "walterWhite");
                if (perkFlow6 != null) {
                    perkFlow6.addChild(l);
                }
                var lPivot: SpritePivot;
                lPivot = l.pivot;
                lPivot.centerFactorX = 0.0;
                lPivot.centerFactorY = 0.0;
                lPivot.usingFactor = true;
                lPivot.isUndefined = false;
                var zzSmooth2: Null<Bool> = null;
                if (zzSmooth2 != null) {
                    l.smooth = zzSmooth2;
                }
                var v02: Null<Float>;
                v02 = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "co_alphaLine";
                }
                l.alpha = cast(v02, Float);
                lines.push(l);
                lastGroup = p.tier1;
            }
            var perk: { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; };
            perk = this.addPerk(tool.InventItem.fromItem(p.id, null));
            if (this.brutFirstPerk == null && p.tier1 == "Brutality") {
                this.brutFirstPerk = perk;
            } else {
                if (this.tactFirstPerk == null && p.tier1 == "Tactic") {
                    this.tactFirstPerk = perk;
                } else {
                    if (this.survFirstPerk == null && p.tier1 == "Survival") {
                        this.survFirstPerk = perk;
                    } else {
                        if (this.neutFirstPerk == null && p.tier1 == null) {
                            this.neutFirstPerk = perk;
                        }
                    }
                }
            }
        }
        this.perkFlow.onBeforeReflow = () -> {
        this.perkFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var28: Int = 0;
        while (true) {
            var length2: Int = texts.length;
            if (var28 >= length2) {
                break;
            }
            var t: Text = texts[var28];
            var28++;
            t.onResize();
            var var31: PerkSelect = this;
            var pixelScale: (Void -> Float) = var31.get_pixelScale;
            var pixelScale2: Float = var31.get_pixelScale();
            var var9: Int = Std.int(pixelScale2 * 5.0);
            var var35: PerkSelect = this;
            var perkFlow2: h2d.Flow = var35.perkFlow;
            var35.perkFlow.getProperties(t).paddingLeft = var9;
        }
        var var36: Int = 0;
        while (true) {
            var length3: Int = lines.length;
            if (var36 >= length3) {
                break;
            }
            var l: HSprite = lines[var36];
            var36++;
            var var43: PerkSelect = this;
            var perkMask2: h2d.Mask = var43.perkMask;
            var perkMaskWidth: Int = var43.perkMask.width;
            var var45: PerkSelect = this;
            var pixelScale3: (Void -> Float) = var45.get_pixelScale;
            var pixelScale4: Float = var45.get_pixelScale();
            var var51: Float = perkMaskWidth - Std.int(pixelScale4 * 6.0);
            l.posChanged = true;
            l.scaleX = var51;
            var pivot2: PerkSelect = this;
            var pixelScale5: (Void -> Float) = pivot2.get_pixelScale;
            var pixelScale6: Float = pivot2.get_pixelScale();
            l.posChanged = true;
            l.scaleY = pixelScale6;
            var var56: PerkSelect = this;
            var pixelScale7: (Void -> Float) = var56.get_pixelScale;
            var pixelScale8: Float = var56.get_pixelScale();
            var var61: Int = Std.int(pixelScale8 * 3.0);
            var var62: PerkSelect = this;
            var perkFlow3: h2d.Flow = var62.perkFlow;
            var properties2: h2d.Flow.FlowProperties = var62.perkFlow.getProperties(l);
            properties2.paddingLeft = var61;
            var var65: PerkSelect = this;
            var pixelScale9: (Void -> Float) = var65.get_pixelScale;
            var pixelScale10: Float = var65.get_pixelScale();
            var var69: Int = Std.int(pixelScale10 * 3.0);
            var var70: PerkSelect = this;
            var perkFlow4: h2d.Flow = var70.perkFlow;
            var properties3: h2d.Flow.FlowProperties = var70.perkFlow.getProperties(l);
            var var73: PerkSelect = this;
            var perkFlow5: h2d.Flow = var73.perkFlow;
            var properties: h2d.Flow.FlowProperties = var73.perkFlow.getProperties(l);
            properties.paddingTop = var69;
            properties3.paddingBottom = var69;
        }
        for (p in this.perks) {
            p.fb.reflow();
        }
        return;
    };
        var var370: Null<Int> = 0;
        var var372: Null<Float> = cast 0;
        var var108: Null<Float> = cast 0;
        if (var108 == null) {
            var108 = 0.0;
        }
        if (var372 == null) {
            var372 = 0.0;
        }
        if (var370 == null) {
            var370 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "gradientTop", var370);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var372, Float);
        pivot4.centerFactorY = cast(var108, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.gt = hSprite2;
        var gt2: HSprite = this.gt;
        gt2.posChanged = true;
        gt2.rotation = Math.PI / 2.0;
        var gtColor: h3d.Vector = this.gt.color;
        var var397: Null<Float> = 1.0;
        if (var397 == null) {
            var397 = 1.0;
        }
        var var93: Int = Std.int(cast(var397, Float) * 255.0) << 24 | 1383997;
        gtColor.x = (var93 >> 16 & 255) / 255.0;
        gtColor.y = (var93 >> 8 & 255) / 255.0;
        gtColor.z = (var93 & 255) / 255.0;
        gtColor.w = (var93 >>> 24) / 255.0;
        var var426: Null<Int> = 0;
        var var428: Null<Float> = cast 0;
        var var430: Null<Float> = cast 0;
        if (var430 == null) {
            var430 = 0.0;
        }
        if (var428 == null) {
            var428 = 0.0;
        }
        if (var426 == null) {
            var426 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "gradientTop", var426);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var428, Float);
        pivot5.centerFactorY = cast(var430, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite4.smooth = zzSmooth4;
        }
        this.gb = hSprite4;
        var gb2: HSprite = this.gb;
        gb2.posChanged = true;
        gb2.rotation = -Math.PI / 2.0;
        var gbColor: h3d.Vector = this.gb.color;
        var var455: Null<Float> = 1.0;
        if (var455 == null) {
            var455 = 1.0;
        }
        var var464: Int = Std.int(cast(var455, Float) * 255.0) << 24 | 1383997;
        gbColor.x = (var464 >> 16 & 255) / 255.0;
        gbColor.y = (var464 >> 8 & 255) / 255.0;
        gbColor.z = (var464 & 255) / 255.0;
        gbColor.w = (var464 >>> 24) / 255.0;
        this.curPerkId = 0;
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.onResize();
        var fbMain3: FlowBox = this.fbMain;
        var var495: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fbMain3.posChanged = true;
        fbMain3.y -= var495;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        
        
        
        

        var fbMainY: Float = this.fbMain.y;
        var var509: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fbMain.y; }, function(_setV: Dynamic) {
        var arg0FbMain: FlowBox = this.fbMain;
        arg0FbMain.posChanged = true;
        arg0FbMain.y = cast(_setV, Float);
    }, null, fbMainY + var509, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        
        
        

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.fCount.alpha; }, function(_setV: Dynamic): Void { this.fCount.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
        var arg0Tw2: Tweenie = this.tw;
        var var16: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var19 = var18;
        _tween = Tweenie.inlineL357(arg0Tw2, var17, var19, null, 1.0, 100.0);
    };
    }

    public function addPerk(ii: tool.InventItem): { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; } {
        var var23: String;
        var langT: GetText;
        var iiKind2: tool.InventItemKind;
        var onlyName: String;
        var var233: String;
        var var38: String;
        var onlyName2: String;
        var var241: String;
        var onlyName3: String;
        var var250: String;
        var onlyName4: String;
        var var259: String;
        var onlyName5: String;
        var var269: String;
        var onlyName6: String;
        var var278: String;
        var onlyName7: String;
        var var287: String;
        var onlyName8: String;
        var var296: String;
        var onlyName9: String;
        var var305: String;
        var onlyName10: String;
        var var314: String;
        var onlyName11: String;
        var var323: String;
        var onlyName12: String;
        var var332: String;
        var langT2: GetText;
        var iiKind3: tool.InventItemKind;
        var onlyName13: String;
        var var350: String;
        var var39: String;
        var onlyName14: String;
        var var358: String;
        var onlyName15: String;
        var var367: String;
        var onlyName16: String;
        var var376: String;
        var onlyName17: String;
        var var386: String;
        var onlyName18: String;
        var var395: String;
        var onlyName19: String;
        var var404: String;
        var onlyName20: String;
        var var413: String;
        var onlyName21: String;
        var var422: String;
        var onlyName22: String;
        var var431: String;
        var onlyName23: String;
        var var440: String;
        var onlyName24: String;
        var var449: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var var72: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind5: tool.InventItemKind;
        var tier12: String;
        var langT3: GetText;
        var iiKind6: tool.InventItemKind;
        var onlyName25: String;
        var var506: String;
        var var40: String;
        var onlyName26: String;
        var var514: String;
        var onlyName27: String;
        var var523: String;
        var onlyName28: String;
        var var532: String;
        var onlyName29: String;
        var var542: String;
        var onlyName30: String;
        var var551: String;
        var onlyName31: String;
        var var560: String;
        var onlyName32: String;
        var var569: String;
        var onlyName33: String;
        var var578: String;
        var onlyName34: String;
        var var587: String;
        var onlyName35: String;
        var var596: String;
        var onlyName36: String;
        var var605: String;
        var langT4: GetText;
        var iiKind7: tool.InventItemKind;
        var onlyName37: String;
        var var623: String;
        var onlyName38: String;
        var var632: String;
        var onlyName39: String;
        var var641: String;
        var onlyName40: String;
        var var650: String;
        var onlyName41: String;
        var var660: String;
        var onlyName42: String;
        var var669: String;
        var onlyName43: String;
        var var678: String;
        var onlyName44: String;
        var var687: String;
        var onlyName45: String;
        var var696: String;
        var onlyName46: String;
        var var705: String;
        var onlyName47: String;
        var var714: String;
        var onlyName48: String;
        var var723: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind8: tool.InventItemKind;
        var var99: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind9: tool.InventItemKind;
        var langT5: GetText;
        var iiKind10: tool.InventItemKind;
        var onlyName49: String;
        var var787: String;
        var onlyName50: String;
        var var796: String;
        var onlyName51: String;
        var var805: String;
        var onlyName52: String;
        var var814: String;
        var onlyName53: String;
        var var824: String;
        var onlyName54: String;
        var var833: String;
        var onlyName55: String;
        var var842: String;
        var onlyName56: String;
        var var851: String;
        var onlyName57: String;
        var var860: String;
        var onlyName58: String;
        var var869: String;
        var onlyName59: String;
        var var878: String;
        var onlyName60: String;
        var var887: String;
        var langT6: GetText;
        var iiKind11: tool.InventItemKind;
        var onlyName61: String;
        var var905: String;
        var onlyName62: String;
        var var914: String;
        var onlyName63: String;
        var var923: String;
        var onlyName64: String;
        var var932: String;
        var onlyName65: String;
        var var942: String;
        var onlyName66: String;
        var var951: String;
        var onlyName67: String;
        var var960: String;
        var onlyName68: String;
        var var969: String;
        var onlyName69: String;
        var var978: String;
        var onlyName70: String;
        var var987: String;
        var onlyName71: String;
        var var996: String;
        var onlyName72: String;
        var var1005: String;
        var langT7: GetText;
        var iiKind12: tool.InventItemKind;
        var onlyName73: String;
        var var1023: String;
        var onlyName74: String;
        var var1032: String;
        var onlyName75: String;
        var var1041: String;
        var onlyName76: String;
        var var1050: String;
        var onlyName77: String;
        var var1060: String;
        var onlyName78: String;
        var var1069: String;
        var onlyName79: String;
        var var1078: String;
        var onlyName80: String;
        var var1087: String;
        var onlyName81: String;
        var var1096: String;
        var onlyName82: String;
        var var1105: String;
        var onlyName83: String;
        var var1114: String;
        var onlyName84: String;
        var var1123: String;
        var iiKind13: tool.InventItemKind;
        var onlyName85: String;
        var var1138: String;
        var onlyName86: String;
        var var1147: String;
        var onlyName87: String;
        var var1156: String;
        var onlyName88: String;
        var var1165: String;
        var onlyName89: String;
        var var1175: String;
        var onlyName90: String;
        var var1184: String;
        var onlyName91: String;
        var var1193: String;
        var onlyName92: String;
        var var1202: String;
        var onlyName93: String;
        var var1211: String;
        var onlyName94: String;
        var var1220: String;
        var onlyName95: String;
        var var1229: String;
        var onlyName96: String;
        var var1238: String;
        var langT8: GetText;
        var iiKind14: tool.InventItemKind;
        var onlyName97: String;
        var var1251: String;
        var onlyName98: String;
        var var1260: String;
        var onlyName99: String;
        var var1269: String;
        var onlyName100: String;
        var var1278: String;
        var onlyName101: String;
        var var1288: String;
        var onlyName102: String;
        var var1297: String;
        var onlyName103: String;
        var var1306: String;
        var onlyName104: String;
        var var1315: String;
        var onlyName105: String;
        var var1324: String;
        var onlyName106: String;
        var var1333: String;
        var onlyName107: String;
        var var1342: String;
        var onlyName108: String;
        var var1351: String;
        var langT9: GetText;
        var iiKind15: tool.InventItemKind;
        var onlyName109: String;
        var var1369: String;
        var onlyName110: String;
        var var1378: String;
        var onlyName111: String;
        var var1387: String;
        var onlyName112: String;
        var var1396: String;
        var onlyName113: String;
        var var1406: String;
        var onlyName114: String;
        var var1415: String;
        var onlyName115: String;
        var var1424: String;
        var onlyName116: String;
        var var1433: String;
        var onlyName117: String;
        var var1442: String;
        var onlyName118: String;
        var var1451: String;
        var onlyName119: String;
        var var1460: String;
        var onlyName120: String;
        var var1469: String;
        var langT10: GetText;
        var iiKind16: tool.InventItemKind;
        var onlyName121: String;
        var var1487: String;
        var onlyName122: String;
        var var1496: String;
        var onlyName123: String;
        var var1505: String;
        var onlyName124: String;
        var var1514: String;
        var onlyName125: String;
        var var1524: String;
        var onlyName126: String;
        var var1533: String;
        var onlyName127: String;
        var var1542: String;
        var onlyName128: String;
        var var1551: String;
        var onlyName129: String;
        var var1560: String;
        var onlyName130: String;
        var var1569: String;
        var onlyName131: String;
        var var1578: String;
        var onlyName132: String;
        var var1587: String;
        var iiKind17: tool.InventItemKind;
        var onlyName133: String;
        var var1602: String;
        var onlyName134: String;
        var var1611: String;
        var onlyName135: String;
        var var1620: String;
        var onlyName136: String;
        var var1629: String;
        var onlyName137: String;
        var var1639: String;
        var onlyName138: String;
        var var1648: String;
        var onlyName139: String;
        var var1657: String;
        var onlyName140: String;
        var var1666: String;
        var onlyName141: String;
        var var1675: String;
        var onlyName142: String;
        var var1684: String;
        var onlyName143: String;
        var var1693: String;
        var onlyName144: String;
        var var1702: String;
        var fbPerk: FlowBox = FlowBox.createBoxMain(this.perkFlow, (ii != null ? 5 : 10), 5, 0);
        fbPerk.set_verticalAlign(h2d.FlowAlign.Middle);
        fbPerk.box.alpha = 0.2;
        fbPerk.set_enableInteractive(true);
        fbPerk.interactive.set_cursor(hxd.Cursor.Button);
        fbPerk.interactive.propagateEvents = true;
        var perk: { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; } = { fb: fbPerk, ii: ii, canBeSelected: null };
        this.perks.push(perk);
        fbPerk.interactive.onMove = (this_) -> {
        var indexOf2: Int = this.perks.indexOf(perk, null);
        this.select(indexOf2, false, false);
        return;
    };
        fbPerk.interactive.onClick = (this_) -> {
        var indexOf2: Int = this.perks.indexOf(perk, null);
        this.select(indexOf2, false, false);
        this.onValidate();
        return;
    };
        if (ii != null) {
            var iiKind: tool.InventItemKind = ii.kind;
            switch (iiKind) {
                case Weapon(enumParam1728):
                    var23 = enumParam1728;
                case Active(enumParam1729):
                    var23 = enumParam1729;
                case Talisman(enumParam1730):
                    var23 = enumParam1730;
                case BagItem(enumParam1731):
                    var23 = enumParam1731;
                case __D_Passive:
                    var23 = null;
                case Consumable(enumParam1732):
                    var23 = enumParam1732;
                case PreciousLoot(enumParam1733):
                    var23 = enumParam1733;
                case Meta(enumParam1734):
                    var23 = enumParam1734;
                case Perk(enumParam1735):
                    var23 = enumParam1735;
                case Skin(enumParam1736):
                    var23 = enumParam1736;
                case Head(enumParam1737):
                    var23 = enumParam1737;
                case Aspect(enumParam1738):
                    var23 = enumParam1738;
                case BossRushStatueUnlock(enumParam1739):
                    var23 = enumParam1739;
            }
            var icon: Icon = Icon.createItemIcon(var23, fbPerk);
            var tName: Text = new Text(fbPerk, true, null);
            var var24: String;
            var rtTier:String = null;
            var rtBatchNames = false;
            if (ii.hasAffix("Legendary")) {
                var langT = Lang.t;
                var iiKind2 = ii.kind;
                var var38:String;
                switch (iiKind2) {
                    case Weapon(rtValue):
                        var onlyName = ii.getOnlyName(rtBatchNames);
                        var var233: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var233 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var233 = rtSuffix;
                        }
                        var38 = (onlyName : LocaleString).add(var233);
                    case Active(rtValue):
                        var onlyName2 = ii.getOnlyName(rtBatchNames);
                        var var241: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var241 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var241 = rtSuffix;
                        }
                        var38 = (onlyName2 : LocaleString).add(var241);
                    case Talisman(rtValue):
                        var onlyName3 = ii.getOnlyName(rtBatchNames);
                        var var250: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var250 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var250 = rtSuffix;
                        }
                        var38 = (onlyName3 : LocaleString).add(var250);
                    case BagItem(rtValue):
                        var onlyName4 = ii.getOnlyName(rtBatchNames);
                        var var259: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var259 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var259 = rtSuffix;
                        }
                        var38 = (onlyName4 : LocaleString).add(var259);
                    case __D_Passive:
                        var38 = "";
                    case Consumable(rtValue):
                        var onlyName5 = ii.getOnlyName(rtBatchNames);
                        var var269: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var269 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var269 = rtSuffix;
                        }
                        var38 = (onlyName5 : LocaleString).add(var269);
                    case PreciousLoot(rtValue):
                        var onlyName6 = ii.getOnlyName(rtBatchNames);
                        var var278: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var278 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var278 = rtSuffix;
                        }
                        var38 = (onlyName6 : LocaleString).add(var278);
                    case Meta(rtValue):
                        var onlyName7 = ii.getOnlyName(rtBatchNames);
                        var var287: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var287 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var287 = rtSuffix;
                        }
                        var38 = (onlyName7 : LocaleString).add(var287);
                    case Perk(rtValue):
                        var onlyName8 = ii.getOnlyName(rtBatchNames);
                        var var296: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var296 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var296 = rtSuffix;
                        }
                        var38 = (onlyName8 : LocaleString).add(var296);
                    case Skin(rtValue):
                        var onlyName9 = ii.getOnlyName(rtBatchNames);
                        var var305: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var305 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var305 = rtSuffix;
                        }
                        var38 = (onlyName9 : LocaleString).add(var305);
                    case Head(rtValue):
                        var onlyName10 = ii.getOnlyName(rtBatchNames);
                        var var314: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var314 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var314 = rtSuffix;
                        }
                        var38 = (onlyName10 : LocaleString).add(var314);
                    case Aspect(rtValue):
                        var onlyName11 = ii.getOnlyName(rtBatchNames);
                        var var323: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var323 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var323 = rtSuffix;
                        }
                        var38 = (onlyName11 : LocaleString).add(var323);
                    case BossRushStatueUnlock(rtValue):
                        var onlyName12 = ii.getOnlyName(rtBatchNames);
                        var var332: String;
                        if (ii.hasLevels()) {
                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                            var332 = rtSuffix;
                        } else {
                            var rtSuffix = "";
                            var332 = rtSuffix;
                        }
                        var38 = (onlyName12 : LocaleString).add(var332);
                }
                var24 = langT.untranslated("{" + var38 + "@LE}");
            } else {
                if (ii.hasAffix("Colorless")) {
                    var langT2 = Lang.t;
                    var iiKind3 = ii.kind;
                    var var39:String;
                    switch (iiKind3) {
                        case Weapon(rtValue):
                            var onlyName13 = ii.getOnlyName(rtBatchNames);
                            var var350: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var350 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var350 = rtSuffix;
                            }
                            var39 = (onlyName13 : LocaleString).add(var350);
                        case Active(rtValue):
                            var onlyName14 = ii.getOnlyName(rtBatchNames);
                            var var358: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var358 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var358 = rtSuffix;
                            }
                            var39 = (onlyName14 : LocaleString).add(var358);
                        case Talisman(rtValue):
                            var onlyName15 = ii.getOnlyName(rtBatchNames);
                            var var367: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var367 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var367 = rtSuffix;
                            }
                            var39 = (onlyName15 : LocaleString).add(var367);
                        case BagItem(rtValue):
                            var onlyName16 = ii.getOnlyName(rtBatchNames);
                            var var376: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var376 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var376 = rtSuffix;
                            }
                            var39 = (onlyName16 : LocaleString).add(var376);
                        case __D_Passive:
                            var39 = "";
                        case Consumable(rtValue):
                            var onlyName17 = ii.getOnlyName(rtBatchNames);
                            var var386: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var386 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var386 = rtSuffix;
                            }
                            var39 = (onlyName17 : LocaleString).add(var386);
                        case PreciousLoot(rtValue):
                            var onlyName18 = ii.getOnlyName(rtBatchNames);
                            var var395: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var395 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var395 = rtSuffix;
                            }
                            var39 = (onlyName18 : LocaleString).add(var395);
                        case Meta(rtValue):
                            var onlyName19 = ii.getOnlyName(rtBatchNames);
                            var var404: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var404 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var404 = rtSuffix;
                            }
                            var39 = (onlyName19 : LocaleString).add(var404);
                        case Perk(rtValue):
                            var onlyName20 = ii.getOnlyName(rtBatchNames);
                            var var413: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var413 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var413 = rtSuffix;
                            }
                            var39 = (onlyName20 : LocaleString).add(var413);
                        case Skin(rtValue):
                            var onlyName21 = ii.getOnlyName(rtBatchNames);
                            var var422: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var422 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var422 = rtSuffix;
                            }
                            var39 = (onlyName21 : LocaleString).add(var422);
                        case Head(rtValue):
                            var onlyName22 = ii.getOnlyName(rtBatchNames);
                            var var431: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var431 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var431 = rtSuffix;
                            }
                            var39 = (onlyName22 : LocaleString).add(var431);
                        case Aspect(rtValue):
                            var onlyName23 = ii.getOnlyName(rtBatchNames);
                            var var440: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var440 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var440 = rtSuffix;
                            }
                            var39 = (onlyName23 : LocaleString).add(var440);
                        case BossRushStatueUnlock(rtValue):
                            var onlyName24 = ii.getOnlyName(rtBatchNames);
                            var var449: String;
                            if (ii.hasLevels()) {
                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                var449 = rtSuffix;
                            } else {
                                var rtSuffix = "";
                                var449 = rtSuffix;
                            }
                            var39 = (onlyName24 : LocaleString).add(var449);
                    }
                    var24 = langT2.untranslated("{" + var39 + "@CL}");
                } else {
                    var var72:Bool;
                    if (rtTier == null) {
                        if (ii._itemData == null) {
                            var dataItem = Data.item;
                            var iiKind4 = ii.kind;
                            var var38:String;
                            switch (iiKind4) {
                                case Weapon(var458):
                                    var38 = var458;
                                case Active(var459):
                                    var38 = var459;
                                case Talisman(var460):
                                    var38 = var460;
                                case BagItem(var461):
                                    var38 = var461;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(var463):
                                    var38 = var463;
                                case PreciousLoot(var464):
                                    var38 = var464;
                                case Meta(var465):
                                    var38 = var465;
                                case Perk(var466):
                                    var38 = var466;
                                case Skin(var467):
                                    var38 = var467;
                                case Head(var468):
                                    var38 = var468;
                                case Aspect(var469):
                                    var38 = var469;
                                case BossRushStatueUnlock(var470):
                                    var38 = var470;
                            }
                            ii._itemData = dataItem.byId.get(var38);
                        }
                        var72 = ii._itemData.tier1 != null;
                    } else {
                        var72 = false;
                    }
                    if (var72) {
                        if (ii._itemData == null) {
                            var dataItem2 = Data.item;
                            var iiKind5 = ii.kind;
                            var var38:String;
                            switch (iiKind5) {
                                case Weapon(var478):
                                    var38 = var478;
                                case Active(var479):
                                    var38 = var479;
                                case Talisman(var480):
                                    var38 = var480;
                                case BagItem(var481):
                                    var38 = var481;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(var483):
                                    var38 = var483;
                                case PreciousLoot(var484):
                                    var38 = var484;
                                case Meta(var485):
                                    var38 = var485;
                                case Perk(var486):
                                    var38 = var486;
                                case Skin(var487):
                                    var38 = var487;
                                case Head(var488):
                                    var38 = var488;
                                case Aspect(var489):
                                    var38 = var489;
                                case BossRushStatueUnlock(var490):
                                    var38 = var490;
                            }
                            ii._itemData = dataItem2.byId.get(var38);
                        }
                        var tier12 = ii._itemData.tier1;
                        var rtInner = false;
                        if (ii.hasAffix("Legendary")) {
                            var langT3 = Lang.t;
                            var iiKind6 = ii.kind;
                            var var40:String;
                            switch (iiKind6) {
                                case Weapon(rtValue):
                                    var onlyName25 = ii.getOnlyName(rtInner);
                                    var var506: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var506 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var506 = rtSuffix;
                                    }
                                    var40 = (onlyName25 : LocaleString).add(var506);
                                case Active(rtValue):
                                    var onlyName26 = ii.getOnlyName(rtInner);
                                    var var514: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var514 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var514 = rtSuffix;
                                    }
                                    var40 = (onlyName26 : LocaleString).add(var514);
                                case Talisman(rtValue):
                                    var onlyName27 = ii.getOnlyName(rtInner);
                                    var var523: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var523 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var523 = rtSuffix;
                                    }
                                    var40 = (onlyName27 : LocaleString).add(var523);
                                case BagItem(rtValue):
                                    var onlyName28 = ii.getOnlyName(rtInner);
                                    var var532: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var532 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var532 = rtSuffix;
                                    }
                                    var40 = (onlyName28 : LocaleString).add(var532);
                                case __D_Passive:
                                    var40 = "";
                                case Consumable(rtValue):
                                    var onlyName29 = ii.getOnlyName(rtInner);
                                    var var542: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var542 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var542 = rtSuffix;
                                    }
                                    var40 = (onlyName29 : LocaleString).add(var542);
                                case PreciousLoot(rtValue):
                                    var onlyName30 = ii.getOnlyName(rtInner);
                                    var var551: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var551 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var551 = rtSuffix;
                                    }
                                    var40 = (onlyName30 : LocaleString).add(var551);
                                case Meta(rtValue):
                                    var onlyName31 = ii.getOnlyName(rtInner);
                                    var var560: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var560 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var560 = rtSuffix;
                                    }
                                    var40 = (onlyName31 : LocaleString).add(var560);
                                case Perk(rtValue):
                                    var onlyName32 = ii.getOnlyName(rtInner);
                                    var var569: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var569 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var569 = rtSuffix;
                                    }
                                    var40 = (onlyName32 : LocaleString).add(var569);
                                case Skin(rtValue):
                                    var onlyName33 = ii.getOnlyName(rtInner);
                                    var var578: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var578 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var578 = rtSuffix;
                                    }
                                    var40 = (onlyName33 : LocaleString).add(var578);
                                case Head(rtValue):
                                    var onlyName34 = ii.getOnlyName(rtInner);
                                    var var587: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var587 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var587 = rtSuffix;
                                    }
                                    var40 = (onlyName34 : LocaleString).add(var587);
                                case Aspect(rtValue):
                                    var onlyName35 = ii.getOnlyName(rtInner);
                                    var var596: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var596 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var596 = rtSuffix;
                                    }
                                    var40 = (onlyName35 : LocaleString).add(var596);
                                case BossRushStatueUnlock(rtValue):
                                    var onlyName36 = ii.getOnlyName(rtInner);
                                    var var605: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var605 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var605 = rtSuffix;
                                    }
                                    var40 = (onlyName36 : LocaleString).add(var605);
                            }
                            var24 = langT3.untranslated("{" + var40 + "@LE}");
                        } else {
                            if (ii.hasAffix("Colorless")) {
                                var langT4 = Lang.t;
                                var iiKind7 = ii.kind;
                                var var40:String;
                                switch (iiKind7) {
                                    case Weapon(rtValue):
                                        var onlyName37 = ii.getOnlyName(rtInner);
                                        var var623: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var623 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var623 = rtSuffix;
                                        }
                                        var40 = (onlyName37 : LocaleString).add(var623);
                                    case Active(rtValue):
                                        var onlyName38 = ii.getOnlyName(rtInner);
                                        var var632: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var632 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var632 = rtSuffix;
                                        }
                                        var40 = (onlyName38 : LocaleString).add(var632);
                                    case Talisman(rtValue):
                                        var onlyName39 = ii.getOnlyName(rtInner);
                                        var var641: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var641 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var641 = rtSuffix;
                                        }
                                        var40 = (onlyName39 : LocaleString).add(var641);
                                    case BagItem(rtValue):
                                        var onlyName40 = ii.getOnlyName(rtInner);
                                        var var650: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var650 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var650 = rtSuffix;
                                        }
                                        var40 = (onlyName40 : LocaleString).add(var650);
                                    case __D_Passive:
                                        var40 = "";
                                    case Consumable(rtValue):
                                        var onlyName41 = ii.getOnlyName(rtInner);
                                        var var660: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var660 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var660 = rtSuffix;
                                        }
                                        var40 = (onlyName41 : LocaleString).add(var660);
                                    case PreciousLoot(rtValue):
                                        var onlyName42 = ii.getOnlyName(rtInner);
                                        var var669: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var669 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var669 = rtSuffix;
                                        }
                                        var40 = (onlyName42 : LocaleString).add(var669);
                                    case Meta(rtValue):
                                        var onlyName43 = ii.getOnlyName(rtInner);
                                        var var678: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var678 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var678 = rtSuffix;
                                        }
                                        var40 = (onlyName43 : LocaleString).add(var678);
                                    case Perk(rtValue):
                                        var onlyName44 = ii.getOnlyName(rtInner);
                                        var var687: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var687 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var687 = rtSuffix;
                                        }
                                        var40 = (onlyName44 : LocaleString).add(var687);
                                    case Skin(rtValue):
                                        var onlyName45 = ii.getOnlyName(rtInner);
                                        var var696: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var696 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var696 = rtSuffix;
                                        }
                                        var40 = (onlyName45 : LocaleString).add(var696);
                                    case Head(rtValue):
                                        var onlyName46 = ii.getOnlyName(rtInner);
                                        var var705: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var705 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var705 = rtSuffix;
                                        }
                                        var40 = (onlyName46 : LocaleString).add(var705);
                                    case Aspect(rtValue):
                                        var onlyName47 = ii.getOnlyName(rtInner);
                                        var var714: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var714 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var714 = rtSuffix;
                                        }
                                        var40 = (onlyName47 : LocaleString).add(var714);
                                    case BossRushStatueUnlock(rtValue):
                                        var onlyName48 = ii.getOnlyName(rtInner);
                                        var var723: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var723 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var723 = rtSuffix;
                                        }
                                        var40 = (onlyName48 : LocaleString).add(var723);
                                }
                                var24 = langT4.untranslated("{" + var40 + "@CL}");
                            } else {
                                var var99:Bool;
                                if (tier12 == null) {
                                    if (ii._itemData == null) {
                                        var dataItem3 = Data.item;
                                        var iiKind8 = ii.kind;
                                        var var39:String;
                                        switch (iiKind8) {
                                            case Weapon(var735):
                                                var39 = var735;
                                            case Active(var736):
                                                var39 = var736;
                                            case Talisman(var737):
                                                var39 = var737;
                                            case BagItem(var738):
                                                var39 = var738;
                                            case __D_Passive:
                                                var39 = null;
                                            case Consumable(var740):
                                                var39 = var740;
                                            case PreciousLoot(var741):
                                                var39 = var741;
                                            case Meta(var742):
                                                var39 = var742;
                                            case Perk(var743):
                                                var39 = var743;
                                            case Skin(var744):
                                                var39 = var744;
                                            case Head(var745):
                                                var39 = var745;
                                            case Aspect(var746):
                                                var39 = var746;
                                            case BossRushStatueUnlock(var747):
                                                var39 = var747;
                                        }
                                        ii._itemData = dataItem3.byId.get(var39);
                                    }
                                    var99 = ii._itemData.tier1 != null;
                                } else {
                                    var99 = false;
                                }
                                if (var99) {
                                    if (ii._itemData == null) {
                                        var dataItem4 = Data.item;
                                        var iiKind9 = ii.kind;
                                        var var39:String;
                                        switch (iiKind9) {
                                            case Weapon(enumParam1740):
                                                var39 = enumParam1740;
                                            case Active(enumParam1741):
                                                var39 = enumParam1741;
                                            case Talisman(enumParam1742):
                                                var39 = enumParam1742;
                                            case BagItem(enumParam1743):
                                                var39 = enumParam1743;
                                            case __D_Passive:
                                                var39 = null;
                                            case Consumable(enumParam1744):
                                                var39 = enumParam1744;
                                            case PreciousLoot(enumParam1745):
                                                var39 = enumParam1745;
                                            case Meta(enumParam1746):
                                                var39 = enumParam1746;
                                            case Perk(enumParam1747):
                                                var39 = enumParam1747;
                                            case Skin(enumParam1748):
                                                var39 = enumParam1748;
                                            case Head(enumParam1749):
                                                var39 = enumParam1749;
                                            case Aspect(enumParam1750):
                                                var39 = enumParam1750;
                                            case BossRushStatueUnlock(enumParam1751):
                                                var39 = enumParam1751;
                                        }
                                        ii._itemData = dataItem4.byId.get(var39);
                                    }
                                    var24 = ii.getHtmlName(ii._itemData.tier1);
                                } else {
                                    if (tier12 == "Brutality") {
                                        var langT5 = Lang.t;
                                        var iiKind10 = ii.kind;
                                        var var40:String;
                                        switch (iiKind10) {
                                            case Weapon(rtValue):
                                                var onlyName49 = ii.getOnlyName(rtInner);
                                                var var787: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var787 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var787 = rtSuffix;
                                                }
                                                var40 = (onlyName49 : LocaleString).add(var787);
                                            case Active(rtValue):
                                                var onlyName50 = ii.getOnlyName(rtInner);
                                                var var796: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var796 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var796 = rtSuffix;
                                                }
                                                var40 = (onlyName50 : LocaleString).add(var796);
                                            case Talisman(rtValue):
                                                var onlyName51 = ii.getOnlyName(rtInner);
                                                var var805: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var805 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var805 = rtSuffix;
                                                }
                                                var40 = (onlyName51 : LocaleString).add(var805);
                                            case BagItem(rtValue):
                                                var onlyName52 = ii.getOnlyName(rtInner);
                                                var var814: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var814 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var814 = rtSuffix;
                                                }
                                                var40 = (onlyName52 : LocaleString).add(var814);
                                            case __D_Passive:
                                                var40 = "";
                                            case Consumable(rtValue):
                                                var onlyName53 = ii.getOnlyName(rtInner);
                                                var var824: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var824 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var824 = rtSuffix;
                                                }
                                                var40 = (onlyName53 : LocaleString).add(var824);
                                            case PreciousLoot(rtValue):
                                                var onlyName54 = ii.getOnlyName(rtInner);
                                                var var833: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var833 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var833 = rtSuffix;
                                                }
                                                var40 = (onlyName54 : LocaleString).add(var833);
                                            case Meta(rtValue):
                                                var onlyName55 = ii.getOnlyName(rtInner);
                                                var var842: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var842 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var842 = rtSuffix;
                                                }
                                                var40 = (onlyName55 : LocaleString).add(var842);
                                            case Perk(rtValue):
                                                var onlyName56 = ii.getOnlyName(rtInner);
                                                var var851: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var851 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var851 = rtSuffix;
                                                }
                                                var40 = (onlyName56 : LocaleString).add(var851);
                                            case Skin(rtValue):
                                                var onlyName57 = ii.getOnlyName(rtInner);
                                                var var860: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var860 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var860 = rtSuffix;
                                                }
                                                var40 = (onlyName57 : LocaleString).add(var860);
                                            case Head(rtValue):
                                                var onlyName58 = ii.getOnlyName(rtInner);
                                                var var869: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var869 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var869 = rtSuffix;
                                                }
                                                var40 = (onlyName58 : LocaleString).add(var869);
                                            case Aspect(rtValue):
                                                var onlyName59 = ii.getOnlyName(rtInner);
                                                var var878: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var878 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var878 = rtSuffix;
                                                }
                                                var40 = (onlyName59 : LocaleString).add(var878);
                                            case BossRushStatueUnlock(rtValue):
                                                var onlyName60 = ii.getOnlyName(rtInner);
                                                var var887: String;
                                                if (ii.hasLevels()) {
                                                    var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                    var887 = rtSuffix;
                                                } else {
                                                    var rtSuffix = "";
                                                    var887 = rtSuffix;
                                                }
                                                var40 = (onlyName60 : LocaleString).add(var887);
                                        }
                                        var24 = langT5.untranslated("{" + var40 + "@BR}");
                                    } else {
                                        if (tier12 == "Tactic") {
                                            var langT6 = Lang.t;
                                            var iiKind11 = ii.kind;
                                            var var40:String;
                                            switch (iiKind11) {
                                                case Weapon(rtValue):
                                                    var onlyName61 = ii.getOnlyName(rtInner);
                                                    var var905: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var905 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var905 = rtSuffix;
                                                    }
                                                    var40 = (onlyName61 : LocaleString).add(var905);
                                                case Active(rtValue):
                                                    var onlyName62 = ii.getOnlyName(rtInner);
                                                    var var914: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var914 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var914 = rtSuffix;
                                                    }
                                                    var40 = (onlyName62 : LocaleString).add(var914);
                                                case Talisman(rtValue):
                                                    var onlyName63 = ii.getOnlyName(rtInner);
                                                    var var923: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var923 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var923 = rtSuffix;
                                                    }
                                                    var40 = (onlyName63 : LocaleString).add(var923);
                                                case BagItem(rtValue):
                                                    var onlyName64 = ii.getOnlyName(rtInner);
                                                    var var932: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var932 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var932 = rtSuffix;
                                                    }
                                                    var40 = (onlyName64 : LocaleString).add(var932);
                                                case __D_Passive:
                                                    var40 = "";
                                                case Consumable(rtValue):
                                                    var onlyName65 = ii.getOnlyName(rtInner);
                                                    var var942: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var942 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var942 = rtSuffix;
                                                    }
                                                    var40 = (onlyName65 : LocaleString).add(var942);
                                                case PreciousLoot(rtValue):
                                                    var onlyName66 = ii.getOnlyName(rtInner);
                                                    var var951: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var951 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var951 = rtSuffix;
                                                    }
                                                    var40 = (onlyName66 : LocaleString).add(var951);
                                                case Meta(rtValue):
                                                    var onlyName67 = ii.getOnlyName(rtInner);
                                                    var var960: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var960 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var960 = rtSuffix;
                                                    }
                                                    var40 = (onlyName67 : LocaleString).add(var960);
                                                case Perk(rtValue):
                                                    var onlyName68 = ii.getOnlyName(rtInner);
                                                    var var969: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var969 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var969 = rtSuffix;
                                                    }
                                                    var40 = (onlyName68 : LocaleString).add(var969);
                                                case Skin(rtValue):
                                                    var onlyName69 = ii.getOnlyName(rtInner);
                                                    var var978: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var978 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var978 = rtSuffix;
                                                    }
                                                    var40 = (onlyName69 : LocaleString).add(var978);
                                                case Head(rtValue):
                                                    var onlyName70 = ii.getOnlyName(rtInner);
                                                    var var987: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var987 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var987 = rtSuffix;
                                                    }
                                                    var40 = (onlyName70 : LocaleString).add(var987);
                                                case Aspect(rtValue):
                                                    var onlyName71 = ii.getOnlyName(rtInner);
                                                    var var996: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var996 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var996 = rtSuffix;
                                                    }
                                                    var40 = (onlyName71 : LocaleString).add(var996);
                                                case BossRushStatueUnlock(rtValue):
                                                    var onlyName72 = ii.getOnlyName(rtInner);
                                                    var var1005: String;
                                                    if (ii.hasLevels()) {
                                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                        var1005 = rtSuffix;
                                                    } else {
                                                        var rtSuffix = "";
                                                        var1005 = rtSuffix;
                                                    }
                                                    var40 = (onlyName72 : LocaleString).add(var1005);
                                            }
                                            var24 = langT6.untranslated("{" + var40 + "@TA}");
                                        } else {
                                            if (tier12 == "Survival") {
                                                var langT7 = Lang.t;
                                                var iiKind12 = ii.kind;
                                                var var40:String;
                                                switch (iiKind12) {
                                                    case Weapon(rtValue):
                                                        var onlyName73 = ii.getOnlyName(rtInner);
                                                        var var1023: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1023 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1023 = rtSuffix;
                                                        }
                                                        var40 = (onlyName73 : LocaleString).add(var1023);
                                                    case Active(rtValue):
                                                        var onlyName74 = ii.getOnlyName(rtInner);
                                                        var var1032: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1032 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1032 = rtSuffix;
                                                        }
                                                        var40 = (onlyName74 : LocaleString).add(var1032);
                                                    case Talisman(rtValue):
                                                        var onlyName75 = ii.getOnlyName(rtInner);
                                                        var var1041: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1041 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1041 = rtSuffix;
                                                        }
                                                        var40 = (onlyName75 : LocaleString).add(var1041);
                                                    case BagItem(rtValue):
                                                        var onlyName76 = ii.getOnlyName(rtInner);
                                                        var var1050: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1050 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1050 = rtSuffix;
                                                        }
                                                        var40 = (onlyName76 : LocaleString).add(var1050);
                                                    case __D_Passive:
                                                        var40 = "";
                                                    case Consumable(rtValue):
                                                        var onlyName77 = ii.getOnlyName(rtInner);
                                                        var var1060: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1060 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1060 = rtSuffix;
                                                        }
                                                        var40 = (onlyName77 : LocaleString).add(var1060);
                                                    case PreciousLoot(rtValue):
                                                        var onlyName78 = ii.getOnlyName(rtInner);
                                                        var var1069: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1069 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1069 = rtSuffix;
                                                        }
                                                        var40 = (onlyName78 : LocaleString).add(var1069);
                                                    case Meta(rtValue):
                                                        var onlyName79 = ii.getOnlyName(rtInner);
                                                        var var1078: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1078 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1078 = rtSuffix;
                                                        }
                                                        var40 = (onlyName79 : LocaleString).add(var1078);
                                                    case Perk(rtValue):
                                                        var onlyName80 = ii.getOnlyName(rtInner);
                                                        var var1087: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1087 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1087 = rtSuffix;
                                                        }
                                                        var40 = (onlyName80 : LocaleString).add(var1087);
                                                    case Skin(rtValue):
                                                        var onlyName81 = ii.getOnlyName(rtInner);
                                                        var var1096: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1096 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1096 = rtSuffix;
                                                        }
                                                        var40 = (onlyName81 : LocaleString).add(var1096);
                                                    case Head(rtValue):
                                                        var onlyName82 = ii.getOnlyName(rtInner);
                                                        var var1105: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1105 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1105 = rtSuffix;
                                                        }
                                                        var40 = (onlyName82 : LocaleString).add(var1105);
                                                    case Aspect(rtValue):
                                                        var onlyName83 = ii.getOnlyName(rtInner);
                                                        var var1114: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1114 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1114 = rtSuffix;
                                                        }
                                                        var40 = (onlyName83 : LocaleString).add(var1114);
                                                    case BossRushStatueUnlock(rtValue):
                                                        var onlyName84 = ii.getOnlyName(rtInner);
                                                        var var1123: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1123 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1123 = rtSuffix;
                                                        }
                                                        var40 = (onlyName84 : LocaleString).add(var1123);
                                                }
                                                var24 = langT7.untranslated("{" + var40 + "@SU}");
                                            } else {
                                                var iiKind13 = ii.kind;
                                                switch (iiKind13) {
                                                    case Weapon(rtValue):
                                                        var onlyName85 = ii.getOnlyName(rtInner);
                                                        var var1138: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1138 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1138 = rtSuffix;
                                                        }
                                                        var24 = (onlyName85 : LocaleString).add(var1138);
                                                    case Active(rtValue):
                                                        var onlyName86 = ii.getOnlyName(rtInner);
                                                        var var1147: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1147 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1147 = rtSuffix;
                                                        }
                                                        var24 = (onlyName86 : LocaleString).add(var1147);
                                                    case Talisman(rtValue):
                                                        var onlyName87 = ii.getOnlyName(rtInner);
                                                        var var1156: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1156 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1156 = rtSuffix;
                                                        }
                                                        var24 = (onlyName87 : LocaleString).add(var1156);
                                                    case BagItem(rtValue):
                                                        var onlyName88 = ii.getOnlyName(rtInner);
                                                        var var1165: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1165 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1165 = rtSuffix;
                                                        }
                                                        var24 = (onlyName88 : LocaleString).add(var1165);
                                                    case __D_Passive:
                                                        var24 = "";
                                                    case Consumable(rtValue):
                                                        var onlyName89 = ii.getOnlyName(rtInner);
                                                        var var1175: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1175 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1175 = rtSuffix;
                                                        }
                                                        var24 = (onlyName89 : LocaleString).add(var1175);
                                                    case PreciousLoot(rtValue):
                                                        var onlyName90 = ii.getOnlyName(rtInner);
                                                        var var1184: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1184 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1184 = rtSuffix;
                                                        }
                                                        var24 = (onlyName90 : LocaleString).add(var1184);
                                                    case Meta(rtValue):
                                                        var onlyName91 = ii.getOnlyName(rtInner);
                                                        var var1193: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1193 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1193 = rtSuffix;
                                                        }
                                                        var24 = (onlyName91 : LocaleString).add(var1193);
                                                    case Perk(rtValue):
                                                        var onlyName92 = ii.getOnlyName(rtInner);
                                                        var var1202: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1202 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1202 = rtSuffix;
                                                        }
                                                        var24 = (onlyName92 : LocaleString).add(var1202);
                                                    case Skin(rtValue):
                                                        var onlyName93 = ii.getOnlyName(rtInner);
                                                        var var1211: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1211 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1211 = rtSuffix;
                                                        }
                                                        var24 = (onlyName93 : LocaleString).add(var1211);
                                                    case Head(rtValue):
                                                        var onlyName94 = ii.getOnlyName(rtInner);
                                                        var var1220: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1220 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1220 = rtSuffix;
                                                        }
                                                        var24 = (onlyName94 : LocaleString).add(var1220);
                                                    case Aspect(rtValue):
                                                        var onlyName95 = ii.getOnlyName(rtInner);
                                                        var var1229: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1229 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1229 = rtSuffix;
                                                        }
                                                        var24 = (onlyName95 : LocaleString).add(var1229);
                                                    case BossRushStatueUnlock(rtValue):
                                                        var onlyName96 = ii.getOnlyName(rtInner);
                                                        var var1238: String;
                                                        if (ii.hasLevels()) {
                                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                            var1238 = rtSuffix;
                                                        } else {
                                                            var rtSuffix = "";
                                                            var1238 = rtSuffix;
                                                        }
                                                        var24 = (onlyName96 : LocaleString).add(var1238);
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
                            var var39:String;
                            switch (iiKind14) {
                                case Weapon(rtValue):
                                    var onlyName97 = ii.getOnlyName(rtBatchNames);
                                    var var1251: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1251 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1251 = rtSuffix;
                                    }
                                    var39 = (onlyName97 : LocaleString).add(var1251);
                                case Active(rtValue):
                                    var onlyName98 = ii.getOnlyName(rtBatchNames);
                                    var var1260: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1260 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1260 = rtSuffix;
                                    }
                                    var39 = (onlyName98 : LocaleString).add(var1260);
                                case Talisman(rtValue):
                                    var onlyName99 = ii.getOnlyName(rtBatchNames);
                                    var var1269: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1269 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1269 = rtSuffix;
                                    }
                                    var39 = (onlyName99 : LocaleString).add(var1269);
                                case BagItem(rtValue):
                                    var onlyName100 = ii.getOnlyName(rtBatchNames);
                                    var var1278: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1278 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1278 = rtSuffix;
                                    }
                                    var39 = (onlyName100 : LocaleString).add(var1278);
                                case __D_Passive:
                                    var39 = "";
                                case Consumable(rtValue):
                                    var onlyName101 = ii.getOnlyName(rtBatchNames);
                                    var var1288: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1288 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1288 = rtSuffix;
                                    }
                                    var39 = (onlyName101 : LocaleString).add(var1288);
                                case PreciousLoot(rtValue):
                                    var onlyName102 = ii.getOnlyName(rtBatchNames);
                                    var var1297: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1297 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1297 = rtSuffix;
                                    }
                                    var39 = (onlyName102 : LocaleString).add(var1297);
                                case Meta(rtValue):
                                    var onlyName103 = ii.getOnlyName(rtBatchNames);
                                    var var1306: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1306 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1306 = rtSuffix;
                                    }
                                    var39 = (onlyName103 : LocaleString).add(var1306);
                                case Perk(rtValue):
                                    var onlyName104 = ii.getOnlyName(rtBatchNames);
                                    var var1315: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1315 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1315 = rtSuffix;
                                    }
                                    var39 = (onlyName104 : LocaleString).add(var1315);
                                case Skin(rtValue):
                                    var onlyName105 = ii.getOnlyName(rtBatchNames);
                                    var var1324: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1324 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1324 = rtSuffix;
                                    }
                                    var39 = (onlyName105 : LocaleString).add(var1324);
                                case Head(rtValue):
                                    var onlyName106 = ii.getOnlyName(rtBatchNames);
                                    var var1333: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1333 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1333 = rtSuffix;
                                    }
                                    var39 = (onlyName106 : LocaleString).add(var1333);
                                case Aspect(rtValue):
                                    var onlyName107 = ii.getOnlyName(rtBatchNames);
                                    var var1342: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1342 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1342 = rtSuffix;
                                    }
                                    var39 = (onlyName107 : LocaleString).add(var1342);
                                case BossRushStatueUnlock(rtValue):
                                    var onlyName108 = ii.getOnlyName(rtBatchNames);
                                    var var1351: String;
                                    if (ii.hasLevels()) {
                                        var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                        var1351 = rtSuffix;
                                    } else {
                                        var rtSuffix = "";
                                        var1351 = rtSuffix;
                                    }
                                    var39 = (onlyName108 : LocaleString).add(var1351);
                            }
                            var24 = langT8.untranslated("{" + var39 + "@BR}");
                        } else {
                            if (rtTier == "Tactic") {
                                var langT9 = Lang.t;
                                var iiKind15 = ii.kind;
                                var var39:String;
                                switch (iiKind15) {
                                    case Weapon(rtValue):
                                        var onlyName109 = ii.getOnlyName(rtBatchNames);
                                        var var1369: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1369 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1369 = rtSuffix;
                                        }
                                        var39 = (onlyName109 : LocaleString).add(var1369);
                                    case Active(rtValue):
                                        var onlyName110 = ii.getOnlyName(rtBatchNames);
                                        var var1378: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1378 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1378 = rtSuffix;
                                        }
                                        var39 = (onlyName110 : LocaleString).add(var1378);
                                    case Talisman(rtValue):
                                        var onlyName111 = ii.getOnlyName(rtBatchNames);
                                        var var1387: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1387 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1387 = rtSuffix;
                                        }
                                        var39 = (onlyName111 : LocaleString).add(var1387);
                                    case BagItem(rtValue):
                                        var onlyName112 = ii.getOnlyName(rtBatchNames);
                                        var var1396: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1396 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1396 = rtSuffix;
                                        }
                                        var39 = (onlyName112 : LocaleString).add(var1396);
                                    case __D_Passive:
                                        var39 = "";
                                    case Consumable(rtValue):
                                        var onlyName113 = ii.getOnlyName(rtBatchNames);
                                        var var1406: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1406 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1406 = rtSuffix;
                                        }
                                        var39 = (onlyName113 : LocaleString).add(var1406);
                                    case PreciousLoot(rtValue):
                                        var onlyName114 = ii.getOnlyName(rtBatchNames);
                                        var var1415: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1415 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1415 = rtSuffix;
                                        }
                                        var39 = (onlyName114 : LocaleString).add(var1415);
                                    case Meta(rtValue):
                                        var onlyName115 = ii.getOnlyName(rtBatchNames);
                                        var var1424: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1424 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1424 = rtSuffix;
                                        }
                                        var39 = (onlyName115 : LocaleString).add(var1424);
                                    case Perk(rtValue):
                                        var onlyName116 = ii.getOnlyName(rtBatchNames);
                                        var var1433: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1433 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1433 = rtSuffix;
                                        }
                                        var39 = (onlyName116 : LocaleString).add(var1433);
                                    case Skin(rtValue):
                                        var onlyName117 = ii.getOnlyName(rtBatchNames);
                                        var var1442: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1442 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1442 = rtSuffix;
                                        }
                                        var39 = (onlyName117 : LocaleString).add(var1442);
                                    case Head(rtValue):
                                        var onlyName118 = ii.getOnlyName(rtBatchNames);
                                        var var1451: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1451 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1451 = rtSuffix;
                                        }
                                        var39 = (onlyName118 : LocaleString).add(var1451);
                                    case Aspect(rtValue):
                                        var onlyName119 = ii.getOnlyName(rtBatchNames);
                                        var var1460: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1460 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1460 = rtSuffix;
                                        }
                                        var39 = (onlyName119 : LocaleString).add(var1460);
                                    case BossRushStatueUnlock(rtValue):
                                        var onlyName120 = ii.getOnlyName(rtBatchNames);
                                        var var1469: String;
                                        if (ii.hasLevels()) {
                                            var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                            var1469 = rtSuffix;
                                        } else {
                                            var rtSuffix = "";
                                            var1469 = rtSuffix;
                                        }
                                        var39 = (onlyName120 : LocaleString).add(var1469);
                                }
                                var24 = langT9.untranslated("{" + var39 + "@TA}");
                            } else {
                                if (rtTier == "Survival") {
                                    var langT10 = Lang.t;
                                    var iiKind16 = ii.kind;
                                    var var39:String;
                                    switch (iiKind16) {
                                        case Weapon(rtValue):
                                            var onlyName121 = ii.getOnlyName(rtBatchNames);
                                            var var1487: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1487 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1487 = rtSuffix;
                                            }
                                            var39 = (onlyName121 : LocaleString).add(var1487);
                                        case Active(rtValue):
                                            var onlyName122 = ii.getOnlyName(rtBatchNames);
                                            var var1496: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1496 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1496 = rtSuffix;
                                            }
                                            var39 = (onlyName122 : LocaleString).add(var1496);
                                        case Talisman(rtValue):
                                            var onlyName123 = ii.getOnlyName(rtBatchNames);
                                            var var1505: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1505 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1505 = rtSuffix;
                                            }
                                            var39 = (onlyName123 : LocaleString).add(var1505);
                                        case BagItem(rtValue):
                                            var onlyName124 = ii.getOnlyName(rtBatchNames);
                                            var var1514: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1514 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1514 = rtSuffix;
                                            }
                                            var39 = (onlyName124 : LocaleString).add(var1514);
                                        case __D_Passive:
                                            var39 = "";
                                        case Consumable(rtValue):
                                            var onlyName125 = ii.getOnlyName(rtBatchNames);
                                            var var1524: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1524 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1524 = rtSuffix;
                                            }
                                            var39 = (onlyName125 : LocaleString).add(var1524);
                                        case PreciousLoot(rtValue):
                                            var onlyName126 = ii.getOnlyName(rtBatchNames);
                                            var var1533: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1533 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1533 = rtSuffix;
                                            }
                                            var39 = (onlyName126 : LocaleString).add(var1533);
                                        case Meta(rtValue):
                                            var onlyName127 = ii.getOnlyName(rtBatchNames);
                                            var var1542: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1542 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1542 = rtSuffix;
                                            }
                                            var39 = (onlyName127 : LocaleString).add(var1542);
                                        case Perk(rtValue):
                                            var onlyName128 = ii.getOnlyName(rtBatchNames);
                                            var var1551: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1551 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1551 = rtSuffix;
                                            }
                                            var39 = (onlyName128 : LocaleString).add(var1551);
                                        case Skin(rtValue):
                                            var onlyName129 = ii.getOnlyName(rtBatchNames);
                                            var var1560: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1560 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1560 = rtSuffix;
                                            }
                                            var39 = (onlyName129 : LocaleString).add(var1560);
                                        case Head(rtValue):
                                            var onlyName130 = ii.getOnlyName(rtBatchNames);
                                            var var1569: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1569 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1569 = rtSuffix;
                                            }
                                            var39 = (onlyName130 : LocaleString).add(var1569);
                                        case Aspect(rtValue):
                                            var onlyName131 = ii.getOnlyName(rtBatchNames);
                                            var var1578: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1578 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1578 = rtSuffix;
                                            }
                                            var39 = (onlyName131 : LocaleString).add(var1578);
                                        case BossRushStatueUnlock(rtValue):
                                            var onlyName132 = ii.getOnlyName(rtBatchNames);
                                            var var1587: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1587 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1587 = rtSuffix;
                                            }
                                            var39 = (onlyName132 : LocaleString).add(var1587);
                                    }
                                    var24 = langT10.untranslated("{" + var39 + "@SU}");
                                } else {
                                    var iiKind17 = ii.kind;
                                    switch (iiKind17) {
                                        case Weapon(rtValue):
                                            var onlyName133 = ii.getOnlyName(rtBatchNames);
                                            var var1602: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1602 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1602 = rtSuffix;
                                            }
                                            var24 = (onlyName133 : LocaleString).add(var1602);
                                        case Active(rtValue):
                                            var onlyName134 = ii.getOnlyName(rtBatchNames);
                                            var var1611: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1611 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1611 = rtSuffix;
                                            }
                                            var24 = (onlyName134 : LocaleString).add(var1611);
                                        case Talisman(rtValue):
                                            var onlyName135 = ii.getOnlyName(rtBatchNames);
                                            var var1620: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1620 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1620 = rtSuffix;
                                            }
                                            var24 = (onlyName135 : LocaleString).add(var1620);
                                        case BagItem(rtValue):
                                            var onlyName136 = ii.getOnlyName(rtBatchNames);
                                            var var1629: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1629 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1629 = rtSuffix;
                                            }
                                            var24 = (onlyName136 : LocaleString).add(var1629);
                                        case __D_Passive:
                                            var24 = "";
                                        case Consumable(rtValue):
                                            var onlyName137 = ii.getOnlyName(rtBatchNames);
                                            var var1639: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1639 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1639 = rtSuffix;
                                            }
                                            var24 = (onlyName137 : LocaleString).add(var1639);
                                        case PreciousLoot(rtValue):
                                            var onlyName138 = ii.getOnlyName(rtBatchNames);
                                            var var1648: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1648 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1648 = rtSuffix;
                                            }
                                            var24 = (onlyName138 : LocaleString).add(var1648);
                                        case Meta(rtValue):
                                            var onlyName139 = ii.getOnlyName(rtBatchNames);
                                            var var1657: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1657 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1657 = rtSuffix;
                                            }
                                            var24 = (onlyName139 : LocaleString).add(var1657);
                                        case Perk(rtValue):
                                            var onlyName140 = ii.getOnlyName(rtBatchNames);
                                            var var1666: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1666 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1666 = rtSuffix;
                                            }
                                            var24 = (onlyName140 : LocaleString).add(var1666);
                                        case Skin(rtValue):
                                            var onlyName141 = ii.getOnlyName(rtBatchNames);
                                            var var1675: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1675 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1675 = rtSuffix;
                                            }
                                            var24 = (onlyName141 : LocaleString).add(var1675);
                                        case Head(rtValue):
                                            var onlyName142 = ii.getOnlyName(rtBatchNames);
                                            var var1684: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1684 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1684 = rtSuffix;
                                            }
                                            var24 = (onlyName142 : LocaleString).add(var1684);
                                        case Aspect(rtValue):
                                            var onlyName143 = ii.getOnlyName(rtBatchNames);
                                            var var1693: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1693 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1693 = rtSuffix;
                                            }
                                            var24 = (onlyName143 : LocaleString).add(var1693);
                                        case BossRushStatueUnlock(rtValue):
                                            var onlyName144 = ii.getOnlyName(rtBatchNames);
                                            var var1702: String;
                                            if (ii.hasLevels()) {
                                                var rtSuffix = (" " : LocaleString).add(ii.getNameSuffix());
                                                var1702 = rtSuffix;
                                            } else {
                                                var rtSuffix = "";
                                                var1702 = rtSuffix;
                                            }
                                            var24 = (onlyName144 : LocaleString).add(var1702);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            tName.set_text(var24);
            var tDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, true, fbPerk);
            var zzSmooth5: Null<Bool> = null;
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
            if (zzSmooth5 != null) {
                subIcon.smooth = zzSmooth5;
            }
            fbPerk.addChild(subIcon);
            fbPerk.getProperties(subIcon).set_isAbsolute(true);
            fbPerk.onBeforeReflow = () -> {
        var var27: String;
        var pivot2: SpritePivot;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var37: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var40: LibGroup;
        var var161: HSprite;
        var var43: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var pivot4: SpritePivot;
        var libDefaultCenterY2: Float;
        var pivot5: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var285: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var293: LibGroup;
        var var296: HSprite;
        var var297: FrameData;
        var lastPage3: Int;
        var frameData3: FrameData;
        var var362: Float;
        var onlyName16: Icon;
        var var373: Text;
        var var374: Text;
        var var376: Icon;
        var var377: Text;
        var var378: Text;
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
        fbPerk.set_horizontalSpacing(var10);
        var var76: Int = Std.int(this.perkMask.width - this.perkFlow.x);
        var maxWidth: Null<Int> = fbPerk.set_maxWidth(var76);
        fbPerk.set_minWidth(maxWidth);
        var var84: Int = Std.int(0.3 * cast(fbPerk.minWidth, Int));
        fbPerk.getProperties(tName).minWidth = var84;
        var var92: Int = Std.int(0.62 * cast(fbPerk.minWidth, Int));
        tDesc.maxWidthWanted = var92;
        tDesc.onResize();
        tDesc.onResize();
        var kind2: tool.InventItemKind = ii.kind;
        switch (kind2) {
            case Weapon(var26):
                var rtDup = var26;
                var27 = var26;
            case Active(var98):
                var rtDup = var98;
                var27 = var98;
            case Talisman(var99):
                var rtDup = var99;
                var27 = var99;
            case BagItem(var100):
                var rtDup = var100;
                var27 = var100;
            case __D_Passive:
                var27 = null;
            case Consumable(var102):
                var rtDup = var102;
                var27 = var102;
            case PreciousLoot(var103):
                var rtDup = var103;
                var27 = var103;
            case Meta(var104):
                var rtDup = var104;
                var27 = var104;
            case Perk(var105):
                var rtDup = var105;
                var27 = var105;
            case Skin(var106):
                var rtDup = var106;
                var27 = var106;
            case Head(var107):
                var rtDup = var107;
                var27 = var107;
            case Aspect(var108):
                var rtDup = var108;
                var27 = var108;
            case BossRushStatueUnlock(var109):
                var rtDup = var109;
                var27 = var109;
        }
        if (this.alreadyKnown(var27)) {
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
            var var28: String;
            var kind3: tool.InventItemKind = ii.kind;
            switch (kind3) {
                case Weapon(enumParam384):
                    var28 = enumParam384;
                case Active(enumParam385):
                    var28 = enumParam385;
                case Talisman(enumParam386):
                    var28 = enumParam386;
                case BagItem(enumParam387):
                    var28 = enumParam387;
                case __D_Passive:
                    var28 = null;
                case Consumable(enumParam388):
                    var28 = enumParam388;
                case PreciousLoot(enumParam389):
                    var28 = enumParam389;
                case Meta(enumParam390):
                    var28 = enumParam390;
                case Perk(enumParam391):
                    var28 = enumParam391;
                case Skin(enumParam392):
                    var28 = enumParam392;
                case Head(enumParam393):
                    var28 = enumParam393;
                case Aspect(enumParam394):
                    var28 = enumParam394;
                case BossRushStatueUnlock(enumParam395):
                    var28 = enumParam395;
            }
            if (!this.requirementsOk(var28)) {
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
                                        if ("locked" != subIcon.groupName) {
                                            subIcon.groupName = "locked";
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
                var362 = this.get_pixelScale() * 0.75;
                subIcon.posChanged = true;
                subIcon.scaleX = var362;
                subIcon.posChanged = true;
                subIcon.scaleY = var362;
                subIcon.set_visible(true);
                icon.alpha = tName.alpha = tDesc.alpha = 0.5;
            } else {
                icon.alpha = tName.alpha = tDesc.alpha = 1.0;
                subIcon.set_visible(false);
            }
        }
        return;
    };
            perk.canBeSelected = () -> {
        var var7: String;
        var var6: String;
        var kind2: tool.InventItemKind = ii.kind;
        switch (kind2) {
            case Weapon(var5):
                var7 = var5;
                var6 = var5;
            case Active(var10):
                var7 = var10;
                var6 = var10;
            case Talisman(var11):
                var7 = var11;
                var6 = var11;
            case BagItem(var12):
                var7 = var12;
                var6 = var12;
            case __D_Passive:
                var6 = null;
            case Consumable(var14):
                var7 = var14;
                var6 = var14;
            case PreciousLoot(var15):
                var7 = var15;
                var6 = var15;
            case Meta(var16):
                var7 = var16;
                var6 = var16;
            case Perk(var17):
                var7 = var17;
                var6 = var17;
            case Skin(var18):
                var7 = var18;
                var6 = var18;
            case Head(var19):
                var7 = var19;
                var6 = var19;
            case Aspect(iiKind):
                var7 = iiKind;
                var6 = iiKind;
            case BossRushStatueUnlock(iiKind2):
                var7 = iiKind2;
                var6 = iiKind2;
        }
        if (!this.alreadyKnown(var6)) {
            var var28: String;
            var kind3: tool.InventItemKind = ii.kind;
            switch (kind3) {
                case Weapon(enumParam40):
                    var7 = enumParam40;
                case Active(enumParam41):
                    var7 = enumParam41;
                case Talisman(enumParam42):
                    var7 = enumParam42;
                case BagItem(enumParam43):
                    var7 = enumParam43;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam44):
                    var7 = enumParam44;
                case PreciousLoot(enumParam45):
                    var7 = enumParam45;
                case Meta(enumParam46):
                    var7 = enumParam46;
                case Perk(enumParam47):
                    var7 = enumParam47;
                case Skin(enumParam48):
                    var7 = enumParam48;
                case Head(enumParam49):
                    var7 = enumParam49;
                case Aspect(enumParam50):
                    var7 = enumParam50;
                case BossRushStatueUnlock(enumParam51):
                    var7 = enumParam51;
            }
            return this.requirementsOk(var7);
        }
        return false;
    };
        } else {
            this.reset = Assets.makeText("---", null, true, fbPerk);
            this.refreshResetLabel();
            fbPerk.onBeforeReflow = function() {
        this.reset.onResize();
        this.reset.set_textColor((this.hero.inventory.countItemGroup(12) <= 0 || this.hero._level.game.data.money < this.getResetCost() || !this.isRemainingPerksCanBeRerolled() ? 10066329 : 16777215));
    };
            perk.canBeSelected = () -> this.hero.inventory.countItemGroup(12) > 0 && this.hero._level.game.data.money >= this.getResetCost();
        }
        return perk;
    }

    public function isRemainingPerksCanBeRerolled(): Bool {
        var allPerks: Array<tool.InventItem>;
        if (this.hero.inventory.countItemGroup(12) > 0 && this.hero._level.game.data.money >= this.getResetCost()) {
            allPerks = this.hero.inventory.getAllPerks();
        } else {
            return false;
        }
        for (p in allPerks) {
            if (!p.hasTag("UnrerollablePerk")) {
                return true;
            }
        }
        return false;
    }

    public function refreshResetLabel(): Void {
        if (pr.Game.ME.isTraining() || (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.shouldPerkResetBeFree())) {
            this.reset.set_text(GetText.inlineL113(Lang.t, "Reset mutations || Mutation reset", null));
        } else {
            this.reset.set_text(pr.Game.ME.data.money < this.getResetCost()
                ? GetText.inlineL113(Lang.t, "Reset mutations ({::gold::@LO}{iconCoin@img})", { _gold: this.getResetCost() })
                : GetText.inlineL113(Lang.t, "Reset mutations ({::gold::@GO}{iconCoin@img})", { _gold: this.getResetCost() }));
        }
    }

    public function select(id: Int, instant: Bool = false, scroll: Bool = true): Void {
        if (id == this.perks.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.perks.length - 1;
        }
        var prevId: Int = this.curPerkId;
        this.curPerkId = id;
        if (prevId != this.curPerkId) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        var var22: h2d.Tile = (this.perks[this.curPerkId].canBeSelected() ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
        this.selection.tile = var22;
        var selection3: h2d.TileGroup.ScaleGrid = this.selection;
        var var102: Float = this.perks[this.curPerkId].fb.x - Std.int(this.get_pixelScale() * 2.0);
        var var114: Float = this.perks[this.curPerkId].fb.y - Std.int(this.get_pixelScale() * 2.0);
        selection3.posChanged = true;
        selection3.x = var102;
        selection3.posChanged = true;
        selection3.y = var114;
        var selection4: h2d.TileGroup.ScaleGrid = this.selection;
        var fbBox: UIBox = this.perks[this.curPerkId].fb.box;
        var var132: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2;
        var var137: Int = Std.int(this.get_pixelScale() * 4.0);
        var rtSpanpixelScale:Float = (var132 + var137);
        var pixelScale:Float = this.get_pixelScale();
        selection4.set_width(Std.int(rtSpanpixelScale / pixelScale));
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var fbBox2: UIBox = this.perks[this.curPerkId].fb.box;
        var var159: Int = fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2;
        var var164: Int = Std.int(this.get_pixelScale() * 5.0);
        var rtSpanpixelScale2:Float = (var159 + var164);
        var pixelScale2:Float = this.get_pixelScale();
        selection2.set_height(Std.int(rtSpanpixelScale2 / pixelScale2));
        var newY: Float = this.perkFlow.y;
        var _tween: Tween;
        if (scroll) {
            var var52: Float = newY + this.perks[this.curPerkId].fb.y;
            var fbBox3: UIBox = this.perks[this.curPerkId].fb.box;
            var var193: Float = var52 + (fbBox3.hei + Std.int(fbBox3.padV * fbBox3.get_pixelScale()) * 2);
            if (this.perkMask.height * 0.75 < var193 && -(this.perkFlow.get_outerHeight() - this.perkMask.height) < newY) {
                var fbY: Float;
                fbY = this.perks[this.curPerkId].fb.y;
                var fbBox4: UIBox;
                fbBox4 = this.perks[this.curPerkId].fb.box;
                newY = -(fbY + (fbBox4.hei + Std.int(fbBox4.padV * fbBox4.get_pixelScale()) * 2) - this.perkMask.height * 0.75);
            } else {
                var var243: Float;
                var243 = newY + this.perks[this.curPerkId].fb.y;
                if (var243 < this.perkMask.height * 0.15 && newY < 0.0) {
                    newY = -(this.perks[this.curPerkId].fb.y - this.perkMask.height * 0.15);
                }
            }
            if (newY < -(this.perkFlow.get_outerHeight() - this.perkMask.height)) {
                newY = -(this.perkFlow.get_outerHeight() - this.perkMask.height);
            }
            if (newY > 0.0) {
                newY = 0.0;
            }
            if (instant) {
                var perkFlow2: h2d.Flow;
                perkFlow2 = this.perkFlow;
                perkFlow2.posChanged = true;
                perkFlow2.y = newY;
            } else {
                var tw2: Tweenie;
                tw2 = this.tw;
                var v02: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v02 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }







                _tween = tw2.create_(function(): Dynamic { return this.perkFlow.y; }, function(_setV: Dynamic) {
        var arg0PerkFlow: h2d.Flow = this.perkFlow;
        arg0PerkFlow.posChanged = true;
        arg0PerkFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v02, Float) * 1000.0);
            }
            var tw3: Tweenie = this.tw;
            var var302: Null<Float>;
            if (instant) {
                var v03: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v03 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }
                var302 = v03;
            } else {
                var302 = cast 0;
            }





            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.gt.alpha; }, function(_setV: Dynamic): Void { this.gt.alpha = cast(_setV, Float); }, null, (newY < 0.0 ? 1.0 : 0.0), cast(var302, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var var322: Float = newY + this.perkFlow.get_outerHeight();
            var var326: Float = (this.perkMask.height < var322 ? 1.0 : 0.0);
            var var336: Null<Float>;
            if (instant) {
                var v04: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v04 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v04 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }
                var336 = v04;
            } else {
                var336 = cast 0;
            }





            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.gb.alpha; }, function(_setV: Dynamic): Void { this.gb.alpha = cast(_setV, Float); }, null, var326, cast(var336, Float) * 1000.0);
        } else {
            var var358: Float = newY + this.perks[this.curPerkId].fb.y;
            var fbBox5: UIBox = this.perks[this.curPerkId].fb.box;
            var var378: Float = var358 + (fbBox5.hei + Std.int(fbBox5.padV * fbBox5.get_pixelScale()) * 2);
            if (this.perkMask.height < var378 && -(this.perkFlow.get_outerHeight() - this.perkMask.height) < newY) {
                var fbY2: Float;
                fbY2 = this.perks[this.curPerkId].fb.y;
                var fbBox6: UIBox;
                fbBox6 = this.perks[this.curPerkId].fb.box;
                newY = -(fbY2 + (fbBox6.hei + Std.int(fbBox6.padV * fbBox6.get_pixelScale()) * 2) - this.perkMask.height);
                var tw5: Tweenie;
                tw5 = this.tw;
                var v05: Null<Float>;
                var rtGuits_speedCursor = "ts_speedCursor";
                v05 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v05 == null) {
                    throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                }







                _tween = tw5.create_(function(): Dynamic { return this.perkFlow.y; }, function(_setV: Dynamic) {
        var arg0PerkFlow: h2d.Flow = this.perkFlow;
        arg0PerkFlow.posChanged = true;
        arg0PerkFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v05, Float) * 1000.0);
            } else {
                var var450: Float;
                var450 = newY + this.perks[this.curPerkId].fb.y;
                if (var450 < 0.0 && newY < 0.0) {
                    newY = -this.perks[this.curPerkId].fb.y;
                    var tw6: Tweenie;
                    tw6 = this.tw;
                    var v06: Null<Float>;
                    var rtGuits_speedCursor = "ts_speedCursor";
                    v06 = (cast Data.gui.byId.get(rtGuits_speedCursor) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v06 == null) {
                        throw "Castle - GUI : there is no float value for " + rtGuits_speedCursor;
                    }







                    _tween = tw6.create_(function(): Dynamic { return this.perkFlow.y; }, function(_setV: Dynamic) {
        var arg0PerkFlow: h2d.Flow = this.perkFlow;
        arg0PerkFlow.posChanged = true;
        arg0PerkFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v06, Float) * 1000.0);
                }
            }
        }
        var tw7: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var hei2: Int = boxScroller2.hei;
        var var491: Float = boxScroller2.padV * boxScroller2.get_pixelScale();





        _tween = Tweenie.inlineL357(tw7, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, boxScrollerY + (hei2 + Std.int(var491) * 2) * -(newY / (this.perkFlow.get_outerHeight() - this.perkMask.height)), 200.0);
    }

    public function onValidate(): Void {
        if (this.perks[this.curPerkId].canBeSelected()) {
            if (this.perks[this.curPerkId].ii == null) {
                this.onReset();
            } else {
                this.onChoose();
            }
        } else {
            if (!this.cd.fastCheck.exists(75497472)) {
                this.cpBaseX = this.perks[this.curPerkId].fb.x;
                this.cd._setCd(75497472, 0.4 * this.cd.baseFps, false, function(): Float {
        var fb: FlowBox = this.perks[this.curPerkId].fb;
        var x: Float = this.cpBaseX;
        fb.posChanged = true;
        fb.x = x;
        return x;
    });
            }
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        }
    }

    public function onReset(): Void {
        if (this.hero.inventory.countItemGroup(12) <= 0) {
            return;
        }
        if (!this.isRemainingPerksCanBeRerolled()) {
            return;
        }
        if (this.hero._level.game.data.money < this.getResetCost()) {
            return;
        }
        var audio: Audio = Audio.ME;
        var loaderSfx: hxd.res.Loader = hxd.Res.get_loader();
        audio.playUIEvent((cast loaderSfx.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (!pr.Game.ME.isTraining() && (!pr.Game.ME.isBossRush() || !pr.Game.ME.bossRush.shouldPerkResetBeFree())) {
            var var45: String = GetText.inlineL113(Lang.t, "Voulez vous vraiment réinitialiser vos mutations pour {::gold::@GO}{iconCoin@img} ?", { _gold: this.getResetCost() });
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            new Confirmation(this, var45, () -> this.resetPerks(), __anon_37336, null, null, (cast loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound));
        } else {
            this.resetPerks();
            this.onResize();
        }
    }

    public function resetPerks(): Void {
        var perkAllowBypass2: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var var18: String;
        var var17: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var kind4: tool.InventItemKind;
        var createItemIcon2: Icon;
        var kind2: tool.InventItemKind;
        var var36: Bool;
        var var37: Float;
        var var38: Null<Int>;
        var var180: String;
        for (i in this.hero.inventory.items.copy()) {
            if (i.isGroup(12) && !i.hasTag("UnrerollablePerk")) {
                perkAllowBypass2 = this.perkAllowBypass;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(var48):
                        var18 = var48;
                        var17 = var48;
                    case Active(var49):
                        var18 = var49;
                        var17 = var49;
                    case Talisman(var50):
                        var18 = var50;
                        var17 = var50;
                    case BagItem(var51):
                        var18 = var51;
                        var17 = var51;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(var53):
                        var18 = var53;
                        var17 = var53;
                    case PreciousLoot(var54):
                        var18 = var54;
                        var17 = var54;
                    case Meta(var55):
                        var18 = var55;
                        var17 = var55;
                    case Perk(var56):
                        var18 = var56;
                        var17 = var56;
                    case Skin(var57):
                        var18 = var57;
                        var17 = var57;
                    case Head(var58):
                        var18 = var58;
                        var17 = var58;
                    case Aspect(var59):
                        var18 = var59;
                        var17 = var59;
                    case BossRushStatueUnlock(var60):
                        var18 = var60;
                        var17 = var60;
                }
                perkAllowBypass2.set(var17, true);
                this.hero.inventory.remove(i);
            }
        }
        this.hero.onEquipedItemsChange(true);
        this.hero.substractMoney(this.getResetCost());
        this.count.setValue(pr.Game.ME.data.money, true);
        this.perkFlow.reflow();
        var var28: HUD = HUD.ME;
        var28.perkStock.removeChildren();
        for (var8 in var28.game.hero.inventory.items) {
            if (var8._itemData == null) {
                dataItem = Data.item;
                kind3 = var8.kind;
                switch (kind3) {
                    case Weapon(var83):
                        var18 = var83;
                        var17 = var83;
                    case Active(var84):
                        var18 = var84;
                        var17 = var84;
                    case Talisman(var85):
                        var18 = var85;
                        var17 = var85;
                    case BagItem(var86):
                        var18 = var86;
                        var17 = var86;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(var88):
                        var18 = var88;
                        var17 = var88;
                    case PreciousLoot(var89):
                        var18 = var89;
                        var17 = var89;
                    case Meta(var90):
                        var18 = var90;
                        var17 = var90;
                    case Perk(var91):
                        var18 = var91;
                        var17 = var91;
                    case Skin(var92):
                        var18 = var92;
                        var17 = var92;
                    case Head(var93):
                        var18 = var93;
                        var17 = var93;
                    case Aspect(var94):
                        var18 = var94;
                        var17 = var94;
                    case BossRushStatueUnlock(var95):
                        var18 = var95;
                        var17 = var95;
                }
                var8._itemData = dataItem.byId.get(var17);
            }
            if (var8._itemData.group == 12) {
                kind4 = var8.kind;
                switch (kind4) {
                    case Weapon(var103):
                        var18 = var103;
                        var17 = var103;
                    case Active(var104):
                        var18 = var104;
                        var17 = var104;
                    case Talisman(var105):
                        var18 = var105;
                        var17 = var105;
                    case BagItem(var106):
                        var18 = var106;
                        var17 = var106;
                    case __D_Passive:
                        var17 = null;
                    case Consumable(var108):
                        var18 = var108;
                        var17 = var108;
                    case PreciousLoot(var109):
                        var18 = var109;
                        var17 = var109;
                    case Meta(var110):
                        var18 = var110;
                        var17 = var110;
                    case Perk(var111):
                        var18 = var111;
                        var17 = var111;
                    case Skin(var112):
                        var18 = var112;
                        var17 = var112;
                    case Head(var113):
                        var18 = var113;
                        var17 = var113;
                    case Aspect(var114):
                        var18 = var114;
                        var17 = var114;
                    case BossRushStatueUnlock(var115):
                        var18 = var115;
                        var17 = var115;
                }
                createItemIcon2 = Icon.createItemIcon(var17, var28.perkStock);
                if (var28.game != null && var28.game.hero != null && !var28.game.hero.destroyed) {
                    kind2 = var8.kind;
                    switch (kind2) {
                        case Weapon(enumParam188):
                            var18 = enumParam188;
                        case Active(enumParam189):
                            var18 = enumParam189;
                        case Talisman(enumParam190):
                            var18 = enumParam190;
                        case BagItem(enumParam191):
                            var18 = enumParam191;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam192):
                            var18 = enumParam192;
                        case PreciousLoot(enumParam193):
                            var18 = enumParam193;
                        case Meta(enumParam194):
                            var18 = enumParam194;
                        case Perk(enumParam195):
                            var18 = enumParam195;
                        case Skin(enumParam196):
                            var18 = enumParam196;
                        case Head(enumParam197):
                            var18 = enumParam197;
                        case Aspect(enumParam198):
                            var18 = enumParam198;
                        case BossRushStatueUnlock(enumParam199):
                            var18 = enumParam199;
                    }
                    var36 = var28.game.hero.hasPerkCooldownFor(null, var18);
                } else {
                    var36 = false;
                }
                if (var36) {
                    var37 = 0.25;
                } else {
                    var37 = var28.get_maxAlpha();
                }
                createItemIcon2.alpha = var37;
            }
        }
        var perkStock3: h2d.Flow = var28.perkStock;
        var perkStock2: h2d.Flow = var28.perkStock;
        if (var28.game.hero.inventory.hasPerk()) {
            var38 = 24;
        } else {
            var38 = 0;
        }
        perkStock3.set_minWidth(perkStock2.set_minHeight(var38));
        var28.updateLifeSize(null);
        var28.onResize();
        var data2: tool.GameData = pr.Game.ME.data;
        data2.perkResetCount++;
        this.refreshResetLabel();
        if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) == 0) {
            this.title.set_text(Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null));
        } else {
            var title2: Text = this.title;
            if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) > 1) {
                var180 = Lang.t.get("CHOISISSEZ ::n:: MUTATIONS", { _n: this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) });
            } else {
                var180 = Lang.t.get("CHOISISSEZ 1 MUTATION", null);
            }
            title2.set_text(var180);
        }
    }

    public function onChoose(): Void {
        var var23: String;
        var var22: String;
        var iiKind2: tool.InventItemKind;
        var var87: Bool;
        var pt: h2d.col.Point;
        if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) <= 0) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        } else {
            var iiKind: tool.InventItemKind = this.perks[this.curPerkId].ii.kind;
            switch (iiKind) {
                case Weapon(var53):
                    var23 = var53;
                    var22 = var53;
                case Active(var54):
                    var23 = var54;
                    var22 = var54;
                case Talisman(var55):
                    var23 = var55;
                    var22 = var55;
                case BagItem(var56):
                    var23 = var56;
                    var22 = var56;
                case __D_Passive:
                    var22 = null;
                case Consumable(var58):
                    var23 = var58;
                    var22 = var58;
                case PreciousLoot(var59):
                    var23 = var59;
                    var22 = var59;
                case Meta(var60):
                    var23 = var60;
                    var22 = var60;
                case Perk(var61):
                    var23 = var61;
                    var22 = var61;
                case Skin(var62):
                    var23 = var62;
                    var22 = var62;
                case Head(var63):
                    var23 = var63;
                    var22 = var63;
                case Aspect(var64):
                    var23 = var64;
                    var22 = var64;
                case BossRushStatueUnlock(var65):
                    var23 = var65;
                    var22 = var65;
            }
            if (!this.alreadyKnown(var22)) {
                iiKind2 = this.perks[this.curPerkId].ii.kind;
                switch (iiKind2) {
                    case Weapon(enumParam163):
                        var23 = enumParam163;
                    case Active(enumParam164):
                        var23 = enumParam164;
                    case Talisman(enumParam165):
                        var23 = enumParam165;
                    case BagItem(enumParam166):
                        var23 = enumParam166;
                    case __D_Passive:
                        var23 = null;
                    case Consumable(enumParam167):
                        var23 = enumParam167;
                    case PreciousLoot(enumParam168):
                        var23 = enumParam168;
                    case Meta(enumParam169):
                        var23 = enumParam169;
                    case Perk(enumParam170):
                        var23 = enumParam170;
                    case Skin(enumParam171):
                        var23 = enumParam171;
                    case Head(enumParam172):
                        var23 = enumParam172;
                    case Aspect(enumParam173):
                        var23 = enumParam173;
                    case BossRushStatueUnlock(enumParam174):
                        var23 = enumParam174;
                }
                var87 = !this.requirementsOk(var23);
            } else {
                var87 = true;
            }
            if (var87) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                this.hero.applyItemPickEffect(this.source, this.perks[this.curPerkId].ii);
                pt = this.perks[this.curPerkId].fb.localToGlobal(null);
                HUD.ME.onItemPick(this.perks[this.curPerkId].ii, pt.x + Std.int(this.get_pixelScale() * 12.0), pt.y + Std.int(this.get_pixelScale() * 12.0));
                this.hero.updateLifeBar();
                this.perkFlow.reflow();
                this.select(this.curPerkId);
                if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) == 0) {
                    this.title.set_text(Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null));
                } else {
                    this.title.set_text(if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) > 1) {
                        Lang.t.get("CHOISISSEZ ::n:: MUTATIONS", { _n: this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) });
                    } else {
                        Lang.t.get("CHOISISSEZ 1 MUTATION", null);
                    });
                }
            }
        }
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

    public function goToPrevCategory(): Void {
        var var15: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var var17: Bool;
        var ii3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var tier13: String;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier23: String;
        var var21: Bool;
        var ii4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var tier14: String;
        var var180: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var22: Bool;
        if (this.perks[this.curPerkId].ii != null) {
            var ii2: tool.InventItem = this.perks[this.curPerkId].ii;
            if (ii2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam219):
                        var15 = enumParam219;
                    case Active(enumParam220):
                        var15 = enumParam220;
                    case Talisman(enumParam221):
                        var15 = enumParam221;
                    case BagItem(enumParam222):
                        var15 = enumParam222;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam223):
                        var15 = enumParam223;
                    case PreciousLoot(enumParam224):
                        var15 = enumParam224;
                    case Meta(enumParam225):
                        var15 = enumParam225;
                    case Perk(enumParam226):
                        var15 = enumParam226;
                    case Skin(enumParam227):
                        var15 = enumParam227;
                    case Head(enumParam228):
                        var15 = enumParam228;
                    case Aspect(enumParam229):
                        var15 = enumParam229;
                    case BossRushStatueUnlock(enumParam230):
                        var15 = enumParam230;
                }
                ii2._itemData = dataItem.byId.get(var15);
            }
            var tier12: String = ii2._itemData.tier1;
            var15 = "Brutality";
            if (tier12 != "Brutality") {
                if (ii2._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = ii2.kind;
                    switch (kind3) {
                        case Weapon(enumParam231):
                            var15 = enumParam231;
                        case Active(enumParam232):
                            var15 = enumParam232;
                        case Talisman(enumParam233):
                            var15 = enumParam233;
                        case BagItem(enumParam234):
                            var15 = enumParam234;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam235):
                            var15 = enumParam235;
                        case PreciousLoot(enumParam236):
                            var15 = enumParam236;
                        case Meta(enumParam237):
                            var15 = enumParam237;
                        case Perk(enumParam238):
                            var15 = enumParam238;
                        case Skin(enumParam239):
                            var15 = enumParam239;
                        case Head(enumParam240):
                            var15 = enumParam240;
                        case Aspect(enumParam241):
                            var15 = enumParam241;
                        case BossRushStatueUnlock(enumParam242):
                            var15 = enumParam242;
                    }
                    ii2._itemData = dataItem2.byId.get(var15);
                }
                tier22 = ii2._itemData.tier2;
                var15 = "Brutality";
                var17 = tier22 == "Brutality";
            } else {
                var17 = true;
            }
        } else {
            var17 = true;
        }
        if (var17 && this.neutFirstPerk != null) {
            this.select(this.perks.indexOf(this.neutFirstPerk, null));
        } else {
            if (this.perks[this.curPerkId].ii != null) {
                ii3 = this.perks[this.curPerkId].ii;
                if (ii3._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = ii3.kind;
                    switch (kind4) {
                        case Weapon(enumParam243):
                            var15 = enumParam243;
                        case Active(enumParam244):
                            var15 = enumParam244;
                        case Talisman(enumParam245):
                            var15 = enumParam245;
                        case BagItem(enumParam246):
                            var15 = enumParam246;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam247):
                            var15 = enumParam247;
                        case PreciousLoot(enumParam248):
                            var15 = enumParam248;
                        case Meta(enumParam249):
                            var15 = enumParam249;
                        case Perk(enumParam250):
                            var15 = enumParam250;
                        case Skin(enumParam251):
                            var15 = enumParam251;
                        case Head(enumParam252):
                            var15 = enumParam252;
                        case Aspect(enumParam253):
                            var15 = enumParam253;
                        case BossRushStatueUnlock(enumParam254):
                            var15 = enumParam254;
                    }
                    ii3._itemData = dataItem3.byId.get(var15);
                }
                tier13 = ii3._itemData.tier1;
                var15 = "Tactic";
                if (tier13 != "Tactic") {
                    if (ii3._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = ii3.kind;
                        switch (kind5) {
                            case Weapon(enumParam255):
                                var15 = enumParam255;
                            case Active(enumParam256):
                                var15 = enumParam256;
                            case Talisman(enumParam257):
                                var15 = enumParam257;
                            case BagItem(enumParam258):
                                var15 = enumParam258;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam259):
                                var15 = enumParam259;
                            case PreciousLoot(enumParam260):
                                var15 = enumParam260;
                            case Meta(enumParam261):
                                var15 = enumParam261;
                            case Perk(enumParam262):
                                var15 = enumParam262;
                            case Skin(enumParam263):
                                var15 = enumParam263;
                            case Head(enumParam264):
                                var15 = enumParam264;
                            case Aspect(enumParam265):
                                var15 = enumParam265;
                            case BossRushStatueUnlock(enumParam266):
                                var15 = enumParam266;
                        }
                        ii3._itemData = dataItem4.byId.get(var15);
                    }
                    tier23 = ii3._itemData.tier2;
                    var15 = "Tactic";
                    var21 = tier23 == "Tactic";
                } else {
                    var21 = true;
                }
            } else {
                var21 = true;
            }
            if (var21 && this.brutFirstPerk != null) {
                this.select(this.perks.indexOf(this.brutFirstPerk, null));
            } else {
                if (this.perks[this.curPerkId].ii != null) {
                    ii4 = this.perks[this.curPerkId].ii;
                    if (ii4._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = ii4.kind;
                        switch (kind6) {
                            case Weapon(enumParam267):
                                var15 = enumParam267;
                            case Active(enumParam268):
                                var15 = enumParam268;
                            case Talisman(enumParam269):
                                var15 = enumParam269;
                            case BagItem(enumParam270):
                                var15 = enumParam270;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam271):
                                var15 = enumParam271;
                            case PreciousLoot(enumParam272):
                                var15 = enumParam272;
                            case Meta(enumParam273):
                                var15 = enumParam273;
                            case Perk(enumParam274):
                                var15 = enumParam274;
                            case Skin(enumParam275):
                                var15 = enumParam275;
                            case Head(enumParam276):
                                var15 = enumParam276;
                            case Aspect(enumParam277):
                                var15 = enumParam277;
                            case BossRushStatueUnlock(enumParam278):
                                var15 = enumParam278;
                        }
                        ii4._itemData = dataItem5.byId.get(var15);
                    }
                    tier14 = ii4._itemData.tier1;
                    var180 = "Survival";
                    if (tier14 != "Survival") {
                        if (ii4._itemData == null) {
                            dataItem6 = Data.item;
                            kind7 = ii4.kind;
                            switch (kind7) {
                                case Weapon(enumParam279):
                                    var180 = enumParam279;
                                case Active(enumParam280):
                                    var180 = enumParam280;
                                case Talisman(enumParam281):
                                    var180 = enumParam281;
                                case BagItem(enumParam282):
                                    var180 = enumParam282;
                                case __D_Passive:
                                    var180 = null;
                                case Consumable(enumParam283):
                                    var180 = enumParam283;
                                case PreciousLoot(enumParam284):
                                    var180 = enumParam284;
                                case Meta(enumParam285):
                                    var180 = enumParam285;
                                case Perk(enumParam286):
                                    var180 = enumParam286;
                                case Skin(enumParam287):
                                    var180 = enumParam287;
                                case Head(enumParam288):
                                    var180 = enumParam288;
                                case Aspect(enumParam289):
                                    var180 = enumParam289;
                                case BossRushStatueUnlock(enumParam290):
                                    var180 = enumParam290;
                            }
                            ii4._itemData = dataItem6.byId.get(var180);
                        }
                        var22 = ii4._itemData.tier2 == "Survival";
                    } else {
                        var22 = true;
                    }
                } else {
                    var22 = true;
                }
                if (var22 && this.tactFirstPerk != null) {
                    this.select(this.perks.indexOf(this.tactFirstPerk, null));
                } else {
                    if (this.survFirstPerk != null) {
                        this.select(this.perks.indexOf(this.survFirstPerk, null));
                    }
                }
            }
        }
    }

    public function goToNextCategory(): Void {
        var ii2: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var18: String;
        var tier12: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var var20: Bool;
        var ii3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var tier13: String;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier23: String;
        var var21: Bool;
        var ii4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var tier14: String;
        var var194: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var22: Bool;
        if (this.perks[this.curPerkId].ii == null && this.brutFirstPerk != null) {
            this.select(this.perks.indexOf(this.brutFirstPerk, null));
        } else {
            if (this.perks[this.curPerkId].ii != null) {
                ii2 = this.perks[this.curPerkId].ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(enumParam233):
                            var18 = enumParam233;
                        case Active(enumParam234):
                            var18 = enumParam234;
                        case Talisman(enumParam235):
                            var18 = enumParam235;
                        case BagItem(enumParam236):
                            var18 = enumParam236;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam237):
                            var18 = enumParam237;
                        case PreciousLoot(enumParam238):
                            var18 = enumParam238;
                        case Meta(enumParam239):
                            var18 = enumParam239;
                        case Perk(enumParam240):
                            var18 = enumParam240;
                        case Skin(enumParam241):
                            var18 = enumParam241;
                        case Head(enumParam242):
                            var18 = enumParam242;
                        case Aspect(enumParam243):
                            var18 = enumParam243;
                        case BossRushStatueUnlock(enumParam244):
                            var18 = enumParam244;
                    }
                    ii2._itemData = dataItem.byId.get(var18);
                }
                tier12 = ii2._itemData.tier1;
                var18 = "Brutality";
                if (tier12 != "Brutality") {
                    if (ii2._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii2.kind;
                        switch (kind3) {
                            case Weapon(enumParam245):
                                var18 = enumParam245;
                            case Active(enumParam246):
                                var18 = enumParam246;
                            case Talisman(enumParam247):
                                var18 = enumParam247;
                            case BagItem(enumParam248):
                                var18 = enumParam248;
                            case __D_Passive:
                                var18 = null;
                            case Consumable(enumParam249):
                                var18 = enumParam249;
                            case PreciousLoot(enumParam250):
                                var18 = enumParam250;
                            case Meta(enumParam251):
                                var18 = enumParam251;
                            case Perk(enumParam252):
                                var18 = enumParam252;
                            case Skin(enumParam253):
                                var18 = enumParam253;
                            case Head(enumParam254):
                                var18 = enumParam254;
                            case Aspect(enumParam255):
                                var18 = enumParam255;
                            case BossRushStatueUnlock(enumParam256):
                                var18 = enumParam256;
                        }
                        ii2._itemData = dataItem2.byId.get(var18);
                    }
                    tier22 = ii2._itemData.tier2;
                    var18 = "Brutality";
                    var20 = tier22 == "Brutality";
                } else {
                    var20 = true;
                }
            } else {
                var20 = true;
            }
            if (var20 && this.tactFirstPerk != null) {
                this.select(this.perks.indexOf(this.tactFirstPerk, null));
            } else {
                if (this.perks[this.curPerkId].ii != null) {
                    ii3 = this.perks[this.curPerkId].ii;
                    if (ii3._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = ii3.kind;
                        switch (kind4) {
                            case Weapon(enumParam257):
                                var18 = enumParam257;
                            case Active(enumParam258):
                                var18 = enumParam258;
                            case Talisman(enumParam259):
                                var18 = enumParam259;
                            case BagItem(enumParam260):
                                var18 = enumParam260;
                            case __D_Passive:
                                var18 = null;
                            case Consumable(enumParam261):
                                var18 = enumParam261;
                            case PreciousLoot(enumParam262):
                                var18 = enumParam262;
                            case Meta(enumParam263):
                                var18 = enumParam263;
                            case Perk(enumParam264):
                                var18 = enumParam264;
                            case Skin(enumParam265):
                                var18 = enumParam265;
                            case Head(enumParam266):
                                var18 = enumParam266;
                            case Aspect(enumParam267):
                                var18 = enumParam267;
                            case BossRushStatueUnlock(enumParam268):
                                var18 = enumParam268;
                        }
                        ii3._itemData = dataItem3.byId.get(var18);
                    }
                    tier13 = ii3._itemData.tier1;
                    var18 = "Tactic";
                    if (tier13 != "Tactic") {
                        if (ii3._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = ii3.kind;
                            switch (kind5) {
                                case Weapon(enumParam269):
                                    var18 = enumParam269;
                                case Active(enumParam270):
                                    var18 = enumParam270;
                                case Talisman(enumParam271):
                                    var18 = enumParam271;
                                case BagItem(enumParam272):
                                    var18 = enumParam272;
                                case __D_Passive:
                                    var18 = null;
                                case Consumable(enumParam273):
                                    var18 = enumParam273;
                                case PreciousLoot(enumParam274):
                                    var18 = enumParam274;
                                case Meta(enumParam275):
                                    var18 = enumParam275;
                                case Perk(enumParam276):
                                    var18 = enumParam276;
                                case Skin(enumParam277):
                                    var18 = enumParam277;
                                case Head(enumParam278):
                                    var18 = enumParam278;
                                case Aspect(enumParam279):
                                    var18 = enumParam279;
                                case BossRushStatueUnlock(enumParam280):
                                    var18 = enumParam280;
                            }
                            ii3._itemData = dataItem4.byId.get(var18);
                        }
                        tier23 = ii3._itemData.tier2;
                        var18 = "Tactic";
                        var21 = tier23 == "Tactic";
                    } else {
                        var21 = true;
                    }
                } else {
                    var21 = true;
                }
                if (var21 && this.survFirstPerk != null) {
                    this.select(this.perks.indexOf(this.survFirstPerk, null));
                } else {
                    if (this.perks[this.curPerkId].ii != null) {
                        ii4 = this.perks[this.curPerkId].ii;
                        if (ii4._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = ii4.kind;
                            switch (kind6) {
                                case Weapon(enumParam281):
                                    var18 = enumParam281;
                                case Active(enumParam282):
                                    var18 = enumParam282;
                                case Talisman(enumParam283):
                                    var18 = enumParam283;
                                case BagItem(enumParam284):
                                    var18 = enumParam284;
                                case __D_Passive:
                                    var18 = null;
                                case Consumable(enumParam285):
                                    var18 = enumParam285;
                                case PreciousLoot(enumParam286):
                                    var18 = enumParam286;
                                case Meta(enumParam287):
                                    var18 = enumParam287;
                                case Perk(enumParam288):
                                    var18 = enumParam288;
                                case Skin(enumParam289):
                                    var18 = enumParam289;
                                case Head(enumParam290):
                                    var18 = enumParam290;
                                case Aspect(enumParam291):
                                    var18 = enumParam291;
                                case BossRushStatueUnlock(enumParam292):
                                    var18 = enumParam292;
                            }
                            ii4._itemData = dataItem5.byId.get(var18);
                        }
                        tier14 = ii4._itemData.tier1;
                        var194 = "Survival";
                        if (tier14 != "Survival") {
                            if (ii4._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = ii4.kind;
                                switch (kind7) {
                                    case Weapon(enumParam293):
                                        var194 = enumParam293;
                                    case Active(enumParam294):
                                        var194 = enumParam294;
                                    case Talisman(enumParam295):
                                        var194 = enumParam295;
                                    case BagItem(enumParam296):
                                        var194 = enumParam296;
                                    case __D_Passive:
                                        var194 = null;
                                    case Consumable(enumParam297):
                                        var194 = enumParam297;
                                    case PreciousLoot(enumParam298):
                                        var194 = enumParam298;
                                    case Meta(enumParam299):
                                        var194 = enumParam299;
                                    case Perk(enumParam300):
                                        var194 = enumParam300;
                                    case Skin(enumParam301):
                                        var194 = enumParam301;
                                    case Head(enumParam302):
                                        var194 = enumParam302;
                                    case Aspect(enumParam303):
                                        var194 = enumParam303;
                                    case BossRushStatueUnlock(enumParam304):
                                        var194 = enumParam304;
                                }
                                ii4._itemData = dataItem6.byId.get(var194);
                            }
                            var22 = ii4._itemData.tier2 == "Survival";
                        } else {
                            var22 = true;
                        }
                    } else {
                        var22 = true;
                    }
                    if (var22 && this.neutFirstPerk != null) {
                        this.select(this.perks.indexOf(this.neutFirstPerk, null));
                    } else {
                        if (this.brutFirstPerk != null) {
                            this.select(this.perks.indexOf(this.brutFirstPerk, null));
                        }
                    }
                }
            }
        }
    }

    public function isVisible(k: String): Bool {
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem(k)) {
            if (pr.Game.ME.data.cgData != null) {
                return !pr.Game.ME.data.cgData.itemIsLocked(k);
            }
            return true;
        }
        return false;
    }

    public function getMaxPerksHere(): Int {
        var maxTotalPerk: Int = (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.mutationLimit > -1 ? pr.Game.ME.data.cgData.mutationLimit : Std.int(cast 3));
        var maxPerkHere: Int = (Std.is(this.source, en.inter.npc.PerkMaster) ? (cast this.source : en.inter.npc.PerkMaster).maxPerkHere : 99);
        return (maxTotalPerk < maxPerkHere ? maxTotalPerk : maxPerkHere);
    }

    public function alreadyKnown(k: String): Bool {
        return this.hero.inventory.hasItem(k);
    }

    public function requirementsOk(k: String): Bool {
        var i: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = Data.item.byId.get(k);
        if (i.commonProps.minPerks != null && this.hero.inventory.countItemGroup(12) < cast(i.commonProps.minPerks, Int)) {
            return false;
        }
        if (cast(i.commonProps.perkInFirstShopOnly, Bool) && this.getMaxPerksHere() != 1 && !this.perkAllowBypass.exists(k)) {
            return false;
        }
        var isUniquePerk: Bool = false;
        var iTags: Array<{ var tag: String; }> = cast i.tags;
        var idx: Int = 0;
        while (idx < iTags.length) {
            var ii: Int = idx;
            idx++;
            var tag: { var tag: String; } = iTags[ii];
            if (tag.tag == "UniquePerk") {
                isUniquePerk = true;
                break;
            }
        }
        if (isUniquePerk && this.hero.inventory.hasItem((i.commonProps : Data.Item_commonProps).item.id)) {
            return false;
        }
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.isItemDisabled(k)) {
            return false;
        }
        if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) <= 0) {
            return false;
        }
        return true;
    }

    public function getResetCost(): Int {
        if (pr.Game.ME.isTraining() || pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.shouldPerkResetBeFree()) {
            return 0;
        }
        var var7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("PerkResetCosts"));
        var a: Array<Float> = (var7 == null ? null : var7.value0);
        var var13: Float = (pr.Game.ME.data.perkResetCount >= a.length ? a[a.length - 1] : a[pr.Game.ME.data.perkResetCount]);
        return Std.int(var13);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.showRightAndPerks(null);
        }
    }

    public override function onResize(): Void {
        super.onResize();
        this.count.onResize();
        this.fCount.reflow();
        var fCount2: h2d.Flow = this.fCount;
        var var74: Float = this.fControlLabel.x + this.fControlLabel.get_outerWidth() - this.fCount.get_outerWidth();
        var var83: Float = this.fControlLabel.y - this.fCount.get_outerHeight() - Std.int(this.get_pixelScale() * 10.0);
        fCount2.posChanged = true;
        fCount2.x = var74;
        fCount2.posChanged = true;
        fCount2.y = var83;
        var var86: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var coWindowWid: String = "co_windowWid";
        var v02: Null<Float> = (cast Data.gui.byId.get(coWindowWid) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + coWindowWid;
        }
        this.perkMask.width = Std.int(var86 * (cast(v02, Float) * 0.01));
        var var25: Int = Std.int(this.get_pixelScale() * 200.0);
        this.perkMask.height = var25;
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.perkMask.height * 0.9);
        var boxScroller2: UIBox = this.boxScroller;
        var boxScroller3: UIBox = this.boxScroller;
        var var117: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 0.5;
        boxScroller2.posChanged = true;
        boxScroller2.x = var117;
        boxScroller2.posChanged = true;
        boxScroller2.y = this.perkMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var141: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var141;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        var perkInter2: h2d.Interactive = this.perkInter;
        var perkMaskWidth: Int = this.perkMask.width;
        perkInter2.width = perkMaskWidth;
        var perkInter3: h2d.Interactive = this.perkInter;
        var perkMaskHeight: Int = this.perkMask.height;
        perkInter3.height = perkMaskHeight;
        var perkFlow2: h2d.Flow = this.perkFlow;
        var boxScroller5: UIBox = this.boxScroller;
        var var172: Float = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(this.get_pixelScale() * 10.0);
        perkFlow2.posChanged = true;
        perkFlow2.x = var172;
        this.perkFlow.reflow();
        this.fbMain.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var var184: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fbMain.getProperties(this.title).paddingBottom = var184;
        this.title.onResize();
        var line3: HSprite = this.line;
        var var194: Int = this.perkMask.width - Std.int(this.get_pixelScale() * 12.0);
        var line2: HSprite = this.line;
        var offset: h2d.col.IPoint;
        if (!line2.destroyed && line2.lib != null && line2.groupName != null && line2.frameData != null) {
            var frameData2: FrameData = line2.frameData;
            line2.rawTile.setPosition(frameData2.x, frameData2.y);
            line2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            offset = new h2d.col.IPoint();
            var pivot2: SpritePivot = line2.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                offset.x = -Std.int(line2.pivot.coordX + realX2);
                offset.y = -Std.int(line2.pivot.coordY + realY2);
            } else {
                var pivot2b: SpritePivot = line2.pivot;
                if (!pivot2b.isUndefined && pivot2b.usingFactor) {
                    offset.x = -Std.int(realWid2 * line2.pivot.centerFactorX + realX2);
                    offset.y = -Std.int(realHei2 * line2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line2.rawTile.width;
            var rawTileHeight: Float = line2.rawTile.height;
            offset = new h2d.col.IPoint();
            var pivot3: SpritePivot = line2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                offset.x = -Std.int(line2.pivot.coordX);
                offset.y = -Std.int(line2.pivot.coordY);
            } else {
                var pivot3b: SpritePivot = line2.pivot;
                if (!pivot3b.isUndefined && pivot3b.usingFactor) {
                    offset.x = -Std.int(rawTileWidth * line2.pivot.centerFactorX);
                    offset.y = -Std.int(rawTileHeight * line2.pivot.centerFactorY);
                }
            }
        }
        line2.rawTile.dx = offset.x;
        line2.rawTile.dy = offset.y;
        line3.posChanged = true;
        line3.scaleX = var194 / line2.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale2;
        this.fbMain.reflow();
        var fbMain2: FlowBox = this.fbMain;
        var var271: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbMainBox: UIBox = this.fbMain.box;
        var var287: Float = Std.int(var271 - (fbMainBox.wid + Std.int(fbMainBox.padH * fbMainBox.get_pixelScale()) * 2)) >> 1;
        var var298: Float = Std.int(pr.Game.ME.hud.perkStock.localToGlobal(null).y - this.fbMain.get_outerHeight()) * 0.5;
        fbMain2.posChanged = true;
        fbMain2.x = var287;
        fbMain2.posChanged = true;
        fbMain2.y = var298;
        var gb2: HSprite = this.gb;
        var pixelScale3: Int = Std.int(this.get_pixelScale());
        gb2.posChanged = true;
        gb2.x = pixelScale3;
        var gb3: HSprite = this.gb;
        gb3.posChanged = true;
        gb3.y = this.perkMask.height;
        var gb4: HSprite = this.gb;
        var perkMaskWidth2: Int = this.perkMask.width;
        var gb5: HSprite = this.gb;
        var offset2: h2d.col.IPoint;
        if (!gb5.destroyed && gb5.lib != null && gb5.groupName != null && gb5.frameData != null) {
            var frameData3: FrameData = gb5.frameData;
            gb5.rawTile.setPosition(frameData3.x, frameData3.y);
            gb5.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            offset2 = new h2d.col.IPoint();
            var pivot4: SpritePivot = gb5.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                offset2.x = -Std.int(gb5.pivot.coordX + realX3);
                offset2.y = -Std.int(gb5.pivot.coordY + realY3);
            } else {
                var pivot4b: SpritePivot = gb5.pivot;
                if (!pivot4b.isUndefined && pivot4b.usingFactor) {
                    offset2.x = -Std.int(realWid3 * gb5.pivot.centerFactorX + realX3);
                    offset2.y = -Std.int(realHei3 * gb5.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gb5.rawTile.width;
            var rawTileHeight2: Float = gb5.rawTile.height;
            offset2 = new h2d.col.IPoint();
            var pivot5: SpritePivot = gb5.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                offset2.x = -Std.int(gb5.pivot.coordX);
                offset2.y = -Std.int(gb5.pivot.coordY);
            } else {
                var pivot5b: SpritePivot = gb5.pivot;
                if (!pivot5b.isUndefined && pivot5b.usingFactor) {
                    offset2.x = -Std.int(rawTileWidth2 * gb5.pivot.centerFactorX);
                    offset2.y = -Std.int(rawTileHeight2 * gb5.pivot.centerFactorY);
                }
            }
        }
        gb5.rawTile.dx = offset2.x;
        gb5.rawTile.dy = offset2.y;
        gb4.posChanged = true;
        gb4.scaleY = perkMaskWidth2 / gb5.rawTile.height;
        var gb6: HSprite = this.gb;
        var var398: Float = this.get_pixelScale() * 0.15;
        gb6.posChanged = true;
        gb6.scaleX = var398;
        var gt2: HSprite = this.gt;
        var var403: Float = this.get_pixelScale() * 0.15;
        gt2.posChanged = true;
        gt2.scaleX = var403;
        var gt3: HSprite = this.gt;
        var perkMaskWidth3: Int = this.perkMask.width;
        var gt4: HSprite = this.gt;
        var offset3: h2d.col.IPoint;
        if (!gt4.destroyed && gt4.lib != null && gt4.groupName != null && gt4.frameData != null) {
            var frameData4: FrameData = gt4.frameData;
            gt4.rawTile.setPosition(frameData4.x, frameData4.y);
            gt4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            offset3 = new h2d.col.IPoint();
            var pivot6: SpritePivot = gt4.pivot;
            if (!pivot6.isUndefined && !pivot6.usingFactor) {
                offset3.x = -Std.int(gt4.pivot.coordX + realX4);
                offset3.y = -Std.int(gt4.pivot.coordY + realY4);
            } else {
                var pivot6b: SpritePivot = gt4.pivot;
                if (!pivot6b.isUndefined && pivot6b.usingFactor) {
                    offset3.x = -Std.int(realWid4 * gt4.pivot.centerFactorX + realX4);
                    offset3.y = -Std.int(realHei4 * gt4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = gt4.rawTile.width;
            var rawTileHeight3: Float = gt4.rawTile.height;
            offset3 = new h2d.col.IPoint();
            var pivot7: SpritePivot = gt4.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                offset3.x = -Std.int(gt4.pivot.coordX);
                offset3.y = -Std.int(gt4.pivot.coordY);
            } else {
                var pivot7b: SpritePivot = gt4.pivot;
                if (!pivot7b.isUndefined && pivot7b.usingFactor) {
                    offset3.x = -Std.int(rawTileWidth3 * gt4.pivot.centerFactorX);
                    offset3.y = -Std.int(rawTileHeight3 * gt4.pivot.centerFactorY);
                }
            }
        }
        gt4.rawTile.dx = offset3.x;
        gt4.rawTile.dy = offset3.y;
        gt3.posChanged = true;
        gt3.scaleY = perkMaskWidth3 / gt4.rawTile.height;
        var gt5: HSprite = this.gt;
        gt5.posChanged = true;
        gt5.x = this.perkMask.width;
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
        this.select(this.curPerkId, true);
    }

    public override function update(): Void {
        if (this.controller != null) {
            var var169: Bool;
            if (this.curPerkId < this.perks.length - 1) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var var164: Bool;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    var parent2: tool.Controller;
                    parent2 = controller6.parent;
                    var var144: Bool;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[12]) && !parent2.padIsDown(parent2.get_bindings().padB[12]) && !parent2.padIsDown(parent2.get_bindings().padC[12])) {
                        var var110: Int;
                        var110 = parent2.get_bindings().primary[12];
                        var var118: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var110 >= 0 ? hxd.Key.isDown(var110) : false);
                        var var19: Bool;
                        if (!var118) {
                            var var122: Int;
                            var122 = parent2.get_bindings().secondary[12];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var122 >= 0) {
                                var19 = hxd.Key.isDown(var122);
                            } else {
                                var19 = false;
                            }
                        } else {
                            var19 = true;
                        }
                        if (!var19) {
                            var var134: Int;
                            var134 = parent2.get_bindings().third[12];
                            var var21: Bool = (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var134 >= 0 ? hxd.Key.isDown(var134) : false);
                            var144 = var21;
                        } else {
                            var144 = true;
                        }
                    } else {
                        var144 = true;
                    }
                    var164 = var144 || parent2.padIsDown(parent2.defaultInputsForDir(12)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(12)[1]);
                } else {
                    var164 = false;
                }
                var169 = var164 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller7.parent;
                    var var249: Bool;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[12]) && !parent3.padIsPressed(parent3.get_bindings().padB[12]) && !parent3.padIsPressed(parent3.get_bindings().padC[12])) {
                        var var211: Int;
                        var211 = parent3.get_bindings().primary[12];
                        var var221: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var211 >= 0 ? hxd.Key.isPressed(var211) : false);
                        var var235: Bool;
                        if (!var221) {
                            var var225: Int;
                            var225 = parent3.get_bindings().secondary[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var225 >= 0) {
                                var235 = hxd.Key.isPressed(var225);
                            } else {
                                var235 = false;
                            }
                        } else {
                            var235 = true;
                        }
                        if (!var235) {
                            var var239: Int;
                            var239 = parent3.get_bindings().third[12];
                            var var24: Bool = (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var239 >= 0 ? hxd.Key.isPressed(var239) : false);
                            var249 = var24;
                        } else {
                            var249 = true;
                        }
                    } else {
                        var249 = true;
                    }
                    var169 = var249 || parent3.padIsPressed(parent3.defaultInputsForDir(12)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(12)[1]);
                } else {
                    var169 = false;
                }
            }
            if (var169) {
                var var271: Bool;
                var271 = Math.isNaN(this.cpBaseX);
                if (!var271) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    for (var27 in cd2.cdList) {
                        if (var27.k == 75497472) {
                            var cdList2: Array<CdInst>;
                            cdList2 = cast cd2.cdList;
                            cd2.cdList.remove(var27);
                            var27.frames = 0.0;
                            var27.cb = null;
                            var k2: Int;
                            k2 = var27.k;
                            cd2.fastCheck.remove(var27.k);
                            break;
                        }
                    }
                    var fb2: FlowBox;
                    fb2 = this.perks[this.curPerkId].fb;
                    fb2.posChanged = true;
                    fb2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curPerkId + 1);
                var cd3: Cooldown;
                cd3 = this.cd;
                cd3._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, false, null);
                var cd4: Cooldown;
                cd4 = this.cd;
                cd4._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var var502: Bool;
            if (this.curPerkId > 0) {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var var495: Bool;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    var parent4: tool.Controller;
                    parent4 = controller8.parent;
                    var var475: Bool;
                    if (!parent4.padIsDown(parent4.get_bindings().padA[10]) && !parent4.padIsDown(parent4.get_bindings().padB[10]) && !parent4.padIsDown(parent4.get_bindings().padC[10])) {
                        var var436: Int;
                        var436 = parent4.get_bindings().primary[10];
                        var var446: Bool = (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var436 >= 0 ? hxd.Key.isDown(var436) : false);
                        var var460: Bool;
                        if (!var446) {
                            var var450: Int;
                            var450 = parent4.get_bindings().secondary[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var450 >= 0) {
                                var460 = hxd.Key.isDown(var450);
                            } else {
                                var460 = false;
                            }
                        } else {
                            var460 = true;
                        }
                        if (!var460) {
                            var var464: Int;
                            var464 = parent4.get_bindings().third[10];
                            var var474: Bool = (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var464 >= 0 ? hxd.Key.isDown(var464) : false);
                            var475 = var474;
                        } else {
                            var475 = true;
                        }
                    } else {
                        var475 = true;
                    }
                    var495 = var475 || parent4.padIsDown(parent4.defaultInputsForDir(10)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(10)[1]);
                } else {
                    var495 = false;
                }
                var502 = var495 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller9: tool.Controller.ControllerAccess;
                controller9 = this.controller;
                if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller9.parent;
                    var var582: Bool;
                    if (!parent5.padIsPressed(parent5.get_bindings().padA[10]) && !parent5.padIsPressed(parent5.get_bindings().padB[10]) && !parent5.padIsPressed(parent5.get_bindings().padC[10])) {
                        var var544: Int;
                        var544 = parent5.get_bindings().primary[10];
                        var var554: Bool = (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var544 >= 0 ? hxd.Key.isPressed(var544) : false);
                        var var568: Bool;
                        if (!var554) {
                            var var558: Int;
                            var558 = parent5.get_bindings().secondary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var558 >= 0) {
                                var568 = hxd.Key.isPressed(var558);
                            } else {
                                var568 = false;
                            }
                        } else {
                            var568 = true;
                        }
                        if (!var568) {
                            var var572: Int;
                            var572 = parent5.get_bindings().third[10];
                            var var41: Bool = (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var572 >= 0 ? hxd.Key.isPressed(var572) : false);
                            var582 = var41;
                        } else {
                            var582 = true;
                        }
                    } else {
                        var582 = true;
                    }
                    var502 = var582 || parent5.padIsPressed(parent5.defaultInputsForDir(10)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(10)[1]);
                } else {
                    var502 = false;
                }
            }
            if (var502) {
                var var604: Bool;
                var604 = Math.isNaN(this.cpBaseX);
                if (!var604) {
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    for (var610 in cd5.cdList) {
                        if (var610.k == 75497472) {
                            var cdList3: Array<CdInst>;
                            cdList3 = cast cd5.cdList;
                            cd5.cdList.remove(var610);
                            var610.frames = 0.0;
                            var610.cb = null;
                            var k3: Int;
                            k3 = var610.k;
                            cd5.fastCheck.remove(var610.k);
                            break;
                        }
                    }
                    var fb3: FlowBox;
                    fb3 = this.perks[this.curPerkId].fb;
                    fb3.posChanged = true;
                    fb3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curPerkId - 1);
                var cd6: Cooldown;
                cd6 = this.cd;
                cd6._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, false, null);
                var cd7: Cooldown;
                cd7 = this.cd;
                cd7._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var var842: Bool;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                var parent6: tool.Controller;
                parent6 = controller10.parent;
                var var822: Bool;
                if (!parent6.padIsDown(parent6.get_bindings().padA[12]) && !parent6.padIsDown(parent6.get_bindings().padB[12]) && !parent6.padIsDown(parent6.get_bindings().padC[12])) {
                    var var783: Int;
                    var783 = parent6.get_bindings().primary[12];
                    var var793: Bool = (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var783 >= 0 ? hxd.Key.isDown(var783) : false);
                    var var807: Bool;
                    if (!var793) {
                        var var797: Int;
                        var797 = parent6.get_bindings().secondary[12];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var797 >= 0) {
                            var807 = hxd.Key.isDown(var797);
                        } else {
                            var807 = false;
                        }
                    } else {
                        var807 = true;
                    }
                    if (!var807) {
                        var var811: Int;
                        var811 = parent6.get_bindings().third[12];
                        var var821: Bool = (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var811 >= 0 ? hxd.Key.isDown(var811) : false);
                        var822 = var821;
                    } else {
                        var822 = true;
                    }
                } else {
                    var822 = true;
                }
                var842 = var822 || parent6.padIsDown(parent6.defaultInputsForDir(12)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(12)[1]);
            } else {
                var842 = false;
            }
            var var944: Bool;
            if (!var842) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var var941: Bool;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent7: tool.Controller;
                    parent7 = controller2.parent;
                    var var921: Bool;
                    if (!parent7.padIsDown(parent7.get_bindings().padA[10]) && !parent7.padIsDown(parent7.get_bindings().padB[10]) && !parent7.padIsDown(parent7.get_bindings().padC[10])) {
                        var var884: Int;
                        var884 = parent7.get_bindings().primary[10];
                        var var894: Bool = (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var884 >= 0 ? hxd.Key.isDown(var884) : false);
                        var var907: Bool;
                        if (!var894) {
                            var var898: Int;
                            var898 = parent7.get_bindings().secondary[10];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var898 >= 0) {
                                var907 = hxd.Key.isDown(var898);
                            } else {
                                var907 = false;
                            }
                        } else {
                            var907 = true;
                        }
                        if (!var907) {
                            var var911: Int;
                            var911 = parent7.get_bindings().third[10];
                            var var44: Bool = (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var911 >= 0 ? hxd.Key.isDown(var911) : false);
                            var921 = var44;
                        } else {
                            var921 = true;
                        }
                    } else {
                        var921 = true;
                    }
                    var941 = var921 || parent7.padIsDown(parent7.defaultInputsForDir(10)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(10)[1]);
                } else {
                    var941 = false;
                }
                var944 = !var941;
            } else {
                var944 = false;
            }
            if (var944) {
                var cd8: Cooldown;
                cd8 = this.cd;
                for (var951 in cd8.cdList) {
                    if (var951.k == 218103808) {
                        var cdList4: Array<CdInst>;
                        cdList4 = cast cd8.cdList;
                        cd8.cdList.remove(var951);
                        var951.frames = 0.0;
                        var951.cb = null;
                        var k4: Int;
                        k4 = var951.k;
                        cd8.fastCheck.remove(var951.k);
                        break;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var1042: Bool;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                var parent8: tool.Controller;
                parent8 = controller11.parent;
                if (!parent8.padIsPressed(parent8.get_bindings().padA[22]) && !parent8.padIsPressed(parent8.get_bindings().padB[22]) && !parent8.padIsPressed(parent8.get_bindings().padC[22])) {
                    var var1004: Int;
                    var1004 = parent8.get_bindings().primary[22];
                    var var1014: Bool = (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1004 >= 0 ? hxd.Key.isPressed(var1004) : false);
                    var var1028: Bool;
                    if (!var1014) {
                        var var1018: Int;
                        var1018 = parent8.get_bindings().secondary[22];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1018 >= 0) {
                            var1028 = hxd.Key.isPressed(var1018);
                        } else {
                            var1028 = false;
                        }
                    } else {
                        var1028 = true;
                    }
                    if (!var1028) {
                        var var1032: Int;
                        var1032 = parent8.get_bindings().third[22];
                        var var45: Bool = (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1032 >= 0 ? hxd.Key.isPressed(var1032) : false);
                        var1042 = var45;
                    } else {
                        var1042 = true;
                    }
                } else {
                    var1042 = true;
                }
            } else {
                var1042 = false;
            }
            if (var1042) {
                this.goToPrevCategory();
            } else {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var var1123: Bool;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent9: tool.Controller;
                    parent9 = controller3.parent;
                    if (!parent9.padIsPressed(parent9.get_bindings().padA[23]) && !parent9.padIsPressed(parent9.get_bindings().padB[23]) && !parent9.padIsPressed(parent9.get_bindings().padC[23])) {
                        var var1086: Int;
                        var1086 = parent9.get_bindings().primary[23];
                        var var1096: Bool = (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1086 >= 0 ? hxd.Key.isPressed(var1086) : false);
                        var var1109: Bool;
                        if (!var1096) {
                            var var1100: Int;
                            var1100 = parent9.get_bindings().secondary[23];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1100 >= 0) {
                                var1109 = hxd.Key.isPressed(var1100);
                            } else {
                                var1109 = false;
                            }
                        } else {
                            var1109 = true;
                        }
                        if (!var1109) {
                            var var1113: Int;
                            var1113 = parent9.get_bindings().third[23];
                            var var48: Bool = (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1113 >= 0 ? hxd.Key.isPressed(var1113) : false);
                            var1123 = var48;
                        } else {
                            var1123 = true;
                        }
                    } else {
                        var1123 = true;
                    }
                } else {
                    var1123 = false;
                }
                if (var1123) {
                    this.goToNextCategory();
                } else {
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    var var1204: Bool;
                    if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                        var parent10: tool.Controller;
                        parent10 = controller4.parent;
                        if (!parent10.padIsPressed(parent10.get_bindings().padA[14]) && !parent10.padIsPressed(parent10.get_bindings().padB[14]) && !parent10.padIsPressed(parent10.get_bindings().padC[14])) {
                            var var1167: Int;
                            var1167 = parent10.get_bindings().primary[14];
                            var var1177: Bool = (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1167 >= 0 ? hxd.Key.isPressed(var1167) : false);
                            var var1190: Bool;
                            if (!var1177) {
                                var var1181: Int;
                                var1181 = parent10.get_bindings().secondary[14];
                                if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1181 >= 0) {
                                    var1190 = hxd.Key.isPressed(var1181);
                                } else {
                                    var1190 = false;
                                }
                            } else {
                                var1190 = true;
                            }
                            if (!var1190) {
                                var var1194: Int;
                                var1194 = parent10.get_bindings().third[14];
                                var var51: Bool = (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1194 >= 0 ? hxd.Key.isPressed(var1194) : false);
                                var1204 = var51;
                            } else {
                                var1204 = true;
                            }
                        } else {
                            var1204 = true;
                        }
                    } else {
                        var1204 = false;
                    }
                    if (var1204) {
                        this.onValidate();
                    } else {
                        var controller5: tool.Controller.ControllerAccess;
                        controller5 = this.controller;
                        var var1285: Bool;
                        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                            var parent11: tool.Controller;
                            parent11 = controller5.parent;
                            if (!parent11.padIsPressed(parent11.get_bindings().padA[16]) && !parent11.padIsPressed(parent11.get_bindings().padB[16]) && !parent11.padIsPressed(parent11.get_bindings().padC[16])) {
                                var var1248: Int;
                                var1248 = parent11.get_bindings().primary[16];
                                var var1258: Bool = (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1248 >= 0 ? hxd.Key.isPressed(var1248) : false);
                                var var1271: Bool;
                                if (!var1258) {
                                    var var1262: Int;
                                    var1262 = parent11.get_bindings().secondary[16];
                                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1262 >= 0) {
                                        var1271 = hxd.Key.isPressed(var1262);
                                    } else {
                                        var1271 = false;
                                    }
                                } else {
                                    var1271 = true;
                                }
                                if (!var1271) {
                                    var var1275: Int;
                                    var1275 = parent11.get_bindings().third[16];
                                    var var54: Bool = (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1275 >= 0 ? hxd.Key.isPressed(var1275) : false);
                                    var1285 = var54;
                                } else {
                                    var1285 = true;
                                }
                            } else {
                                var1285 = true;
                            }
                        } else {
                            var1285 = false;
                        }
                        if (var1285) {
                            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                            var tw2: Tweenie;
                            tw2 = this.tw;
                            

                            
                            

                            

                            tw2.create_(function(): Dynamic { return this.fCount.alpha; }, function(var1: Dynamic): Void { this.fCount.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                            var tw3: Tweenie;
                            tw3 = this.tw;
                            

                            
                            

                            

                            tw3.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                            var tw4: Tweenie;
                            tw4 = this.tw;
                            

                            
                            

                            

                            var fbMainY: Float;
                            fbMainY = this.fbMain.y;
                            var var1316: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
                            tw4.create_(function(): Dynamic { return this.fbMain.y; }, function(var1: Dynamic) {
        var arg0FbMain: FlowBox = this.fbMain;
        arg0FbMain.posChanged = true;
        arg0FbMain.y = cast(var1, Float);
    }, null, fbMainY - var1316, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(75497472)) {
            var fb2: FlowBox = this.perks[this.curPerkId].fb;
            var var29: Float = this.cpBaseX + Math.cos(this.ftime / 1.25) * 10.0;
            fb2.posChanged = true;
            fb2.x = var29;
        }
        var var33: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var39: Float = 0.2 * Math.cos(var33 * cast(v02, Float));
        this.selection.alpha = 0.8 + var39;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_37307(a: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }, b: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }): Int {
        if (a.tier1 == "Brutality" && b.tier1 != "Brutality") {
            return -1;
        }
        if (b.tier1 == "Brutality" && a.tier1 != "Brutality") {
            return 1;
        }
        if (a.tier1 == "Tactic" && b.tier1 != "Tactic") {
            return -1;
        }
        if (b.tier1 == "Tactic" && a.tier1 != "Tactic") {
            return 1;
        }
        if (a.tier1 == "Survival" && b.tier1 != "Survival") {
            return -1;
        }
        if (b.tier1 == "Survival" && a.tier1 != "Survival") {
            return 1;
        }
        return Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null));
    }

    public static function __anon_37336(): Void {
    }
}
