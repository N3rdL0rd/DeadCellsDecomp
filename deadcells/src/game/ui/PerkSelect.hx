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
    public var selection: h2d.ScaleGrid;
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
        var view = this;
        super(Main.ME);
        this.hero = hero;
        this.source = source;
        if (Std.is(source, en.inter.npc.PerkMaster)) {
            this.perkAllowBypass = cast ((cast source : en.inter.npc.PerkMaster).perkAllowBypass);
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
        this.fbMain.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "Title", null), null, this.fbMain, null);
        var maxPerksHere: Int = this.getMaxPerksHere();
        maxPerksHere -= this.hero.inventory.countItemGroup(12);
        if (maxPerksHere == 0) {
            this.title.set_text(Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null));
        } else {
            this.title.set_text(this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) > 1
            ? Lang.t.get("CHOISISSEZ ::n:: MUTATIONS", { _n: this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) })
            : Lang.t.get("CHOISISSEZ 1 MUTATION", null));
        }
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
        cast { acts: [22, 23], label: Lang.t.get("Changer de catégorie", null), cond: (null : (Void -> Bool)) },
        cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) },
        cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }];
        super.createControlLabel(controls);
        this.fCount = new h2d.Flow(null);
        this.fCount.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconGold"), this.fCount);
        this.count.setValue(pr.Game.ME.data.money, false);
        var count: Count = this.count;
        var get2: Int = cast(Text.COLORS.get("GO"), Int);
        count.text.set_textColor(get2);
        this.perkMask = new h2d.Mask(0, 0, this.fbMain);
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.perkMask.addChild(this.boxScroller);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var perkMask: h2d.Object = this.perkMask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (perkMask != null) {
            perkMask.addChild(hSprite3);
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
        this.perkInter = new h2d.Interactive(0.0, 0.0, this.perkMask, null);
        this.perkInter.onWheel = function(e: hxd.Event) {
            var flag: Bool;
            var sprite: HSprite;
            var pivot2: Float;
            var box2: UIBox;
            var value: Float;
            var value2: Float;
            var flow: h2d.Flow;
            var centerFactorX: Float;
            var hSprite2: Float;
            var flow2: h2d.Flow;
            var value3: Float;
            var n: Float;
            var value4: Float;
            var flow3: h2d.Flow;
            var value5: Float;
            var flow4: h2d.Flow;
            var n2: Int;
            var n3: Int;
            var tweenie: Tweenie;
            var value6: Float;
            var box3: UIBox;
            var n4: Int;
            var value7: Float;
            var fn: (Void -> Dynamic);
            var fn2: (Void -> Float);
            var fn3: ((Dynamic) -> Void);
            var n5: ((Float) -> Void);
            var _tween: Tween;
            if (view.controller != null) {
                var arg0Controller: tool.Controller.ControllerAccess = view.controller;
                flag = arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer;
            } else {
                flag = true;
            }
            if (flag) {
                return;
            }
            if (e.wheelDelta > 0.0 && view.perkFlow.y > -view.perkFlow.get_outerHeight() + view.perkMask.height || e.wheelDelta < 1.0 && view.perkFlow.y < 0.0) {
                var slider = view.sliderScroller;
                var top = view.boxScroller.y;
                var box = view.boxScroller;
                var extent: Float = box.hei + Std.int(box.padV * box.get_pixelScale()) * 2;
                var position = top + extent * -(view.perkFlow.y / (view.perkFlow.get_outerHeight() - view.perkMask.height));
                slider.y = position;
                if (e.wheelDelta > 0.0) {
                    var f = view.perkFlow;
                    var step = view.get_pixelScale() * 20.0;
                    var nextY = f.y - Std.int(step);
                    f.y = nextY;
                } else if (e.wheelDelta < 1.0) {
                    var f = view.perkFlow;
                    var step = view.get_pixelScale() * 20.0;
                    var nextY = f.y + Std.int(step);
                    f.y = nextY;
                }
                if (view.perkFlow.y > 0.0) {
                    var f = view.perkFlow;
                    f.y = 0.0;
                }
                if (view.perkFlow.y < -view.perkFlow.get_outerHeight() + view.perkMask.height) {
                    var f = view.perkFlow;
                    var clampY: Float = -view.perkFlow.get_outerHeight() + view.perkMask.height;
                    f.y = clampY;
                }
                var manager = view.tw;
                var from = view.boxScroller.y;
                var bounds = view.boxScroller;
                var base = bounds.hei;
                var padding = bounds.padV * bounds.get_pixelScale();
                var tween = manager.create_(function(): Dynamic { return view.sliderScroller.y; }, function(_setV: Dynamic) {
                    var marker = view.sliderScroller;
                    marker.y = cast(_setV, Float);
                }, null, from + (base + Std.int(padding) * 2) * -(view.perkFlow.y / (view.perkFlow.get_outerHeight() - view.perkMask.height)), null, 200.0);
            }
        };
        this.perkFlow = new h2d.Flow(this.perkMask);
        this.perkFlow.set_isVertical(true);
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.perkFlow);
        this.perkFlow.getProperties(this.selection).set_isAbsolute(true);
        var items: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (item in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
            if (item.group == 12 && view.isVisible(item.id) && item.droppable) {
                items.push(item);
            }
        }
        var perkItems: Array<Rows.ItemRow2> = items;
        perkItems.sort(function(a: Rows.ItemRow2, b: Rows.ItemRow2): Int {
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
        });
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
                var zzSmooth2: Null<Bool> = null;
                var perkFlow: h2d.Object = this.perkFlow;
                l = new HSprite(Assets.ui, "walterWhite", 0);
                if (perkFlow != null) {
                    perkFlow.addChild(l);
                }
                var lPivot: SpritePivot;
                lPivot = l.pivot;
                lPivot.centerFactorX = 0.0;
                lPivot.centerFactorY = 0.0;
                lPivot.usingFactor = true;
                lPivot.isUndefined = false;
                if (zzSmooth2 != null) {
                    l.smooth = zzSmooth2;
                }
                var v02: Null<Float>;
                var rpGuiKey = "co_alphaLine";
                v02 = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey;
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
            view.perkFlow.set_verticalSpacing(Std.int(view.get_pixelScale() * 2.0));
            var n5: Int = 0;
            while (n5 < texts.length) {
                var t: Text = texts[n5];
                n5++;
                t.onResize();
                var view2: PerkSelect = view;
                var pixelScale2: Float = view2.get_pixelScale();
                var paddingLeft: Int = Std.int(pixelScale2 * 5.0);
                var view3: PerkSelect = view;
                view3.perkFlow.getProperties(t).paddingLeft = paddingLeft;
            }
            var n6: Int = 0;
            while (n6 < lines.length) {
                var l: HSprite = lines[n6];
                n6++;
                var view4: PerkSelect = view;
                var perkMaskWidth: Int = view4.perkMask.width;
                var view5: PerkSelect = view;
                var pixelScale4: Float = view5.get_pixelScale();
                var scaleX: Float = perkMaskWidth - Std.int(pixelScale4 * 6.0);
                l.scaleX = scaleX;
                var pivot2: PerkSelect = view;
                var pixelScale6: Float = pivot2.get_pixelScale();
                l.scaleY = pixelScale6;
                var view6: PerkSelect = view;
                var pixelScale8: Float = view6.get_pixelScale();
                var paddingLeft2: Int = Std.int(pixelScale8 * 3.0);
                var view7: PerkSelect = view;
                var properties: h2d.Flow.FlowProperties = view7.perkFlow.getProperties(l);
                properties.paddingLeft = paddingLeft2;
                var view8: PerkSelect = view;
                var pixelScale10: Float = view8.get_pixelScale();
                var paddingTop: Int = Std.int(pixelScale10 * 3.0);
                view.perkFlow.getProperties(l).paddingBottom = view.perkFlow.getProperties(l).paddingTop = paddingTop;
            }
            for (p in view.perks) {
                p.fb.reflow();
            }
            return;
        };
        var n7: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 0;
        var centerFactorY2: Null<Float> = cast 0;
        var zzSmooth3: Null<Bool> = null;
        var zzParent0: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n7 == null) {
            n7 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "gradientTop", n7);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(centerFactorX2, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.gt = hSprite2;
        var gt2: HSprite = this.gt;
        gt2.rotation = Math.PI / 2.0;
        var gtColor: h3d.Vector = this.gt.color;
        var value8: Null<Float> = 1.0;
        if (value8 == null) {
            value8 = 1.0;
        }
        var n: Int = Std.int(cast(value8, Float) * 255.0) << 24 | 1383997;
        gtColor.x = (n >> 16 & 255) / 255.0;
        gtColor.y = (n >> 8 & 255) / 255.0;
        gtColor.z = (n & 255) / 255.0;
        gtColor.w = (n >>> 24) / 255.0;
        var n8: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 0;
        var centerFactorY3: Null<Float> = cast 0;
        var zzSmooth4: Null<Bool> = null;
        var zzParent1: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n8 == null) {
            n8 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "gradientTop", n8);
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX3, Float);
        pivot5.centerFactorY = cast(centerFactorY3, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite4.smooth = zzSmooth4;
        }
        this.gb = hSprite4;
        var gb2: HSprite = this.gb;
        gb2.rotation = -Math.PI / 2.0;
        var gbColor: h3d.Vector = this.gb.color;
        var value9: Null<Float> = 1.0;
        if (value9 == null) {
            value9 = 1.0;
        }
        var n9: Int = Std.int(cast(value9, Float) * 255.0) << 24 | 1383997;
        gbColor.x = (n9 >> 16 & 255) / 255.0;
        gbColor.y = (n9 >> 8 & 255) / 255.0;
        gbColor.z = (n9 & 255) / 255.0;
        gbColor.w = (n9 >>> 24) / 255.0;
        this.curPerkId = 0;
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.onResize();
        var fbMain3: FlowBox = this.fbMain;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fbMain3.y -= customStageHeight;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return view.fbMain.y; }, function(_setV: Dynamic) {
            var arg0FbMain: FlowBox = view.fbMain;
            arg0FbMain.y = cast(_setV, Float);
        }, null, this.fbMain.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
            var fn4: (Void -> Float);
            var fn5: ((Float) -> Void);
            var arg0Tw: Tweenie = view.tw;
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return view.fCount.alpha; }, function(_setV: Dynamic): Void { view.fCount.alpha = cast(_setV, Float); }, null, 1.0, null, 100.0);
            var arg0Tw2: Tweenie = view.tw;
            _tween = arg0Tw2.create_(function(): Dynamic { return view.fControlLabel.alpha; }, function(_setV: Dynamic): Void { view.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, null, 100.0);
        };
    }

    public function addPerk(ii: tool.InventItem): { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; } {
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
        var str3: String;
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
        var fbPerk: FlowBox = FlowBox.createBoxMain(this.perkFlow, (ii != null ? 5 : 10), 5, 0);
        fbPerk.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        fbPerk.box.alpha = 0.2;
        fbPerk.set_enableInteractive(true);
        fbPerk.interactive.set_cursor(hxd.Cursor.Button);
        fbPerk.interactive.propagateEvents = true;
        var perk: { var canBeSelected: (Void -> Bool); var fb: FlowBox; var ii: tool.InventItem; } = { fb: fbPerk, ii: ii, canBeSelected: null };
        this.perks.push(perk);
        fbPerk.interactive.onMove = (this_) -> {
        var indexOf: Int = this.perks.indexOf(perk, null);
        this.select(indexOf, false, false);
        return;
    };
        fbPerk.interactive.onClick = (this_) -> {
        var indexOf: Int = this.perks.indexOf(perk, null);
        this.select(indexOf, false, false);
        this.onValidate();
        return;
    };
        if (ii != null) {
            var iiKind: tool.InventItemKind = ii.kind;
            switch (iiKind) {
                case Weapon(enumParam1728):
                    enumParam = enumParam1728;
                case Active(enumParam1729):
                    enumParam = enumParam1729;
                case Talisman(enumParam1730):
                    enumParam = enumParam1730;
                case BagItem(enumParam1731):
                    enumParam = enumParam1731;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam1732):
                    enumParam = enumParam1732;
                case PreciousLoot(enumParam1733):
                    enumParam = enumParam1733;
                case Meta(enumParam1734):
                    enumParam = enumParam1734;
                case Perk(enumParam1735):
                    enumParam = enumParam1735;
                case Skin(enumParam1736):
                    enumParam = enumParam1736;
                case Head(enumParam1737):
                    enumParam = enumParam1737;
                case Aspect(enumParam1738):
                    enumParam = enumParam1738;
                case BossRushStatueUnlock(enumParam1739):
                    enumParam = enumParam1739;
            }
            var icon: Icon = Icon.createItemIcon(enumParam, fbPerk);
            var tName: Text = new Text(fbPerk, true, null);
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
                                case Weapon(var458):
                                    str = var458;
                                case Active(var459):
                                    str = var459;
                                case Talisman(var460):
                                    str = var460;
                                case BagItem(var461):
                                    str = var461;
                                case __D_Passive:
                                    str = null;
                                case Consumable(var463):
                                    str = var463;
                                case PreciousLoot(var464):
                                    str = var464;
                                case Meta(var465):
                                    str = var465;
                                case Perk(var466):
                                    str = var466;
                                case Skin(var467):
                                    str = var467;
                                case Head(var468):
                                    str = var468;
                                case Aspect(var469):
                                    str = var469;
                                case BossRushStatueUnlock(var470):
                                    str = var470;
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
                                case Weapon(var478):
                                    str = var478;
                                case Active(var479):
                                    str = var479;
                                case Talisman(var480):
                                    str = var480;
                                case BagItem(var481):
                                    str = var481;
                                case __D_Passive:
                                    str = null;
                                case Consumable(var483):
                                    str = var483;
                                case PreciousLoot(var484):
                                    str = var484;
                                case Meta(var485):
                                    str = var485;
                                case Perk(var486):
                                    str = var486;
                                case Skin(var487):
                                    str = var487;
                                case Head(var488):
                                    str = var488;
                                case Aspect(var489):
                                    str = var489;
                                case BossRushStatueUnlock(var490):
                                    str = var490;
                            }
                            ii._itemData = dataItem2.byId.get(str);
                        }
                        var tier = ii._itemData.tier1;
                        var rtInner = false;
                        if (ii.hasAffix("Legendary")) {
                            var langT3 = Lang.t;
                            var iiKind6 = ii.kind;
                            var str3:String;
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
                                    str3 = (onlyName25 : LocaleString).add(rtSuffix26);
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
                                    str3 = (onlyName26 : LocaleString).add(rtSuffix27);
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
                                    str3 = (onlyName27 : LocaleString).add(rtSuffix28);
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
                                    str3 = (onlyName28 : LocaleString).add(rtSuffix29);
                                case __D_Passive:
                                    str3 = "";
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
                                    str3 = (onlyName29 : LocaleString).add(rtSuffix30);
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
                                    str3 = (onlyName30 : LocaleString).add(rtSuffix31);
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
                                    str3 = (onlyName31 : LocaleString).add(rtSuffix32);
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
                                    str3 = (onlyName32 : LocaleString).add(rtSuffix33);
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
                                    str3 = (onlyName33 : LocaleString).add(rtSuffix34);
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
                                    str3 = (onlyName34 : LocaleString).add(rtSuffix35);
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
                                    str3 = (onlyName35 : LocaleString).add(rtSuffix36);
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
                                    str3 = (onlyName36 : LocaleString).add(rtSuffix37);
                            }
                            untranslated = langT3.untranslated("{" + str3 + "@LE}");
                        } else {
                            if (ii.hasAffix("Colorless")) {
                                var langT4 = Lang.t;
                                var iiKind7 = ii.kind;
                                var str3:String;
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
                                        str3 = (onlyName37 : LocaleString).add(rtSuffix38);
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
                                        str3 = (onlyName38 : LocaleString).add(rtSuffix39);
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
                                        str3 = (onlyName39 : LocaleString).add(rtSuffix40);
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
                                        str3 = (onlyName40 : LocaleString).add(rtSuffix41);
                                    case __D_Passive:
                                        str3 = "";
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
                                        str3 = (onlyName41 : LocaleString).add(rtSuffix42);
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
                                        str3 = (onlyName42 : LocaleString).add(rtSuffix43);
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
                                        str3 = (onlyName43 : LocaleString).add(rtSuffix44);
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
                                        str3 = (onlyName44 : LocaleString).add(rtSuffix45);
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
                                        str3 = (onlyName45 : LocaleString).add(rtSuffix46);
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
                                        str3 = (onlyName46 : LocaleString).add(rtSuffix47);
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
                                        str3 = (onlyName47 : LocaleString).add(rtSuffix48);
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
                                        str3 = (onlyName48 : LocaleString).add(rtSuffix49);
                                }
                                untranslated = langT4.untranslated("{" + str3 + "@CL}");
                            } else {
                                var flag2:Bool;
                                if (tier == null) {
                                    if (ii._itemData == null) {
                                        var dataItem3 = Data.item;
                                        var iiKind8 = ii.kind;
                                        var enumParam3:String;
                                        switch (iiKind8) {
                                            case Weapon(var735):
                                                enumParam3 = var735;
                                            case Active(var736):
                                                enumParam3 = var736;
                                            case Talisman(var737):
                                                enumParam3 = var737;
                                            case BagItem(var738):
                                                enumParam3 = var738;
                                            case __D_Passive:
                                                enumParam3 = null;
                                            case Consumable(var740):
                                                enumParam3 = var740;
                                            case PreciousLoot(var741):
                                                enumParam3 = var741;
                                            case Meta(var742):
                                                enumParam3 = var742;
                                            case Perk(var743):
                                                enumParam3 = var743;
                                            case Skin(var744):
                                                enumParam3 = var744;
                                            case Head(var745):
                                                enumParam3 = var745;
                                            case Aspect(var746):
                                                enumParam3 = var746;
                                            case BossRushStatueUnlock(var747):
                                                enumParam3 = var747;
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
                                            case Weapon(enumParam1740):
                                                enumParam3 = enumParam1740;
                                            case Active(enumParam1741):
                                                enumParam3 = enumParam1741;
                                            case Talisman(enumParam1742):
                                                enumParam3 = enumParam1742;
                                            case BagItem(enumParam1743):
                                                enumParam3 = enumParam1743;
                                            case __D_Passive:
                                                enumParam3 = null;
                                            case Consumable(enumParam1744):
                                                enumParam3 = enumParam1744;
                                            case PreciousLoot(enumParam1745):
                                                enumParam3 = enumParam1745;
                                            case Meta(enumParam1746):
                                                enumParam3 = enumParam1746;
                                            case Perk(enumParam1747):
                                                enumParam3 = enumParam1747;
                                            case Skin(enumParam1748):
                                                enumParam3 = enumParam1748;
                                            case Head(enumParam1749):
                                                enumParam3 = enumParam1749;
                                            case Aspect(enumParam1750):
                                                enumParam3 = enumParam1750;
                                            case BossRushStatueUnlock(enumParam1751):
                                                enumParam3 = enumParam1751;
                                        }
                                        ii._itemData = dataItem4.byId.get(enumParam3);
                                    }
                                    untranslated = ii.getHtmlName(ii._itemData.tier1);
                                } else {
                                    if (tier == "Brutality") {
                                        var langT5 = Lang.t;
                                        var iiKind10 = ii.kind;
                                        var str3:String;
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
                                                str3 = (onlyName49 : LocaleString).add(rtSuffix50);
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
                                                str3 = (onlyName50 : LocaleString).add(rtSuffix51);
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
                                                str3 = (onlyName51 : LocaleString).add(rtSuffix52);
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
                                                str3 = (onlyName52 : LocaleString).add(rtSuffix53);
                                            case __D_Passive:
                                                str3 = "";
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
                                                str3 = (onlyName53 : LocaleString).add(rtSuffix54);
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
                                                str3 = (onlyName54 : LocaleString).add(rtSuffix55);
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
                                                str3 = (onlyName55 : LocaleString).add(rtSuffix56);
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
                                                str3 = (onlyName56 : LocaleString).add(rtSuffix57);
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
                                                str3 = (onlyName57 : LocaleString).add(rtSuffix58);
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
                                                str3 = (onlyName58 : LocaleString).add(rtSuffix59);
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
                                                str3 = (onlyName59 : LocaleString).add(rtSuffix60);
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
                                                str3 = (onlyName60 : LocaleString).add(rtSuffix61);
                                        }
                                        untranslated = langT5.untranslated("{" + str3 + "@BR}");
                                    } else {
                                        if (tier == "Tactic") {
                                            var langT6 = Lang.t;
                                            var iiKind11 = ii.kind;
                                            var str3:String;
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
                                                    str3 = (onlyName61 : LocaleString).add(rtSuffix62);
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
                                                    str3 = (onlyName62 : LocaleString).add(rtSuffix63);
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
                                                    str3 = (onlyName63 : LocaleString).add(rtSuffix64);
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
                                                    str3 = (onlyName64 : LocaleString).add(rtSuffix65);
                                                case __D_Passive:
                                                    str3 = "";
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
                                                    str3 = (onlyName65 : LocaleString).add(rtSuffix66);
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
                                                    str3 = (onlyName66 : LocaleString).add(rtSuffix67);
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
                                                    str3 = (onlyName67 : LocaleString).add(rtSuffix68);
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
                                                    str3 = (onlyName68 : LocaleString).add(rtSuffix69);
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
                                                    str3 = (onlyName69 : LocaleString).add(rtSuffix70);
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
                                                    str3 = (onlyName70 : LocaleString).add(rtSuffix71);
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
                                                    str3 = (onlyName71 : LocaleString).add(rtSuffix72);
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
                                                    str3 = (onlyName72 : LocaleString).add(rtSuffix73);
                                            }
                                            untranslated = langT6.untranslated("{" + str3 + "@TA}");
                                        } else {
                                            if (tier == "Survival") {
                                                var langT7 = Lang.t;
                                                var iiKind12 = ii.kind;
                                                var str3:String;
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
                                                        str3 = (onlyName73 : LocaleString).add(rtSuffix74);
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
                                                        str3 = (onlyName74 : LocaleString).add(rtSuffix75);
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
                                                        str3 = (onlyName75 : LocaleString).add(rtSuffix76);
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
                                                        str3 = (onlyName76 : LocaleString).add(rtSuffix77);
                                                    case __D_Passive:
                                                        str3 = "";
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
                                                        str3 = (onlyName77 : LocaleString).add(rtSuffix78);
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
                                                        str3 = (onlyName78 : LocaleString).add(rtSuffix79);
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
                                                        str3 = (onlyName79 : LocaleString).add(rtSuffix80);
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
                                                        str3 = (onlyName80 : LocaleString).add(rtSuffix81);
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
                                                        str3 = (onlyName81 : LocaleString).add(rtSuffix82);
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
                                                        str3 = (onlyName82 : LocaleString).add(rtSuffix83);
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
                                                        str3 = (onlyName83 : LocaleString).add(rtSuffix84);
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
                                                        str3 = (onlyName84 : LocaleString).add(rtSuffix85);
                                                }
                                                untranslated = langT7.untranslated("{" + str3 + "@SU}");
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
            var tDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, true, fbPerk);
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
            fbPerk.addChild(subIcon);
            fbPerk.getProperties(subIcon).set_isAbsolute(true);
            fbPerk.onBeforeReflow = () -> {
        var str2: String;
        var pivot2: SpritePivot;
        var libDefaultCenterY: Float;
        var pivot3: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var str3: LibGroup;
        var sprite: HSprite;
        var frameData: FrameData;
        var lastPage2: Int;
        var frameData2: FrameData;
        var pivot4: SpritePivot;
        var libDefaultCenterY2: Float;
        var pivot5: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var libGroup2: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var libGroup3: LibGroup;
        var rtSuffix9: HSprite;
        var frameData4: FrameData;
        var lastPage3: Int;
        var frameData3: FrameData;
        var scaleX: Float;
        var onlyName16: Icon;
        var text: Text;
        var text2: Text;
        var rtSuffix17: Icon;
        var text3: Text;
        var text4: Text;
        var pixelScale: Float = this.get_pixelScale();
        subIcon.scaleX = pixelScale;
        subIcon.scaleY = pixelScale;
        var pixelScale2: Float = this.get_pixelScale();
        icon.scaleX = pixelScale2;
        icon.scaleY = pixelScale2;
        tName.onResize();
        var n: Int = Std.int(this.get_pixelScale() * 3.0);
        fbPerk.set_horizontalSpacing(n);
        var n2: Int = Std.int(this.perkMask.width - this.perkFlow.x);
        var maxWidth: Null<Int> = fbPerk.set_maxWidth(n2);
        fbPerk.set_minWidth(maxWidth);
        var minWidth: Int = Std.int(0.3 * cast(fbPerk.minWidth, Int));
        fbPerk.getProperties(tName).minWidth = minWidth;
        var maxWidthWanted: Int = Std.int(0.62 * cast(fbPerk.minWidth, Int));
        tDesc.maxWidthWanted = maxWidthWanted;
        tDesc.onResize();
        tDesc.onResize();
        var kind2: tool.InventItemKind = ii.kind;
        switch (kind2) {
            case Weapon(var26):
                var rtDup = var26;
                str2 = var26;
            case Active(var98):
                var rtDup = var98;
                str2 = var98;
            case Talisman(flag2):
                var rtDup = flag2;
                str2 = flag2;
            case BagItem(var100):
                var rtDup = var100;
                str2 = var100;
            case __D_Passive:
                str2 = null;
            case Consumable(var102):
                var rtDup = var102;
                str2 = var102;
            case PreciousLoot(var103):
                var rtDup = var103;
                str2 = var103;
            case Meta(var104):
                var rtDup = var104;
                str2 = var104;
            case Perk(var105):
                var rtDup = var105;
                str2 = var105;
            case Skin(var106):
                var rtDup = var106;
                str2 = var106;
            case Head(var107):
                var rtDup = var107;
                str2 = var107;
            case Aspect(var108):
                var rtDup = var108;
                str2 = var108;
            case BossRushStatueUnlock(var109):
                var rtDup = var109;
                str2 = var109;
        }
        if (this.alreadyKnown(str2)) {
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
            var enumParam2: String;
            var kind3: tool.InventItemKind = ii.kind;
            switch (kind3) {
                case Weapon(enumParam384):
                    enumParam2 = enumParam384;
                case Active(enumParam385):
                    enumParam2 = enumParam385;
                case Talisman(enumParam386):
                    enumParam2 = enumParam386;
                case BagItem(enumParam387):
                    enumParam2 = enumParam387;
                case __D_Passive:
                    enumParam2 = null;
                case Consumable(enumParam388):
                    enumParam2 = enumParam388;
                case PreciousLoot(enumParam389):
                    enumParam2 = enumParam389;
                case Meta(enumParam390):
                    enumParam2 = enumParam390;
                case Perk(enumParam391):
                    enumParam2 = enumParam391;
                case Skin(enumParam392):
                    enumParam2 = enumParam392;
                case Head(enumParam393):
                    enumParam2 = enumParam393;
                case Aspect(enumParam394):
                    enumParam2 = enumParam394;
                case BossRushStatueUnlock(enumParam395):
                    enumParam2 = enumParam395;
            }
            if (!this.requirementsOk(enumParam2)) {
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
                scaleX = this.get_pixelScale() * 0.75;
                subIcon.scaleX = scaleX;
                subIcon.scaleY = scaleX;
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
        var iiKind18: String;
        var iiKind19: String;
        var kind2: tool.InventItemKind = ii.kind;
        switch (kind2) {
            case Weapon(var5):
                iiKind18 = var5;
                iiKind19 = var5;
            case Active(n):
                iiKind18 = n;
                iiKind19 = n;
            case Talisman(var11):
                iiKind18 = var11;
                iiKind19 = var11;
            case BagItem(var12):
                iiKind18 = var12;
                iiKind19 = var12;
            case __D_Passive:
                iiKind19 = null;
            case Consumable(var14):
                iiKind18 = var14;
                iiKind19 = var14;
            case PreciousLoot(var15):
                iiKind18 = var15;
                iiKind19 = var15;
            case Meta(var16):
                iiKind18 = var16;
                iiKind19 = var16;
            case Perk(var17):
                iiKind18 = var17;
                iiKind19 = var17;
            case Skin(var18):
                iiKind18 = var18;
                iiKind19 = var18;
            case Head(var19):
                iiKind18 = var19;
                iiKind19 = var19;
            case Aspect(iiKind):
                iiKind18 = iiKind;
                iiKind19 = iiKind;
            case BossRushStatueUnlock(iiKind2):
                iiKind18 = iiKind2;
                iiKind19 = iiKind2;
        }
        if (!this.alreadyKnown(iiKind19)) {
            var enumParam2: String;
            var kind3: tool.InventItemKind = ii.kind;
            switch (kind3) {
                case Weapon(enumParam40):
                    iiKind18 = enumParam40;
                case Active(enumParam41):
                    iiKind18 = enumParam41;
                case Talisman(enumParam42):
                    iiKind18 = enumParam42;
                case BagItem(enumParam43):
                    iiKind18 = enumParam43;
                case __D_Passive:
                    iiKind18 = null;
                case Consumable(enumParam44):
                    iiKind18 = enumParam44;
                case PreciousLoot(enumParam45):
                    iiKind18 = enumParam45;
                case Meta(enumParam46):
                    iiKind18 = enumParam46;
                case Perk(enumParam47):
                    iiKind18 = enumParam47;
                case Skin(enumParam48):
                    iiKind18 = enumParam48;
                case Head(enumParam49):
                    iiKind18 = enumParam49;
                case Aspect(enumParam50):
                    iiKind18 = enumParam50;
                case BossRushStatueUnlock(enumParam51):
                    iiKind18 = enumParam51;
            }
            return this.requirementsOk(iiKind18);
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
        var tile: h2d.Tile = (this.perks[this.curPerkId].canBeSelected() ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
        this.selection.tile = tile;
        var selection3: h2d.ScaleGrid = this.selection;
        var x: Float = this.perks[this.curPerkId].fb.x - Std.int(this.get_pixelScale() * 2.0);
        var y: Float = this.perks[this.curPerkId].fb.y - Std.int(this.get_pixelScale() * 2.0);
        selection3.x = x;
        selection3.y = y;
        var selection4: h2d.ScaleGrid = this.selection;
        var fbBox: UIBox = this.perks[this.curPerkId].fb.box;
        var n: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2;
        var n2: Int = Std.int(this.get_pixelScale() * 4.0);
        var rtSpanpixelScale:Float = (n + n2);
        var pixelScale:Float = this.get_pixelScale();
        selection4.set_width(Std.int(rtSpanpixelScale / pixelScale));
        var selection2: h2d.ScaleGrid = this.selection;
        var fbBox2: UIBox = this.perks[this.curPerkId].fb.box;
        var n3: Int = fbBox2.hei + Std.int(fbBox2.padV * fbBox2.get_pixelScale()) * 2;
        var n4: Int = Std.int(this.get_pixelScale() * 5.0);
        var rtSpanpixelScale2:Float = (n3 + n4);
        var pixelScale2:Float = this.get_pixelScale();
        selection2.set_height(Std.int(rtSpanpixelScale2 / pixelScale2));
        var newY: Float = this.perkFlow.y;
        var _tween: Tween;
        if (scroll) {
            var value: Float = newY + this.perks[this.curPerkId].fb.y;
            var fbBox3: UIBox = this.perks[this.curPerkId].fb.box;
            var value2: Float = value + (fbBox3.hei + Std.int(fbBox3.padV * fbBox3.get_pixelScale()) * 2);
            if (this.perkMask.height * 0.75 < value2 && -(this.perkFlow.get_outerHeight() - this.perkMask.height) < newY) {
                var fbY: Float;
                fbY = this.perks[this.curPerkId].fb.y;
                var fbBox4: UIBox;
                fbBox4 = this.perks[this.curPerkId].fb.box;
                newY = -(fbY + (fbBox4.hei + Std.int(fbBox4.padV * fbBox4.get_pixelScale()) * 2) - this.perkMask.height * 0.75);
            } else {
                var value3: Float;
                value3 = newY + this.perks[this.curPerkId].fb.y;
                if (value3 < this.perkMask.height * 0.15 && newY < 0.0) {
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
                var perkFlow: h2d.Flow;
                perkFlow = this.perkFlow;
                perkFlow.y = newY;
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
        arg0PerkFlow.y = cast(_setV, Float);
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
            var value4: Float = newY + this.perkFlow.get_outerHeight();
            var value5: Float = (this.perkMask.height < value4 ? 1.0 : 0.0);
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
            var value6: Float = newY + this.perks[this.curPerkId].fb.y;
            var fbBox5: UIBox = this.perks[this.curPerkId].fb.box;
            var value7: Float = value6 + (fbBox5.hei + Std.int(fbBox5.padV * fbBox5.get_pixelScale()) * 2);
            if (this.perkMask.height < value7 && -(this.perkFlow.get_outerHeight() - this.perkMask.height) < newY) {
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
        arg0PerkFlow.y = cast(_setV, Float);
    }, null, newY, TType.TEaseOut, cast(v05, Float) * 1000.0);
            } else {
                var value8: Float;
                value8 = newY + this.perks[this.curPerkId].fb.y;
                if (value8 < 0.0 && newY < 0.0) {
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
        arg0PerkFlow.y = cast(_setV, Float);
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
    }, null, boxScrollerY + (hei + Std.int(value9) * 2) * -(newY / (this.perkFlow.get_outerHeight() - this.perkMask.height)), 200.0);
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
            var inlineL113: String = GetText.inlineL113(Lang.t, "Voulez vous vraiment réinitialiser vos mutations pour {::gold::@GO}{iconCoin@img} ?", { _gold: this.getResetCost() });
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            new Confirmation(this, inlineL113, () -> this.resetPerks(), function(): Void {
            }, null, null, (cast loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound));
        } else {
            this.resetPerks();
            this.onResize();
        }
    }

    public function resetPerks(): Void {
        var perkAllowBypass: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var enumParam: String;
        var str: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var kind4: tool.InventItemKind;
        var createItemIcon: Icon;
        var kind2: tool.InventItemKind;
        var hasPerkCooldownFor: Bool;
        var value: Float;
        var n: Null<Int>;
        var str2: String;
        for (i in this.hero.inventory.items.copy()) {
            if (i.isGroup(12) && !i.hasTag("UnrerollablePerk")) {
                perkAllowBypass = this.perkAllowBypass;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(var48):
                        enumParam = var48;
                        str = var48;
                    case Active(var49):
                        enumParam = var49;
                        str = var49;
                    case Talisman(var50):
                        enumParam = var50;
                        str = var50;
                    case BagItem(var51):
                        enumParam = var51;
                        str = var51;
                    case __D_Passive:
                        str = null;
                    case Consumable(var53):
                        enumParam = var53;
                        str = var53;
                    case PreciousLoot(var54):
                        enumParam = var54;
                        str = var54;
                    case Meta(var55):
                        enumParam = var55;
                        str = var55;
                    case Perk(var56):
                        enumParam = var56;
                        str = var56;
                    case Skin(var57):
                        enumParam = var57;
                        str = var57;
                    case Head(var58):
                        enumParam = var58;
                        str = var58;
                    case Aspect(var59):
                        enumParam = var59;
                        str = var59;
                    case BossRushStatueUnlock(var60):
                        enumParam = var60;
                        str = var60;
                }
                perkAllowBypass.set(str, true);
                this.hero.inventory.remove(i);
            }
        }
        this.hero.onEquipedItemsChange(true);
        this.hero.substractMoney(this.getResetCost());
        this.count.setValue(pr.Game.ME.data.money, true);
        this.perkFlow.reflow();
        var me: HUD = HUD.ME;
        me.perkStock.removeChildren();
        for (item in me.game.hero.inventory.items) {
            if (item._itemData == null) {
                dataItem = Data.item;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(var83):
                        enumParam = var83;
                        str = var83;
                    case Active(var84):
                        enumParam = var84;
                        str = var84;
                    case Talisman(var85):
                        enumParam = var85;
                        str = var85;
                    case BagItem(var86):
                        enumParam = var86;
                        str = var86;
                    case __D_Passive:
                        str = null;
                    case Consumable(var88):
                        enumParam = var88;
                        str = var88;
                    case PreciousLoot(var89):
                        enumParam = var89;
                        str = var89;
                    case Meta(var90):
                        enumParam = var90;
                        str = var90;
                    case Perk(var91):
                        enumParam = var91;
                        str = var91;
                    case Skin(var92):
                        enumParam = var92;
                        str = var92;
                    case Head(var93):
                        enumParam = var93;
                        str = var93;
                    case Aspect(var94):
                        enumParam = var94;
                        str = var94;
                    case BossRushStatueUnlock(var95):
                        enumParam = var95;
                        str = var95;
                }
                item._itemData = dataItem.byId.get(str);
            }
            if (item._itemData.group == 12) {
                kind4 = item.kind;
                switch (kind4) {
                    case Weapon(var103):
                        enumParam = var103;
                        str = var103;
                    case Active(var104):
                        enumParam = var104;
                        str = var104;
                    case Talisman(var105):
                        enumParam = var105;
                        str = var105;
                    case BagItem(var106):
                        enumParam = var106;
                        str = var106;
                    case __D_Passive:
                        str = null;
                    case Consumable(var108):
                        enumParam = var108;
                        str = var108;
                    case PreciousLoot(var109):
                        enumParam = var109;
                        str = var109;
                    case Meta(var110):
                        enumParam = var110;
                        str = var110;
                    case Perk(var111):
                        enumParam = var111;
                        str = var111;
                    case Skin(var112):
                        enumParam = var112;
                        str = var112;
                    case Head(var113):
                        enumParam = var113;
                        str = var113;
                    case Aspect(var114):
                        enumParam = var114;
                        str = var114;
                    case BossRushStatueUnlock(var115):
                        enumParam = var115;
                        str = var115;
                }
                createItemIcon = Icon.createItemIcon(str, me.perkStock);
                if (me.game != null && me.game.hero != null && !me.game.hero.destroyed) {
                    kind2 = item.kind;
                    switch (kind2) {
                        case Weapon(enumParam188):
                            enumParam = enumParam188;
                        case Active(enumParam189):
                            enumParam = enumParam189;
                        case Talisman(enumParam190):
                            enumParam = enumParam190;
                        case BagItem(enumParam191):
                            enumParam = enumParam191;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam192):
                            enumParam = enumParam192;
                        case PreciousLoot(enumParam193):
                            enumParam = enumParam193;
                        case Meta(enumParam194):
                            enumParam = enumParam194;
                        case Perk(enumParam195):
                            enumParam = enumParam195;
                        case Skin(enumParam196):
                            enumParam = enumParam196;
                        case Head(enumParam197):
                            enumParam = enumParam197;
                        case Aspect(enumParam198):
                            enumParam = enumParam198;
                        case BossRushStatueUnlock(enumParam199):
                            enumParam = enumParam199;
                    }
                    hasPerkCooldownFor = me.game.hero.hasPerkCooldownFor(null, enumParam);
                } else {
                    hasPerkCooldownFor = false;
                }
                createItemIcon.alpha = (hasPerkCooldownFor ? 0.25 : me.get_maxAlpha());
            }
        }
        me.perkStock.set_minWidth(me.perkStock.set_minHeight(me.game.hero.inventory.hasPerk() ? 24 : 0));
        me.updateLifeSize(null);
        me.onResize();
        var data: tool.GameData = pr.Game.ME.data;
        data.perkResetCount++;
        this.refreshResetLabel();
        if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) == 0) {
            this.title.set_text(Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null));
        } else {
            this.title.set_text(this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) > 1 ? Lang.t.get("CHOISISSEZ ::n:: MUTATIONS", { _n: this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) }) : Lang.t.get("CHOISISSEZ 1 MUTATION", null));
        }
    }

    public function onChoose(): Void {
        var enumParam: String;
        var str: String;
        var iiKind2: tool.InventItemKind;
        var flag: Bool;
        var pt: h2d.col.Point;
        if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) <= 0) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        } else {
            var iiKind: tool.InventItemKind = this.perks[this.curPerkId].ii.kind;
            switch (iiKind) {
                case Weapon(var53):
                    enumParam = var53;
                    str = var53;
                case Active(var54):
                    enumParam = var54;
                    str = var54;
                case Talisman(var55):
                    enumParam = var55;
                    str = var55;
                case BagItem(var56):
                    enumParam = var56;
                    str = var56;
                case __D_Passive:
                    str = null;
                case Consumable(var58):
                    enumParam = var58;
                    str = var58;
                case PreciousLoot(var59):
                    enumParam = var59;
                    str = var59;
                case Meta(var60):
                    enumParam = var60;
                    str = var60;
                case Perk(var61):
                    enumParam = var61;
                    str = var61;
                case Skin(var62):
                    enumParam = var62;
                    str = var62;
                case Head(var63):
                    enumParam = var63;
                    str = var63;
                case Aspect(var64):
                    enumParam = var64;
                    str = var64;
                case BossRushStatueUnlock(var65):
                    enumParam = var65;
                    str = var65;
            }
            if (!this.alreadyKnown(str)) {
                iiKind2 = this.perks[this.curPerkId].ii.kind;
                switch (iiKind2) {
                    case Weapon(enumParam163):
                        enumParam = enumParam163;
                    case Active(enumParam164):
                        enumParam = enumParam164;
                    case Talisman(enumParam165):
                        enumParam = enumParam165;
                    case BagItem(enumParam166):
                        enumParam = enumParam166;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam167):
                        enumParam = enumParam167;
                    case PreciousLoot(enumParam168):
                        enumParam = enumParam168;
                    case Meta(enumParam169):
                        enumParam = enumParam169;
                    case Perk(enumParam170):
                        enumParam = enumParam170;
                    case Skin(enumParam171):
                        enumParam = enumParam171;
                    case Head(enumParam172):
                        enumParam = enumParam172;
                    case Aspect(enumParam173):
                        enumParam = enumParam173;
                    case BossRushStatueUnlock(enumParam174):
                        enumParam = enumParam174;
                }
                flag = !this.requirementsOk(enumParam);
            } else {
                flag = true;
            }
            if (flag) {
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
        var enumParam: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var flag: Bool;
        var ii3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var tier13: String;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier23: String;
        var flag2: Bool;
        var ii4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var tier14: String;
        var enumParam2: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var flag3: Bool;
        if (this.perks[this.curPerkId].ii != null) {
            var ii2: tool.InventItem = this.perks[this.curPerkId].ii;
            if (ii2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam219):
                        enumParam = enumParam219;
                    case Active(enumParam220):
                        enumParam = enumParam220;
                    case Talisman(enumParam221):
                        enumParam = enumParam221;
                    case BagItem(enumParam222):
                        enumParam = enumParam222;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam223):
                        enumParam = enumParam223;
                    case PreciousLoot(enumParam224):
                        enumParam = enumParam224;
                    case Meta(enumParam225):
                        enumParam = enumParam225;
                    case Perk(enumParam226):
                        enumParam = enumParam226;
                    case Skin(enumParam227):
                        enumParam = enumParam227;
                    case Head(enumParam228):
                        enumParam = enumParam228;
                    case Aspect(enumParam229):
                        enumParam = enumParam229;
                    case BossRushStatueUnlock(enumParam230):
                        enumParam = enumParam230;
                }
                ii2._itemData = dataItem.byId.get(enumParam);
            }
            var tier12: String = ii2._itemData.tier1;
            enumParam = "Brutality";
            if (tier12 != "Brutality") {
                if (ii2._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = ii2.kind;
                    switch (kind3) {
                        case Weapon(enumParam231):
                            enumParam = enumParam231;
                        case Active(enumParam232):
                            enumParam = enumParam232;
                        case Talisman(enumParam233):
                            enumParam = enumParam233;
                        case BagItem(enumParam234):
                            enumParam = enumParam234;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam235):
                            enumParam = enumParam235;
                        case PreciousLoot(enumParam236):
                            enumParam = enumParam236;
                        case Meta(enumParam237):
                            enumParam = enumParam237;
                        case Perk(enumParam238):
                            enumParam = enumParam238;
                        case Skin(enumParam239):
                            enumParam = enumParam239;
                        case Head(enumParam240):
                            enumParam = enumParam240;
                        case Aspect(enumParam241):
                            enumParam = enumParam241;
                        case BossRushStatueUnlock(enumParam242):
                            enumParam = enumParam242;
                    }
                    ii2._itemData = dataItem2.byId.get(enumParam);
                }
                tier22 = ii2._itemData.tier2;
                enumParam = "Brutality";
                flag = tier22 == "Brutality";
            } else {
                flag = true;
            }
        } else {
            flag = true;
        }
        if (flag && this.neutFirstPerk != null) {
            this.select(this.perks.indexOf(this.neutFirstPerk, null));
        } else {
            if (this.perks[this.curPerkId].ii != null) {
                ii3 = this.perks[this.curPerkId].ii;
                if (ii3._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = ii3.kind;
                    switch (kind4) {
                        case Weapon(enumParam243):
                            enumParam = enumParam243;
                        case Active(enumParam244):
                            enumParam = enumParam244;
                        case Talisman(enumParam245):
                            enumParam = enumParam245;
                        case BagItem(enumParam246):
                            enumParam = enumParam246;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam247):
                            enumParam = enumParam247;
                        case PreciousLoot(enumParam248):
                            enumParam = enumParam248;
                        case Meta(enumParam249):
                            enumParam = enumParam249;
                        case Perk(enumParam250):
                            enumParam = enumParam250;
                        case Skin(enumParam251):
                            enumParam = enumParam251;
                        case Head(enumParam252):
                            enumParam = enumParam252;
                        case Aspect(enumParam253):
                            enumParam = enumParam253;
                        case BossRushStatueUnlock(enumParam254):
                            enumParam = enumParam254;
                    }
                    ii3._itemData = dataItem3.byId.get(enumParam);
                }
                tier13 = ii3._itemData.tier1;
                enumParam = "Tactic";
                if (tier13 != "Tactic") {
                    if (ii3._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = ii3.kind;
                        switch (kind5) {
                            case Weapon(enumParam255):
                                enumParam = enumParam255;
                            case Active(enumParam256):
                                enumParam = enumParam256;
                            case Talisman(enumParam257):
                                enumParam = enumParam257;
                            case BagItem(enumParam258):
                                enumParam = enumParam258;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam259):
                                enumParam = enumParam259;
                            case PreciousLoot(enumParam260):
                                enumParam = enumParam260;
                            case Meta(enumParam261):
                                enumParam = enumParam261;
                            case Perk(enumParam262):
                                enumParam = enumParam262;
                            case Skin(enumParam263):
                                enumParam = enumParam263;
                            case Head(enumParam264):
                                enumParam = enumParam264;
                            case Aspect(enumParam265):
                                enumParam = enumParam265;
                            case BossRushStatueUnlock(enumParam266):
                                enumParam = enumParam266;
                        }
                        ii3._itemData = dataItem4.byId.get(enumParam);
                    }
                    tier23 = ii3._itemData.tier2;
                    enumParam = "Tactic";
                    flag2 = tier23 == "Tactic";
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = true;
            }
            if (flag2 && this.brutFirstPerk != null) {
                this.select(this.perks.indexOf(this.brutFirstPerk, null));
            } else {
                if (this.perks[this.curPerkId].ii != null) {
                    ii4 = this.perks[this.curPerkId].ii;
                    if (ii4._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = ii4.kind;
                        switch (kind6) {
                            case Weapon(enumParam267):
                                enumParam = enumParam267;
                            case Active(enumParam268):
                                enumParam = enumParam268;
                            case Talisman(enumParam269):
                                enumParam = enumParam269;
                            case BagItem(enumParam270):
                                enumParam = enumParam270;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam271):
                                enumParam = enumParam271;
                            case PreciousLoot(enumParam272):
                                enumParam = enumParam272;
                            case Meta(enumParam273):
                                enumParam = enumParam273;
                            case Perk(enumParam274):
                                enumParam = enumParam274;
                            case Skin(enumParam275):
                                enumParam = enumParam275;
                            case Head(enumParam276):
                                enumParam = enumParam276;
                            case Aspect(enumParam277):
                                enumParam = enumParam277;
                            case BossRushStatueUnlock(enumParam278):
                                enumParam = enumParam278;
                        }
                        ii4._itemData = dataItem5.byId.get(enumParam);
                    }
                    tier14 = ii4._itemData.tier1;
                    enumParam2 = "Survival";
                    if (tier14 != "Survival") {
                        if (ii4._itemData == null) {
                            dataItem6 = Data.item;
                            kind7 = ii4.kind;
                            switch (kind7) {
                                case Weapon(enumParam279):
                                    enumParam2 = enumParam279;
                                case Active(enumParam280):
                                    enumParam2 = enumParam280;
                                case Talisman(enumParam281):
                                    enumParam2 = enumParam281;
                                case BagItem(enumParam282):
                                    enumParam2 = enumParam282;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam283):
                                    enumParam2 = enumParam283;
                                case PreciousLoot(enumParam284):
                                    enumParam2 = enumParam284;
                                case Meta(enumParam285):
                                    enumParam2 = enumParam285;
                                case Perk(enumParam286):
                                    enumParam2 = enumParam286;
                                case Skin(enumParam287):
                                    enumParam2 = enumParam287;
                                case Head(enumParam288):
                                    enumParam2 = enumParam288;
                                case Aspect(enumParam289):
                                    enumParam2 = enumParam289;
                                case BossRushStatueUnlock(enumParam290):
                                    enumParam2 = enumParam290;
                            }
                            ii4._itemData = dataItem6.byId.get(enumParam2);
                        }
                        flag3 = ii4._itemData.tier2 == "Survival";
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = true;
                }
                if (flag3 && this.tactFirstPerk != null) {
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
        var enumParam: String;
        var tier12: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var flag: Bool;
        var ii3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var tier13: String;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier23: String;
        var flag2: Bool;
        var ii4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var tier14: String;
        var enumParam2: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var flag3: Bool;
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
                            enumParam = enumParam233;
                        case Active(enumParam234):
                            enumParam = enumParam234;
                        case Talisman(enumParam235):
                            enumParam = enumParam235;
                        case BagItem(enumParam236):
                            enumParam = enumParam236;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam237):
                            enumParam = enumParam237;
                        case PreciousLoot(enumParam238):
                            enumParam = enumParam238;
                        case Meta(enumParam239):
                            enumParam = enumParam239;
                        case Perk(enumParam240):
                            enumParam = enumParam240;
                        case Skin(enumParam241):
                            enumParam = enumParam241;
                        case Head(enumParam242):
                            enumParam = enumParam242;
                        case Aspect(enumParam243):
                            enumParam = enumParam243;
                        case BossRushStatueUnlock(enumParam244):
                            enumParam = enumParam244;
                    }
                    ii2._itemData = dataItem.byId.get(enumParam);
                }
                tier12 = ii2._itemData.tier1;
                enumParam = "Brutality";
                if (tier12 != "Brutality") {
                    if (ii2._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii2.kind;
                        switch (kind3) {
                            case Weapon(enumParam245):
                                enumParam = enumParam245;
                            case Active(enumParam246):
                                enumParam = enumParam246;
                            case Talisman(enumParam247):
                                enumParam = enumParam247;
                            case BagItem(enumParam248):
                                enumParam = enumParam248;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam249):
                                enumParam = enumParam249;
                            case PreciousLoot(enumParam250):
                                enumParam = enumParam250;
                            case Meta(enumParam251):
                                enumParam = enumParam251;
                            case Perk(enumParam252):
                                enumParam = enumParam252;
                            case Skin(enumParam253):
                                enumParam = enumParam253;
                            case Head(enumParam254):
                                enumParam = enumParam254;
                            case Aspect(enumParam255):
                                enumParam = enumParam255;
                            case BossRushStatueUnlock(enumParam256):
                                enumParam = enumParam256;
                        }
                        ii2._itemData = dataItem2.byId.get(enumParam);
                    }
                    tier22 = ii2._itemData.tier2;
                    enumParam = "Brutality";
                    flag = tier22 == "Brutality";
                } else {
                    flag = true;
                }
            } else {
                flag = true;
            }
            if (flag && this.tactFirstPerk != null) {
                this.select(this.perks.indexOf(this.tactFirstPerk, null));
            } else {
                if (this.perks[this.curPerkId].ii != null) {
                    ii3 = this.perks[this.curPerkId].ii;
                    if (ii3._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = ii3.kind;
                        switch (kind4) {
                            case Weapon(enumParam257):
                                enumParam = enumParam257;
                            case Active(enumParam258):
                                enumParam = enumParam258;
                            case Talisman(enumParam259):
                                enumParam = enumParam259;
                            case BagItem(enumParam260):
                                enumParam = enumParam260;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam261):
                                enumParam = enumParam261;
                            case PreciousLoot(enumParam262):
                                enumParam = enumParam262;
                            case Meta(enumParam263):
                                enumParam = enumParam263;
                            case Perk(enumParam264):
                                enumParam = enumParam264;
                            case Skin(enumParam265):
                                enumParam = enumParam265;
                            case Head(enumParam266):
                                enumParam = enumParam266;
                            case Aspect(enumParam267):
                                enumParam = enumParam267;
                            case BossRushStatueUnlock(enumParam268):
                                enumParam = enumParam268;
                        }
                        ii3._itemData = dataItem3.byId.get(enumParam);
                    }
                    tier13 = ii3._itemData.tier1;
                    enumParam = "Tactic";
                    if (tier13 != "Tactic") {
                        if (ii3._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = ii3.kind;
                            switch (kind5) {
                                case Weapon(enumParam269):
                                    enumParam = enumParam269;
                                case Active(enumParam270):
                                    enumParam = enumParam270;
                                case Talisman(enumParam271):
                                    enumParam = enumParam271;
                                case BagItem(enumParam272):
                                    enumParam = enumParam272;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam273):
                                    enumParam = enumParam273;
                                case PreciousLoot(enumParam274):
                                    enumParam = enumParam274;
                                case Meta(enumParam275):
                                    enumParam = enumParam275;
                                case Perk(enumParam276):
                                    enumParam = enumParam276;
                                case Skin(enumParam277):
                                    enumParam = enumParam277;
                                case Head(enumParam278):
                                    enumParam = enumParam278;
                                case Aspect(enumParam279):
                                    enumParam = enumParam279;
                                case BossRushStatueUnlock(enumParam280):
                                    enumParam = enumParam280;
                            }
                            ii3._itemData = dataItem4.byId.get(enumParam);
                        }
                        tier23 = ii3._itemData.tier2;
                        enumParam = "Tactic";
                        flag2 = tier23 == "Tactic";
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = true;
                }
                if (flag2 && this.survFirstPerk != null) {
                    this.select(this.perks.indexOf(this.survFirstPerk, null));
                } else {
                    if (this.perks[this.curPerkId].ii != null) {
                        ii4 = this.perks[this.curPerkId].ii;
                        if (ii4._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = ii4.kind;
                            switch (kind6) {
                                case Weapon(enumParam281):
                                    enumParam = enumParam281;
                                case Active(enumParam282):
                                    enumParam = enumParam282;
                                case Talisman(enumParam283):
                                    enumParam = enumParam283;
                                case BagItem(enumParam284):
                                    enumParam = enumParam284;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam285):
                                    enumParam = enumParam285;
                                case PreciousLoot(enumParam286):
                                    enumParam = enumParam286;
                                case Meta(enumParam287):
                                    enumParam = enumParam287;
                                case Perk(enumParam288):
                                    enumParam = enumParam288;
                                case Skin(enumParam289):
                                    enumParam = enumParam289;
                                case Head(enumParam290):
                                    enumParam = enumParam290;
                                case Aspect(enumParam291):
                                    enumParam = enumParam291;
                                case BossRushStatueUnlock(enumParam292):
                                    enumParam = enumParam292;
                            }
                            ii4._itemData = dataItem5.byId.get(enumParam);
                        }
                        tier14 = ii4._itemData.tier1;
                        enumParam2 = "Survival";
                        if (tier14 != "Survival") {
                            if (ii4._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = ii4.kind;
                                switch (kind7) {
                                    case Weapon(enumParam293):
                                        enumParam2 = enumParam293;
                                    case Active(enumParam294):
                                        enumParam2 = enumParam294;
                                    case Talisman(enumParam295):
                                        enumParam2 = enumParam295;
                                    case BagItem(enumParam296):
                                        enumParam2 = enumParam296;
                                    case __D_Passive:
                                        enumParam2 = null;
                                    case Consumable(enumParam297):
                                        enumParam2 = enumParam297;
                                    case PreciousLoot(enumParam298):
                                        enumParam2 = enumParam298;
                                    case Meta(enumParam299):
                                        enumParam2 = enumParam299;
                                    case Perk(enumParam300):
                                        enumParam2 = enumParam300;
                                    case Skin(enumParam301):
                                        enumParam2 = enumParam301;
                                    case Head(enumParam302):
                                        enumParam2 = enumParam302;
                                    case Aspect(enumParam303):
                                        enumParam2 = enumParam303;
                                    case BossRushStatueUnlock(enumParam304):
                                        enumParam2 = enumParam304;
                                }
                                ii4._itemData = dataItem6.byId.get(enumParam2);
                            }
                            flag3 = ii4._itemData.tier2 == "Survival";
                        } else {
                            flag3 = true;
                        }
                    } else {
                        flag3 = true;
                    }
                    if (flag3 && this.neutFirstPerk != null) {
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
        var i: Rows.ItemRow2 = Data.item.byId.get(k);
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
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("PerkResetCosts"));
        var a: Array<Float> = (info == null ? null : info.value0);
        var value: Float = (pr.Game.ME.data.perkResetCount >= a.length ? a[a.length - 1] : a[pr.Game.ME.data.perkResetCount]);
        return Std.int(value);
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
        var fCount: h2d.Flow = this.fCount;
        var x: Float = this.fControlLabel.x + this.fControlLabel.get_outerWidth() - this.fCount.get_outerWidth();
        var y: Float = this.fControlLabel.y - this.fCount.get_outerHeight() - Std.int(this.get_pixelScale() * 10.0);
        fCount.x = x;
        fCount.y = y;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var coWindowWid: String = "co_windowWid";
        var v02: Null<Float> = (cast Data.gui.byId.get(coWindowWid) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + coWindowWid;
        }
        this.perkMask.width = Std.int(customStageWidth * (cast(v02, Float) * 0.01));
        var height: Int = Std.int(this.get_pixelScale() * 200.0);
        this.perkMask.height = height;
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.perkMask.height * 0.9);
        var boxScroller2: UIBox = this.boxScroller;
        var boxScroller3: UIBox = this.boxScroller;
        var x2: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 0.5;
        boxScroller2.x = x2;
        boxScroller2.y = this.perkMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var x3: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x3;
        sliderScroller3.y = this.boxScroller.y;
        var perkInter2: h2d.Interactive = this.perkInter;
        var perkMaskWidth: Int = this.perkMask.width;
        perkInter2.width = perkMaskWidth;
        var perkInter3: h2d.Interactive = this.perkInter;
        var perkMaskHeight: Int = this.perkMask.height;
        perkInter3.height = perkMaskHeight;
        var perkFlow: h2d.Flow = this.perkFlow;
        var boxScroller5: UIBox = this.boxScroller;
        var x4: Float = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.get_pixelScale()) * 2 + this.boxScroller.x + Std.int(this.get_pixelScale() * 10.0);
        perkFlow.x = x4;
        this.perkFlow.reflow();
        this.fbMain.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fbMain.getProperties(this.title).paddingBottom = paddingBottom;
        this.title.onResize();
        var line3: HSprite = this.line;
        var n: Int = this.perkMask.width - Std.int(this.get_pixelScale() * 12.0);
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
        line3.scaleX = n / line2.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale2: Float = this.get_pixelScale();
        line4.scaleY = pixelScale2;
        this.fbMain.reflow();
        var fbMain: FlowBox = this.fbMain;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbMainBox: UIBox = this.fbMain.box;
        var x5: Float = Std.int(customStageWidth2 - (fbMainBox.wid + Std.int(fbMainBox.padH * fbMainBox.get_pixelScale()) * 2)) >> 1;
        var y2: Float = Std.int(pr.Game.ME.hud.perkStock.localToGlobal(null).y - this.fbMain.get_outerHeight()) * 0.5;
        fbMain.x = x5;
        fbMain.y = y2;
        var gb2: HSprite = this.gb;
        var pixelScale3: Int = Std.int(this.get_pixelScale());
        gb2.x = pixelScale3;
        var gb3: HSprite = this.gb;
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
        gb4.scaleY = perkMaskWidth2 / gb5.rawTile.height;
        var gb6: HSprite = this.gb;
        var scaleX: Float = this.get_pixelScale() * 0.15;
        gb6.scaleX = scaleX;
        var gt2: HSprite = this.gt;
        var scaleX2: Float = this.get_pixelScale() * 0.15;
        gt2.scaleX = scaleX2;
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
        gt3.scaleY = perkMaskWidth3 / gt4.rawTile.height;
        var gt5: HSprite = this.gt;
        gt5.x = this.perkMask.width;
        var gt6: HSprite = this.gt;
        var pixelScale4: Int = Std.int(this.get_pixelScale());
        gt6.y = -pixelScale4;
        var selection: h2d.ScaleGrid = this.selection;
        var pixelScale5: Float = this.get_pixelScale();
        selection.scaleX = pixelScale5;
        selection.scaleY = pixelScale5;
        this.select(this.curPerkId, true);
    }

    public override function update(): Void {
        if (this.controller != null) {
            var isPressedDir: Bool;
            if (this.curPerkId < this.perks.length - 1) {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var isDownDir: Bool = controller6.isDownDir(12);
                isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                isPressedDir = controller7.isPressedDir(12);
            }
            if (isPressedDir) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    for (item in cd2.cdList) {
                        if (item.k == 75497472) {
                            cd2.cdList.remove(item);
                            item.frames = 0.0;
                            item.cb = null;
                            cd2.fastCheck.remove(item.k);
                            break;
                        }
                    }
                    var fb2: FlowBox;
                    fb2 = this.perks[this.curPerkId].fb;
                    fb2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curPerkId + 1);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var isPressedDir2: Bool;
            if (this.curPerkId > 0) {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var isDownDir2: Bool = controller8.isDownDir(10);
                isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller9: tool.Controller.ControllerAccess;
                controller9 = this.controller;
                isPressedDir2 = controller9.isPressedDir(10);
            }
            if (isPressedDir2) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    for (item2 in cd5.cdList) {
                        if (item2.k == 75497472) {
                            cd5.cdList.remove(item2);
                            item2.frames = 0.0;
                            item2.cb = null;
                            cd5.fastCheck.remove(item2.k);
                            break;
                        }
                    }
                    var fb3: FlowBox;
                    fb3 = this.perks[this.curPerkId].fb;
                    fb3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curPerkId - 1);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var isDownDir3: Bool = controller10.isDownDir(12);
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
                var cd8: Cooldown;
                cd8 = this.cd;
                for (item3 in cd8.cdList) {
                    if (item3.k == 218103808) {
                        cd8.cdList.remove(item3);
                        item3.frames = 0.0;
                        item3.cb = null;
                        cd8.fastCheck.remove(item3.k);
                        break;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller11.isPressed(22);
            if (isPressed) {
                this.goToPrevCategory();
            } else {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var isPressed2: Bool = controller3.isPressed(23);
                if (isPressed2) {
                    this.goToNextCategory();
                } else {
                    var controller4: tool.Controller.ControllerAccess;
                    controller4 = this.controller;
                    var isPressed3: Bool = controller4.isPressed(14);
                    if (isPressed3) {
                        this.onValidate();
                    } else {
                        var controller5: tool.Controller.ControllerAccess;
                        controller5 = this.controller;
                        var isPressed4: Bool = controller5.isPressed(16);
                        if (isPressed4) {
                            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);

                            this.tw.create_(function(): Dynamic { return this.fCount.alpha; }, function(alpha: Dynamic): Void { this.fCount.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);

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
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(75497472)) {
            var fb2: FlowBox = this.perks[this.curPerkId].fb;
            var x: Float = this.cpBaseX + Math.cos(this.ftime / 1.25) * 10.0;
            fb2.x = x;
        }
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
    }
}
