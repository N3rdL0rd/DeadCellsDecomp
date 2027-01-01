// This file has been completely decompiled.
package ui;

import tool.GameAction;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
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

typedef PerkEntry = {
    var canBeSelected: (Void -> Bool);
    var fb: FlowBox;
    var ii: tool.InventItem;
}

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
    public var perks: Array<PerkEntry>;
    public var curPerkId: Int;
    public var brutFirstPerk: PerkEntry;
    public var tactFirstPerk: PerkEntry;
    public var survFirstPerk: PerkEntry;
    public var neutFirstPerk: PerkEntry;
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
        this.fbMain.isVertical = true;
        this.fbMain.horizontalAlign = h2d.Flow.FlowAlign.Middle;
        this.title = Assets.makeMedievalText(Lang.t._("Title"), null, this.fbMain, null);
        var maxPerksHere: Int = this.getMaxPerksHere();
        maxPerksHere -= this.hero.inventory.countItemGroup(12);
        if (maxPerksHere == 0) {
            this.title.text = Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null);
        } else {
            this.title.text = this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) > 1
            ? Lang.t.get("CHOISISSEZ ::n:: MUTATIONS", { _n: this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) })
            : Lang.t.get("CHOISISSEZ 1 MUTATION", null);
        }
        this.title.textAlign = h2d.Text.Align.MultilineCenter;
        var hSprite: HSprite = Assets.ui.h_get("walterWhite", this.fbMain);
        this.line = hSprite;
        this.line.alpha = 0.2;
        var controls: Array<FullControllerAction> = [
        cast { acts: [22, 23], label: Lang.t._("Changer de catégorie"), cond: (null : (Void -> Bool)) },
        cast { acts: [14], label: Lang.t._("Valider"), cond: (null : (Void -> Bool)) },
        cast { acts: [16], label: Lang.t._("Retour"), cond: (null : (Void -> Bool)) }];
        super.createControlLabel(controls);
        this.fCount = new h2d.Flow(null);
        this.fCount.horizontalAlign = h2d.Flow.FlowAlign.Right;
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconGold"), this.fCount);
        this.count.setValue(pr.Game.ME.data.money, false);
        var count: Count = this.count;
        var color: Int = cast(Text.COLORS.get("GO"), Int);
        count.text.textColor = color;
        this.perkMask = new h2d.Mask(0, 0, this.fbMain);
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.perkMask.addChild(this.boxScroller);
        var hSprite3: HSprite = Assets.ui.h_get("sliderButtonOff", 0.5, 0.5, this.perkMask);
        this.sliderScroller = hSprite3;
        this.perkInter = new h2d.Interactive(0.0, 0.0, this.perkMask, null);
        this.perkInter.onWheel = function(e: hxd.Event) {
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
            var flag: Bool;
            if (view.controller != null) {
                var arg0Controller: tool.Controller.ControllerAccess = view.controller;
                flag = arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer;
            } else {
                flag = true;
            }
            if (flag) {
                return;
            }
            if (e.wheelDelta > 0.0 && view.perkFlow.y > -view.perkFlow.outerHeight + view.perkMask.height || e.wheelDelta < 1.0 && view.perkFlow.y < 0.0) {
                var slider = view.sliderScroller;
                var top = view.boxScroller.y;
                var box = view.boxScroller;
                var extent: Float = box.hei + Std.int(box.padV * box.pixelScale) * 2;
                var position = top + extent * -(view.perkFlow.y / (view.perkFlow.outerHeight - view.perkMask.height));
                slider.y = position;
                if (e.wheelDelta > 0.0) {
                    var f = view.perkFlow;
                    var step = view.pixelScale * 20.0;
                    var nextY = f.y - Std.int(step);
                    f.y = nextY;
                } else if (e.wheelDelta < 1.0) {
                    var f = view.perkFlow;
                    var step = view.pixelScale * 20.0;
                    var nextY = f.y + Std.int(step);
                    f.y = nextY;
                }
                if (view.perkFlow.y > 0.0) {
                    var f = view.perkFlow;
                    f.y = 0.0;
                }
                if (view.perkFlow.y < -view.perkFlow.outerHeight + view.perkMask.height) {
                    var f = view.perkFlow;
                    var clampY: Float = -view.perkFlow.outerHeight + view.perkMask.height;
                    f.y = clampY;
                }
                var manager = view.tw;
                var from = view.boxScroller.y;
                var bounds = view.boxScroller;
                var base = bounds.hei;
                var padding = bounds.padV * bounds.pixelScale;
                manager.createMs(view.sliderScroller.y, from + (base + Std.int(padding) * 2) * -(view.perkFlow.y / (view.perkFlow.outerHeight - view.perkMask.height)), 200.0);
            }
        };
        this.perkFlow = new h2d.Flow(this.perkMask);
        this.perkFlow.isVertical = true;
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.perkFlow);
        this.perkFlow.getProperties(this.selection).isAbsolute = true;
        var items: Array<Data.Item> = ([] : Array<Data.Item>);
        for (item in Data.item.all.castArray()) {
            if (item.group == Data.Item_group.Perk && view.isVisible(item.id.toString()) && item.droppable) {
                items.push(item);
            }
        }
        var perkItems: Array<Data.Item> = items;
        perkItems.sort(function(a: Data.Item, b: Data.Item): Int {
            if (a.tier1Id == Data.TierKind.Brutality && b.tier1Id != Data.TierKind.Brutality) {
                return -1;
            }
            if (b.tier1Id == Data.TierKind.Brutality && a.tier1Id != Data.TierKind.Brutality) {
                return 1;
            }
            if (a.tier1Id == Data.TierKind.Tactic && b.tier1Id != Data.TierKind.Tactic) {
                return -1;
            }
            if (b.tier1Id == Data.TierKind.Tactic && a.tier1Id != Data.TierKind.Tactic) {
                return 1;
            }
            if (a.tier1Id == Data.TierKind.Survival && b.tier1Id != Data.TierKind.Survival) {
                return -1;
            }
            if (b.tier1Id == Data.TierKind.Survival && a.tier1Id != Data.TierKind.Survival) {
                return 1;
            }
            return Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null));
        });
        this.perks = ([] : Array<PerkEntry>);
        var texts: Array<Text> = ([] : Array<Text>);
        var lines: Array<HSprite> = ([] : Array<HSprite>);
        this.addPerk(null);
        var lastGroup: String = null;
        var l: HSprite;
        for (p in perkItems) {
            if (lastGroup != p.tier1Id.toString()) {
                if (p.tier1Id == Data.TierKind.Brutality) {
                    texts.push(Assets.makeText(Lang.t._("{Mutations ::name::@BR}",{ name: Lang.getTierName(p.tier1Id.toString()) }), null, true, this.perkFlow));
                } else {
                    if (p.tier1Id == Data.TierKind.Tactic) {
                        texts.push(Assets.makeText(Lang.t._("{Mutations ::name::@TA}",{ name: Lang.getTierName(p.tier1Id.toString()) }), null, true, this.perkFlow));
                    } else {
                        if (p.tier1Id == Data.TierKind.Survival) {
                            texts.push(Assets.makeText(Lang.t._("{Mutations ::name::@SU}",{ name: Lang.getTierName(p.tier1Id.toString()) }), null, true, this.perkFlow));
                        } else {
                            texts.push(Assets.makeText(Lang.t._("Mutations Générales"), null, true, this.perkFlow));
                        }
                    }
                }
                l = Assets.ui.h_get("walterWhite", this.perkFlow);
                var v02: Null<Float>;
                var guiKey = "co_alphaLine";
                v02 = Data.gui.byId.get(guiKey).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + guiKey;
                }
                l.alpha = cast(v02, Float);
                lines.push(l);
                lastGroup = p.tier1Id.toString();
            }
            var perk = this.addPerk(tool.InventItem.fromItem(p.id.toString(), null));
            if (this.brutFirstPerk == null && p.tier1Id == Data.TierKind.Brutality) {
                this.brutFirstPerk = perk;
            } else {
                if (this.tactFirstPerk == null && p.tier1Id == Data.TierKind.Tactic) {
                    this.tactFirstPerk = perk;
                } else {
                    if (this.survFirstPerk == null && p.tier1Id == Data.TierKind.Survival) {
                        this.survFirstPerk = perk;
                    } else {
                        if (this.neutFirstPerk == null && p.tier1Id == null) {
                            this.neutFirstPerk = perk;
                        }
                    }
                }
            }
        }
        this.perkFlow.onBeforeReflow = () -> {
            view.perkFlow.verticalSpacing = Std.int(view.pixelScale * 2.0);
            var i: Int = 0;
            while (i < texts.length) {
                var t: Text = texts[i];
                i++;
                t.onResize();
                var view2: PerkSelect = view;
                var pixelScale2: Float = view2.pixelScale;
                var paddingLeft: Int = Std.int(pixelScale2 * 5.0);
                var view3: PerkSelect = view;
                view3.perkFlow.getProperties(t).paddingLeft = paddingLeft;
            }
            var i2: Int = 0;
            while (i2 < lines.length) {
                var l: HSprite = lines[i2];
                i2++;
                var view4: PerkSelect = view;
                var perkMaskWidth: Int = view4.perkMask.width;
                var view5: PerkSelect = view;
                var pixelScale4: Float = view5.pixelScale;
                var scaleX: Float = perkMaskWidth - Std.int(pixelScale4 * 6.0);
                l.scaleX = scaleX;
                var pivot2: PerkSelect = view;
                var pixelScale6: Float = pivot2.pixelScale;
                l.scaleY = pixelScale6;
                var view6: PerkSelect = view;
                var pixelScale8: Float = view6.pixelScale;
                var paddingLeft2: Int = Std.int(pixelScale8 * 3.0);
                var view7: PerkSelect = view;
                var properties: h2d.Flow.FlowProperties = view7.perkFlow.getProperties(l);
                properties.paddingLeft = paddingLeft2;
                var view8: PerkSelect = view;
                var pixelScale10: Float = view8.pixelScale;
                var paddingTop: Int = Std.int(pixelScale10 * 3.0);
                view.perkFlow.getProperties(l).paddingBottom = view.perkFlow.getProperties(l).paddingTop = paddingTop;
            }
            for (p in view.perks) {
                p.fb.reflow();
            }
            return;
        };
        var hSprite2: HSprite = Assets.ui.h_get("gradientTop", 0, 0, 0);
        this.gt = hSprite2;
        var gt2: HSprite = this.gt;
        gt2.rotation = Math.PI / 2.0;
        this.gt.colorize(1383997);
        var hSprite4: HSprite = Assets.ui.h_get("gradientTop", 0, 0, 0);
        this.gb = hSprite4;
        var gb2: HSprite = this.gb;
        gb2.rotation = -Math.PI / 2.0;
        this.gb.colorize(1383997);
        this.curPerkId = 0;
        Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_select, null);
        this.onResize();
        var fbMain3: FlowBox = this.fbMain;
        var customStageHeight: Int = h();
        fbMain3.y -= customStageHeight;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;
        this.tw.createMs(view.fbMain.y, this.fbMain.y + h(), TType.TBurnIn, 150.0).onEnd = function() {
            var fn4: (Void -> Float);
            var fn5: ((Float) -> Void);
            view.tw.createMs(view.fCount.alpha, 1.0, 100.0);
            view.tw.createMs(view.fControlLabel.alpha, 1.0, 100.0);
        };
    }

    public function addPerk(ii: tool.InventItem): PerkEntry {
        var kindId: String;
        var langT: GetText;
        var iiKind2: tool.InventItemKind;
        var onlyName: String;
        var suffix: String;
        var str: String;
        var onlyName2: String;
        var suffix2: String;
        var onlyName3: String;
        var suffix3: String;
        var onlyName4: String;
        var suffix4: String;
        var onlyName5: String;
        var suffix5: String;
        var onlyName6: String;
        var suffix6: String;
        var onlyName7: String;
        var suffix7: String;
        var onlyName8: String;
        var suffix8: String;
        var onlyName9: String;
        var suffix9: String;
        var onlyName10: String;
        var suffix10: String;
        var onlyName11: String;
        var suffix11: String;
        var onlyName12: String;
        var suffix12: String;
        var langT2: GetText;
        var iiKind3: tool.InventItemKind;
        var onlyName13: String;
        var suffix13: String;
        var text2: String;
        var onlyName14: String;
        var suffix14: String;
        var onlyName15: String;
        var suffix15: String;
        var onlyName16: String;
        var suffix16: String;
        var onlyName17: String;
        var suffix17: String;
        var onlyName18: String;
        var suffix18: String;
        var onlyName19: String;
        var suffix19: String;
        var onlyName20: String;
        var suffix20: String;
        var onlyName21: String;
        var suffix21: String;
        var onlyName22: String;
        var suffix22: String;
        var onlyName23: String;
        var suffix23: String;
        var onlyName24: String;
        var suffix24: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind4: tool.InventItemKind;
        var flag: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind5: tool.InventItemKind;
        var tier: String;
        var langT3: GetText;
        var iiKind6: tool.InventItemKind;
        var onlyName25: String;
        var suffix25: String;
        var str3: String;
        var onlyName26: String;
        var suffix26: String;
        var onlyName27: String;
        var suffix27: String;
        var onlyName28: String;
        var suffix28: String;
        var onlyName29: String;
        var suffix29: String;
        var onlyName30: String;
        var suffix30: String;
        var onlyName31: String;
        var suffix31: String;
        var onlyName32: String;
        var suffix32: String;
        var onlyName33: String;
        var suffix33: String;
        var onlyName34: String;
        var suffix34: String;
        var onlyName35: String;
        var suffix35: String;
        var onlyName36: String;
        var suffix36: String;
        var langT4: GetText;
        var iiKind7: tool.InventItemKind;
        var onlyName37: String;
        var suffix37: String;
        var onlyName38: String;
        var suffix38: String;
        var onlyName39: String;
        var suffix39: String;
        var onlyName40: String;
        var suffix40: String;
        var onlyName41: String;
        var suffix41: String;
        var onlyName42: String;
        var suffix42: String;
        var onlyName43: String;
        var suffix43: String;
        var onlyName44: String;
        var suffix44: String;
        var onlyName45: String;
        var suffix45: String;
        var onlyName46: String;
        var suffix46: String;
        var onlyName47: String;
        var suffix47: String;
        var onlyName48: String;
        var suffix48: String;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind8: tool.InventItemKind;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iiKind9: tool.InventItemKind;
        var langT5: GetText;
        var iiKind10: tool.InventItemKind;
        var onlyName49: String;
        var suffix49: String;
        var onlyName50: String;
        var suffix50: String;
        var onlyName51: String;
        var suffix51: String;
        var onlyName52: String;
        var suffix52: String;
        var onlyName53: String;
        var suffix53: String;
        var onlyName54: String;
        var suffix54: String;
        var onlyName55: String;
        var suffix55: String;
        var onlyName56: String;
        var suffix56: String;
        var onlyName57: String;
        var suffix57: String;
        var onlyName58: String;
        var suffix58: String;
        var onlyName59: String;
        var suffix59: String;
        var onlyName60: String;
        var suffix60: String;
        var langT6: GetText;
        var iiKind11: tool.InventItemKind;
        var onlyName61: String;
        var suffix61: String;
        var onlyName62: String;
        var suffix62: String;
        var onlyName63: String;
        var suffix63: String;
        var onlyName64: String;
        var suffix64: String;
        var onlyName65: String;
        var suffix65: String;
        var onlyName66: String;
        var suffix66: String;
        var onlyName67: String;
        var suffix67: String;
        var onlyName68: String;
        var suffix68: String;
        var onlyName69: String;
        var suffix69: String;
        var onlyName70: String;
        var suffix70: String;
        var onlyName71: String;
        var suffix71: String;
        var onlyName72: String;
        var suffix72: String;
        var langT7: GetText;
        var iiKind12: tool.InventItemKind;
        var onlyName73: String;
        var suffix73: String;
        var onlyName74: String;
        var suffix74: String;
        var onlyName75: String;
        var suffix75: String;
        var onlyName76: String;
        var suffix76: String;
        var onlyName77: String;
        var suffix77: String;
        var onlyName78: String;
        var suffix78: String;
        var onlyName79: String;
        var suffix79: String;
        var onlyName80: String;
        var suffix80: String;
        var onlyName81: String;
        var suffix81: String;
        var onlyName82: String;
        var suffix82: String;
        var onlyName83: String;
        var suffix83: String;
        var onlyName84: String;
        var suffix84: String;
        var iiKind13: tool.InventItemKind;
        var onlyName85: String;
        var suffix85: String;
        var onlyName86: String;
        var suffix86: String;
        var onlyName87: String;
        var suffix87: String;
        var onlyName88: String;
        var suffix88: String;
        var onlyName89: String;
        var suffix89: String;
        var onlyName90: String;
        var suffix90: String;
        var onlyName91: String;
        var suffix91: String;
        var onlyName92: String;
        var suffix92: String;
        var onlyName93: String;
        var suffix93: String;
        var onlyName94: String;
        var suffix94: String;
        var onlyName95: String;
        var suffix95: String;
        var onlyName96: String;
        var suffix96: String;
        var langT8: GetText;
        var iiKind14: tool.InventItemKind;
        var onlyName97: String;
        var suffix97: String;
        var onlyName98: String;
        var suffix98: String;
        var onlyName99: String;
        var suffix99: String;
        var onlyName100: String;
        var suffix100: String;
        var onlyName101: String;
        var suffix101: String;
        var onlyName102: String;
        var suffix102: String;
        var onlyName103: String;
        var suffix103: String;
        var onlyName104: String;
        var suffix104: String;
        var onlyName105: String;
        var suffix105: String;
        var onlyName106: String;
        var suffix106: String;
        var onlyName107: String;
        var suffix107: String;
        var onlyName108: String;
        var suffix108: String;
        var langT9: GetText;
        var iiKind15: tool.InventItemKind;
        var onlyName109: String;
        var suffix109: String;
        var onlyName110: String;
        var suffix110: String;
        var onlyName111: String;
        var suffix111: String;
        var onlyName112: String;
        var suffix112: String;
        var onlyName113: String;
        var suffix113: String;
        var onlyName114: String;
        var suffix114: String;
        var onlyName115: String;
        var suffix115: String;
        var onlyName116: String;
        var suffix116: String;
        var onlyName117: String;
        var suffix117: String;
        var onlyName118: String;
        var suffix118: String;
        var onlyName119: String;
        var suffix119: String;
        var onlyName120: String;
        var suffix120: String;
        var langT10: GetText;
        var iiKind16: tool.InventItemKind;
        var onlyName121: String;
        var suffix121: String;
        var onlyName122: String;
        var suffix122: String;
        var onlyName123: String;
        var suffix123: String;
        var onlyName124: String;
        var suffix124: String;
        var onlyName125: String;
        var suffix125: String;
        var onlyName126: String;
        var suffix126: String;
        var onlyName127: String;
        var suffix127: String;
        var onlyName128: String;
        var suffix128: String;
        var onlyName129: String;
        var suffix129: String;
        var onlyName130: String;
        var suffix130: String;
        var onlyName131: String;
        var suffix131: String;
        var onlyName132: String;
        var suffix132: String;
        var iiKind17: tool.InventItemKind;
        var onlyName133: String;
        var suffix133: String;
        var onlyName134: String;
        var suffix134: String;
        var onlyName135: String;
        var suffix135: String;
        var onlyName136: String;
        var suffix136: String;
        var onlyName137: String;
        var suffix137: String;
        var onlyName138: String;
        var suffix138: String;
        var onlyName139: String;
        var suffix139: String;
        var onlyName140: String;
        var suffix140: String;
        var onlyName141: String;
        var suffix141: String;
        var onlyName142: String;
        var suffix142: String;
        var onlyName143: String;
        var suffix143: String;
        var onlyName144: String;
        var suffix144: String;
        var fbPerk: FlowBox = FlowBox.createBoxMain(this.perkFlow, (ii != null ? 5 : 10), 5, 0);
        fbPerk.verticalAlign = h2d.Flow.FlowAlign.Middle;
        fbPerk.box.alpha = 0.2;
        fbPerk.enableInteractive = true;
        fbPerk.interactive.cursor = hxd.Cursor.Button;
        fbPerk.interactive.propagateEvents = true;
        var perk: PerkEntry = { fb: fbPerk, ii: ii, canBeSelected: null };
        this.perks.push(perk);
        fbPerk.interactive.onMove = (e) -> {
        var indexOf: Int = this.perks.indexOf(perk, null);
        this.select(indexOf, false, false);
        return;
    };
        fbPerk.interactive.onClick = (e) -> {
        var indexOf: Int = this.perks.indexOf(perk, null);
        this.select(indexOf, false, false);
        this.onValidate();
        return;
    };
        if (ii != null) {
            var iiKind: tool.InventItemKind = ii.kind;
            switch (iiKind) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            var icon: Icon = Icon.createItemIcon(kindId, fbPerk);
            var tName: Text = new Text(fbPerk, true, null);
            var untranslated: String;
            var tier2:String = null;
            var batchNames = false;
            var flag2: Bool;
            if (ii.hasAffix("Legendary")) {
                var langT = Lang.t;
                var iiKind2 = ii.kind;
                var str:String;
                switch (iiKind2) {
                    case Weapon(value):
                        var onlyName = ii.getOnlyName(batchNames);
                        var suffix: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix = suffix145;
                        }
                        str = (onlyName : LocaleString).add(suffix);
                    case Active(value):
                        var onlyName2 = ii.getOnlyName(batchNames);
                        var suffix2: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix2 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix2 = suffix145;
                        }
                        str = (onlyName2 : LocaleString).add(suffix2);
                    case Talisman(value):
                        var onlyName3 = ii.getOnlyName(batchNames);
                        var suffix3: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix3 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix3 = suffix145;
                        }
                        str = (onlyName3 : LocaleString).add(suffix3);
                    case BagItem(value):
                        var onlyName4 = ii.getOnlyName(batchNames);
                        var suffix4: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix4 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix4 = suffix145;
                        }
                        str = (onlyName4 : LocaleString).add(suffix4);
                    case __D_Passive:
                        str = "";
                    case Consumable(value):
                        var onlyName5 = ii.getOnlyName(batchNames);
                        var suffix5: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix5 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix5 = suffix145;
                        }
                        str = (onlyName5 : LocaleString).add(suffix5);
                    case PreciousLoot(value):
                        var onlyName6 = ii.getOnlyName(batchNames);
                        var suffix6: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix6 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix6 = suffix145;
                        }
                        str = (onlyName6 : LocaleString).add(suffix6);
                    case Meta(value):
                        var onlyName7 = ii.getOnlyName(batchNames);
                        var suffix7: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix7 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix7 = suffix145;
                        }
                        str = (onlyName7 : LocaleString).add(suffix7);
                    case Perk(value):
                        var onlyName8 = ii.getOnlyName(batchNames);
                        var suffix8: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix8 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix8 = suffix145;
                        }
                        str = (onlyName8 : LocaleString).add(suffix8);
                    case Skin(value):
                        var onlyName9 = ii.getOnlyName(batchNames);
                        var suffix9: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix9 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix9 = suffix145;
                        }
                        str = (onlyName9 : LocaleString).add(suffix9);
                    case Head(value):
                        var onlyName10 = ii.getOnlyName(batchNames);
                        var suffix10: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix10 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix10 = suffix145;
                        }
                        str = (onlyName10 : LocaleString).add(suffix10);
                    case Aspect(value):
                        var onlyName11 = ii.getOnlyName(batchNames);
                        var suffix11: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix11 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix11 = suffix145;
                        }
                        str = (onlyName11 : LocaleString).add(suffix11);
                    case BossRushStatueUnlock(value):
                        var onlyName12 = ii.getOnlyName(batchNames);
                        var suffix12: String;
                        if (ii.hasLevels()) {
                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                            suffix12 = suffix145;
                        } else {
                            var suffix145 = "";
                            suffix12 = suffix145;
                        }
                        str = (onlyName12 : LocaleString).add(suffix12);
                }
                untranslated = langT.untranslated("{" + str + "@LE}");
            } else {
                if (ii.hasAffix("Colorless")) {
                    var langT2 = Lang.t;
                    var iiKind3 = ii.kind;
                    var text2:String;
                    switch (iiKind3) {
                        case Weapon(value):
                            var onlyName13 = ii.getOnlyName(batchNames);
                            var suffix13: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix13 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix13 = suffix145;
                            }
                            text2 = (onlyName13 : LocaleString).add(suffix13);
                        case Active(value):
                            var onlyName14 = ii.getOnlyName(batchNames);
                            var suffix14: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix14 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix14 = suffix145;
                            }
                            text2 = (onlyName14 : LocaleString).add(suffix14);
                        case Talisman(value):
                            var onlyName15 = ii.getOnlyName(batchNames);
                            var suffix15: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix15 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix15 = suffix145;
                            }
                            text2 = (onlyName15 : LocaleString).add(suffix15);
                        case BagItem(value):
                            var onlyName16 = ii.getOnlyName(batchNames);
                            var suffix16: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix16 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix16 = suffix145;
                            }
                            text2 = (onlyName16 : LocaleString).add(suffix16);
                        case __D_Passive:
                            text2 = "";
                        case Consumable(value):
                            var onlyName17 = ii.getOnlyName(batchNames);
                            var suffix17: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix17 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix17 = suffix145;
                            }
                            text2 = (onlyName17 : LocaleString).add(suffix17);
                        case PreciousLoot(value):
                            var onlyName18 = ii.getOnlyName(batchNames);
                            var suffix18: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix18 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix18 = suffix145;
                            }
                            text2 = (onlyName18 : LocaleString).add(suffix18);
                        case Meta(value):
                            var onlyName19 = ii.getOnlyName(batchNames);
                            var suffix19: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix19 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix19 = suffix145;
                            }
                            text2 = (onlyName19 : LocaleString).add(suffix19);
                        case Perk(value):
                            var onlyName20 = ii.getOnlyName(batchNames);
                            var suffix20: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix20 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix20 = suffix145;
                            }
                            text2 = (onlyName20 : LocaleString).add(suffix20);
                        case Skin(value):
                            var onlyName21 = ii.getOnlyName(batchNames);
                            var suffix21: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix21 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix21 = suffix145;
                            }
                            text2 = (onlyName21 : LocaleString).add(suffix21);
                        case Head(value):
                            var onlyName22 = ii.getOnlyName(batchNames);
                            var suffix22: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix22 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix22 = suffix145;
                            }
                            text2 = (onlyName22 : LocaleString).add(suffix22);
                        case Aspect(value):
                            var onlyName23 = ii.getOnlyName(batchNames);
                            var suffix23: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix23 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix23 = suffix145;
                            }
                            text2 = (onlyName23 : LocaleString).add(suffix23);
                        case BossRushStatueUnlock(value):
                            var onlyName24 = ii.getOnlyName(batchNames);
                            var suffix24: String;
                            if (ii.hasLevels()) {
                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                suffix24 = suffix145;
                            } else {
                                var suffix145 = "";
                                suffix24 = suffix145;
                            }
                            text2 = (onlyName24 : LocaleString).add(suffix24);
                    }
                    untranslated = langT2.untranslated("{" + text2 + "@CL}");
                } else {
                    var hasTier:Bool;
                    if (tier2 == null) {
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
                        hasTier = ii._itemData.tier1Id != null;
                    } else {
                        hasTier = false;
                    }
                    if (hasTier) {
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
                        var tier = ii._itemData.tier1Id.toString();
                        var inner = false;
                        if (ii.hasAffix("Legendary")) {
                            var langT3 = Lang.t;
                            var iiKind6 = ii.kind;
                            var str3:String;
                            switch (iiKind6) {
                                case Weapon(value):
                                    var onlyName25 = ii.getOnlyName(inner);
                                    var suffix25: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix25 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix25 = suffix145;
                                    }
                                    str3 = (onlyName25 : LocaleString).add(suffix25);
                                case Active(value):
                                    var onlyName26 = ii.getOnlyName(inner);
                                    var suffix26: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix26 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix26 = suffix145;
                                    }
                                    str3 = (onlyName26 : LocaleString).add(suffix26);
                                case Talisman(value):
                                    var onlyName27 = ii.getOnlyName(inner);
                                    var suffix27: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix27 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix27 = suffix145;
                                    }
                                    str3 = (onlyName27 : LocaleString).add(suffix27);
                                case BagItem(value):
                                    var onlyName28 = ii.getOnlyName(inner);
                                    var suffix28: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix28 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix28 = suffix145;
                                    }
                                    str3 = (onlyName28 : LocaleString).add(suffix28);
                                case __D_Passive:
                                    str3 = "";
                                case Consumable(value):
                                    var onlyName29 = ii.getOnlyName(inner);
                                    var suffix29: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix29 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix29 = suffix145;
                                    }
                                    str3 = (onlyName29 : LocaleString).add(suffix29);
                                case PreciousLoot(value):
                                    var onlyName30 = ii.getOnlyName(inner);
                                    var suffix30: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix30 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix30 = suffix145;
                                    }
                                    str3 = (onlyName30 : LocaleString).add(suffix30);
                                case Meta(value):
                                    var onlyName31 = ii.getOnlyName(inner);
                                    var suffix31: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix31 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix31 = suffix145;
                                    }
                                    str3 = (onlyName31 : LocaleString).add(suffix31);
                                case Perk(value):
                                    var onlyName32 = ii.getOnlyName(inner);
                                    var suffix32: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix32 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix32 = suffix145;
                                    }
                                    str3 = (onlyName32 : LocaleString).add(suffix32);
                                case Skin(value):
                                    var onlyName33 = ii.getOnlyName(inner);
                                    var suffix33: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix33 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix33 = suffix145;
                                    }
                                    str3 = (onlyName33 : LocaleString).add(suffix33);
                                case Head(value):
                                    var onlyName34 = ii.getOnlyName(inner);
                                    var suffix34: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix34 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix34 = suffix145;
                                    }
                                    str3 = (onlyName34 : LocaleString).add(suffix34);
                                case Aspect(value):
                                    var onlyName35 = ii.getOnlyName(inner);
                                    var suffix35: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix35 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix35 = suffix145;
                                    }
                                    str3 = (onlyName35 : LocaleString).add(suffix35);
                                case BossRushStatueUnlock(value):
                                    var onlyName36 = ii.getOnlyName(inner);
                                    var suffix36: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix36 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix36 = suffix145;
                                    }
                                    str3 = (onlyName36 : LocaleString).add(suffix36);
                            }
                            untranslated = langT3.untranslated("{" + str3 + "@LE}");
                        } else {
                            if (ii.hasAffix("Colorless")) {
                                var langT4 = Lang.t;
                                var iiKind7 = ii.kind;
                                var str3:String;
                                switch (iiKind7) {
                                    case Weapon(value):
                                        var onlyName37 = ii.getOnlyName(inner);
                                        var suffix37: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix37 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix37 = suffix145;
                                        }
                                        str3 = (onlyName37 : LocaleString).add(suffix37);
                                    case Active(value):
                                        var onlyName38 = ii.getOnlyName(inner);
                                        var suffix38: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix38 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix38 = suffix145;
                                        }
                                        str3 = (onlyName38 : LocaleString).add(suffix38);
                                    case Talisman(value):
                                        var onlyName39 = ii.getOnlyName(inner);
                                        var suffix39: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix39 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix39 = suffix145;
                                        }
                                        str3 = (onlyName39 : LocaleString).add(suffix39);
                                    case BagItem(value):
                                        var onlyName40 = ii.getOnlyName(inner);
                                        var suffix40: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix40 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix40 = suffix145;
                                        }
                                        str3 = (onlyName40 : LocaleString).add(suffix40);
                                    case __D_Passive:
                                        str3 = "";
                                    case Consumable(value):
                                        var onlyName41 = ii.getOnlyName(inner);
                                        var suffix41: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix41 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix41 = suffix145;
                                        }
                                        str3 = (onlyName41 : LocaleString).add(suffix41);
                                    case PreciousLoot(value):
                                        var onlyName42 = ii.getOnlyName(inner);
                                        var suffix42: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix42 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix42 = suffix145;
                                        }
                                        str3 = (onlyName42 : LocaleString).add(suffix42);
                                    case Meta(value):
                                        var onlyName43 = ii.getOnlyName(inner);
                                        var suffix43: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix43 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix43 = suffix145;
                                        }
                                        str3 = (onlyName43 : LocaleString).add(suffix43);
                                    case Perk(value):
                                        var onlyName44 = ii.getOnlyName(inner);
                                        var suffix44: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix44 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix44 = suffix145;
                                        }
                                        str3 = (onlyName44 : LocaleString).add(suffix44);
                                    case Skin(value):
                                        var onlyName45 = ii.getOnlyName(inner);
                                        var suffix45: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix45 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix45 = suffix145;
                                        }
                                        str3 = (onlyName45 : LocaleString).add(suffix45);
                                    case Head(value):
                                        var onlyName46 = ii.getOnlyName(inner);
                                        var suffix46: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix46 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix46 = suffix145;
                                        }
                                        str3 = (onlyName46 : LocaleString).add(suffix46);
                                    case Aspect(value):
                                        var onlyName47 = ii.getOnlyName(inner);
                                        var suffix47: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix47 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix47 = suffix145;
                                        }
                                        str3 = (onlyName47 : LocaleString).add(suffix47);
                                    case BossRushStatueUnlock(value):
                                        var onlyName48 = ii.getOnlyName(inner);
                                        var suffix48: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix48 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix48 = suffix145;
                                        }
                                        str3 = (onlyName48 : LocaleString).add(suffix48);
                                }
                                untranslated = langT4.untranslated("{" + str3 + "@CL}");
                            } else {
                                var flag2:Bool;
                                if (tier == null) {
                                    if (ii._itemData == null) {
                                        var dataItem3 = Data.item;
                                        var iiKind8 = ii.kind;
                                        var text2:String;
                                        switch (iiKind8) {
                                            case Weapon(var735):
                                                text2 = var735;
                                            case Active(var736):
                                                text2 = var736;
                                            case Talisman(var737):
                                                text2 = var737;
                                            case BagItem(var738):
                                                text2 = var738;
                                            case __D_Passive:
                                                text2 = null;
                                            case Consumable(var740):
                                                text2 = var740;
                                            case PreciousLoot(var741):
                                                text2 = var741;
                                            case Meta(var742):
                                                text2 = var742;
                                            case Perk(var743):
                                                text2 = var743;
                                            case Skin(var744):
                                                text2 = var744;
                                            case Head(var745):
                                                text2 = var745;
                                            case Aspect(var746):
                                                text2 = var746;
                                            case BossRushStatueUnlock(var747):
                                                text2 = var747;
                                        }
                                        ii._itemData = dataItem3.byId.get(text2);
                                    }
                                    flag2 = ii._itemData.tier1Id != null;
                                } else {
                                    flag2 = false;
                                }
                                if (flag2) {
                                    if (ii._itemData == null) {
                                        var dataItem4 = Data.item;
                                        var iiKind9 = ii.kind;
                                        var kindId:String;
                                        switch (iiKind9) {
                                            case Weapon(id):
                                                kindId = id;
                                            case Active(id):
                                                kindId = id;
                                            case Talisman(id):
                                                kindId = id;
                                            case BagItem(id):
                                                kindId = id;
                                            case __D_Passive:
                                                kindId = null;
                                            case Consumable(id):
                                                kindId = id;
                                            case PreciousLoot(id):
                                                kindId = id;
                                            case Meta(id):
                                                kindId = id;
                                            case Perk(id):
                                                kindId = id;
                                            case Skin(id):
                                                kindId = id;
                                            case Head(id):
                                                kindId = id;
                                            case Aspect(id):
                                                kindId = id;
                                            case BossRushStatueUnlock(id):
                                                kindId = id;
                                        }
                                        ii._itemData = dataItem4.byId.get(kindId);
                                    }
                                    untranslated = ii.getHtmlName(ii._itemData.tier1Id.toString());
                                } else {
                                    if (tier == "Brutality") {
                                        var langT5 = Lang.t;
                                        var iiKind10 = ii.kind;
                                        var str3:String;
                                        switch (iiKind10) {
                                            case Weapon(value):
                                                var onlyName49 = ii.getOnlyName(inner);
                                                var suffix49: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix49 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix49 = suffix145;
                                                }
                                                str3 = (onlyName49 : LocaleString).add(suffix49);
                                            case Active(value):
                                                var onlyName50 = ii.getOnlyName(inner);
                                                var suffix50: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix50 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix50 = suffix145;
                                                }
                                                str3 = (onlyName50 : LocaleString).add(suffix50);
                                            case Talisman(value):
                                                var onlyName51 = ii.getOnlyName(inner);
                                                var suffix51: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix51 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix51 = suffix145;
                                                }
                                                str3 = (onlyName51 : LocaleString).add(suffix51);
                                            case BagItem(value):
                                                var onlyName52 = ii.getOnlyName(inner);
                                                var suffix52: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix52 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix52 = suffix145;
                                                }
                                                str3 = (onlyName52 : LocaleString).add(suffix52);
                                            case __D_Passive:
                                                str3 = "";
                                            case Consumable(value):
                                                var onlyName53 = ii.getOnlyName(inner);
                                                var suffix53: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix53 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix53 = suffix145;
                                                }
                                                str3 = (onlyName53 : LocaleString).add(suffix53);
                                            case PreciousLoot(value):
                                                var onlyName54 = ii.getOnlyName(inner);
                                                var suffix54: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix54 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix54 = suffix145;
                                                }
                                                str3 = (onlyName54 : LocaleString).add(suffix54);
                                            case Meta(value):
                                                var onlyName55 = ii.getOnlyName(inner);
                                                var suffix55: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix55 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix55 = suffix145;
                                                }
                                                str3 = (onlyName55 : LocaleString).add(suffix55);
                                            case Perk(value):
                                                var onlyName56 = ii.getOnlyName(inner);
                                                var suffix56: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix56 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix56 = suffix145;
                                                }
                                                str3 = (onlyName56 : LocaleString).add(suffix56);
                                            case Skin(value):
                                                var onlyName57 = ii.getOnlyName(inner);
                                                var suffix57: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix57 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix57 = suffix145;
                                                }
                                                str3 = (onlyName57 : LocaleString).add(suffix57);
                                            case Head(value):
                                                var onlyName58 = ii.getOnlyName(inner);
                                                var suffix58: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix58 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix58 = suffix145;
                                                }
                                                str3 = (onlyName58 : LocaleString).add(suffix58);
                                            case Aspect(value):
                                                var onlyName59 = ii.getOnlyName(inner);
                                                var suffix59: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix59 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix59 = suffix145;
                                                }
                                                str3 = (onlyName59 : LocaleString).add(suffix59);
                                            case BossRushStatueUnlock(value):
                                                var onlyName60 = ii.getOnlyName(inner);
                                                var suffix60: String;
                                                if (ii.hasLevels()) {
                                                    var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                    suffix60 = suffix145;
                                                } else {
                                                    var suffix145 = "";
                                                    suffix60 = suffix145;
                                                }
                                                str3 = (onlyName60 : LocaleString).add(suffix60);
                                        }
                                        untranslated = langT5.untranslated("{" + str3 + "@BR}");
                                    } else {
                                        if (tier == "Tactic") {
                                            var langT6 = Lang.t;
                                            var iiKind11 = ii.kind;
                                            var str3:String;
                                            switch (iiKind11) {
                                                case Weapon(value):
                                                    var onlyName61 = ii.getOnlyName(inner);
                                                    var suffix61: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix61 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix61 = suffix145;
                                                    }
                                                    str3 = (onlyName61 : LocaleString).add(suffix61);
                                                case Active(value):
                                                    var onlyName62 = ii.getOnlyName(inner);
                                                    var suffix62: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix62 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix62 = suffix145;
                                                    }
                                                    str3 = (onlyName62 : LocaleString).add(suffix62);
                                                case Talisman(value):
                                                    var onlyName63 = ii.getOnlyName(inner);
                                                    var suffix63: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix63 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix63 = suffix145;
                                                    }
                                                    str3 = (onlyName63 : LocaleString).add(suffix63);
                                                case BagItem(value):
                                                    var onlyName64 = ii.getOnlyName(inner);
                                                    var suffix64: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix64 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix64 = suffix145;
                                                    }
                                                    str3 = (onlyName64 : LocaleString).add(suffix64);
                                                case __D_Passive:
                                                    str3 = "";
                                                case Consumable(value):
                                                    var onlyName65 = ii.getOnlyName(inner);
                                                    var suffix65: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix65 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix65 = suffix145;
                                                    }
                                                    str3 = (onlyName65 : LocaleString).add(suffix65);
                                                case PreciousLoot(value):
                                                    var onlyName66 = ii.getOnlyName(inner);
                                                    var suffix66: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix66 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix66 = suffix145;
                                                    }
                                                    str3 = (onlyName66 : LocaleString).add(suffix66);
                                                case Meta(value):
                                                    var onlyName67 = ii.getOnlyName(inner);
                                                    var suffix67: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix67 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix67 = suffix145;
                                                    }
                                                    str3 = (onlyName67 : LocaleString).add(suffix67);
                                                case Perk(value):
                                                    var onlyName68 = ii.getOnlyName(inner);
                                                    var suffix68: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix68 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix68 = suffix145;
                                                    }
                                                    str3 = (onlyName68 : LocaleString).add(suffix68);
                                                case Skin(value):
                                                    var onlyName69 = ii.getOnlyName(inner);
                                                    var suffix69: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix69 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix69 = suffix145;
                                                    }
                                                    str3 = (onlyName69 : LocaleString).add(suffix69);
                                                case Head(value):
                                                    var onlyName70 = ii.getOnlyName(inner);
                                                    var suffix70: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix70 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix70 = suffix145;
                                                    }
                                                    str3 = (onlyName70 : LocaleString).add(suffix70);
                                                case Aspect(value):
                                                    var onlyName71 = ii.getOnlyName(inner);
                                                    var suffix71: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix71 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix71 = suffix145;
                                                    }
                                                    str3 = (onlyName71 : LocaleString).add(suffix71);
                                                case BossRushStatueUnlock(value):
                                                    var onlyName72 = ii.getOnlyName(inner);
                                                    var suffix72: String;
                                                    if (ii.hasLevels()) {
                                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                        suffix72 = suffix145;
                                                    } else {
                                                        var suffix145 = "";
                                                        suffix72 = suffix145;
                                                    }
                                                    str3 = (onlyName72 : LocaleString).add(suffix72);
                                            }
                                            untranslated = langT6.untranslated("{" + str3 + "@TA}");
                                        } else {
                                            if (tier == "Survival") {
                                                var langT7 = Lang.t;
                                                var iiKind12 = ii.kind;
                                                var str3:String;
                                                switch (iiKind12) {
                                                    case Weapon(value):
                                                        var onlyName73 = ii.getOnlyName(inner);
                                                        var suffix73: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix73 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix73 = suffix145;
                                                        }
                                                        str3 = (onlyName73 : LocaleString).add(suffix73);
                                                    case Active(value):
                                                        var onlyName74 = ii.getOnlyName(inner);
                                                        var suffix74: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix74 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix74 = suffix145;
                                                        }
                                                        str3 = (onlyName74 : LocaleString).add(suffix74);
                                                    case Talisman(value):
                                                        var onlyName75 = ii.getOnlyName(inner);
                                                        var suffix75: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix75 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix75 = suffix145;
                                                        }
                                                        str3 = (onlyName75 : LocaleString).add(suffix75);
                                                    case BagItem(value):
                                                        var onlyName76 = ii.getOnlyName(inner);
                                                        var suffix76: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix76 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix76 = suffix145;
                                                        }
                                                        str3 = (onlyName76 : LocaleString).add(suffix76);
                                                    case __D_Passive:
                                                        str3 = "";
                                                    case Consumable(value):
                                                        var onlyName77 = ii.getOnlyName(inner);
                                                        var suffix77: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix77 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix77 = suffix145;
                                                        }
                                                        str3 = (onlyName77 : LocaleString).add(suffix77);
                                                    case PreciousLoot(value):
                                                        var onlyName78 = ii.getOnlyName(inner);
                                                        var suffix78: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix78 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix78 = suffix145;
                                                        }
                                                        str3 = (onlyName78 : LocaleString).add(suffix78);
                                                    case Meta(value):
                                                        var onlyName79 = ii.getOnlyName(inner);
                                                        var suffix79: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix79 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix79 = suffix145;
                                                        }
                                                        str3 = (onlyName79 : LocaleString).add(suffix79);
                                                    case Perk(value):
                                                        var onlyName80 = ii.getOnlyName(inner);
                                                        var suffix80: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix80 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix80 = suffix145;
                                                        }
                                                        str3 = (onlyName80 : LocaleString).add(suffix80);
                                                    case Skin(value):
                                                        var onlyName81 = ii.getOnlyName(inner);
                                                        var suffix81: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix81 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix81 = suffix145;
                                                        }
                                                        str3 = (onlyName81 : LocaleString).add(suffix81);
                                                    case Head(value):
                                                        var onlyName82 = ii.getOnlyName(inner);
                                                        var suffix82: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix82 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix82 = suffix145;
                                                        }
                                                        str3 = (onlyName82 : LocaleString).add(suffix82);
                                                    case Aspect(value):
                                                        var onlyName83 = ii.getOnlyName(inner);
                                                        var suffix83: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix83 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix83 = suffix145;
                                                        }
                                                        str3 = (onlyName83 : LocaleString).add(suffix83);
                                                    case BossRushStatueUnlock(value):
                                                        var onlyName84 = ii.getOnlyName(inner);
                                                        var suffix84: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix84 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix84 = suffix145;
                                                        }
                                                        str3 = (onlyName84 : LocaleString).add(suffix84);
                                                }
                                                untranslated = langT7.untranslated("{" + str3 + "@SU}");
                                            } else {
                                                var iiKind13 = ii.kind;
                                                switch (iiKind13) {
                                                    case Weapon(value):
                                                        var onlyName85 = ii.getOnlyName(inner);
                                                        var suffix85: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix85 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix85 = suffix145;
                                                        }
                                                        untranslated = (onlyName85 : LocaleString).add(suffix85);
                                                    case Active(value):
                                                        var onlyName86 = ii.getOnlyName(inner);
                                                        var suffix86: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix86 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix86 = suffix145;
                                                        }
                                                        untranslated = (onlyName86 : LocaleString).add(suffix86);
                                                    case Talisman(value):
                                                        var onlyName87 = ii.getOnlyName(inner);
                                                        var suffix87: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix87 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix87 = suffix145;
                                                        }
                                                        untranslated = (onlyName87 : LocaleString).add(suffix87);
                                                    case BagItem(value):
                                                        var onlyName88 = ii.getOnlyName(inner);
                                                        var suffix88: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix88 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix88 = suffix145;
                                                        }
                                                        untranslated = (onlyName88 : LocaleString).add(suffix88);
                                                    case __D_Passive:
                                                        untranslated = "";
                                                    case Consumable(value):
                                                        var onlyName89 = ii.getOnlyName(inner);
                                                        var suffix89: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix89 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix89 = suffix145;
                                                        }
                                                        untranslated = (onlyName89 : LocaleString).add(suffix89);
                                                    case PreciousLoot(value):
                                                        var onlyName90 = ii.getOnlyName(inner);
                                                        var suffix90: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix90 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix90 = suffix145;
                                                        }
                                                        untranslated = (onlyName90 : LocaleString).add(suffix90);
                                                    case Meta(value):
                                                        var onlyName91 = ii.getOnlyName(inner);
                                                        var suffix91: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix91 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix91 = suffix145;
                                                        }
                                                        untranslated = (onlyName91 : LocaleString).add(suffix91);
                                                    case Perk(value):
                                                        var onlyName92 = ii.getOnlyName(inner);
                                                        var suffix92: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix92 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix92 = suffix145;
                                                        }
                                                        untranslated = (onlyName92 : LocaleString).add(suffix92);
                                                    case Skin(value):
                                                        var onlyName93 = ii.getOnlyName(inner);
                                                        var suffix93: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix93 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix93 = suffix145;
                                                        }
                                                        untranslated = (onlyName93 : LocaleString).add(suffix93);
                                                    case Head(value):
                                                        var onlyName94 = ii.getOnlyName(inner);
                                                        var suffix94: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix94 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix94 = suffix145;
                                                        }
                                                        untranslated = (onlyName94 : LocaleString).add(suffix94);
                                                    case Aspect(value):
                                                        var onlyName95 = ii.getOnlyName(inner);
                                                        var suffix95: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix95 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix95 = suffix145;
                                                        }
                                                        untranslated = (onlyName95 : LocaleString).add(suffix95);
                                                    case BossRushStatueUnlock(value):
                                                        var onlyName96 = ii.getOnlyName(inner);
                                                        var suffix96: String;
                                                        if (ii.hasLevels()) {
                                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                            suffix96 = suffix145;
                                                        } else {
                                                            var suffix145 = "";
                                                            suffix96 = suffix145;
                                                        }
                                                        untranslated = (onlyName96 : LocaleString).add(suffix96);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (tier2 == "Brutality") {
                            var langT8 = Lang.t;
                            var iiKind14 = ii.kind;
                            var text2:String;
                            switch (iiKind14) {
                                case Weapon(value):
                                    var onlyName97 = ii.getOnlyName(batchNames);
                                    var suffix97: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix97 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix97 = suffix145;
                                    }
                                    text2 = (onlyName97 : LocaleString).add(suffix97);
                                case Active(value):
                                    var onlyName98 = ii.getOnlyName(batchNames);
                                    var suffix98: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix98 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix98 = suffix145;
                                    }
                                    text2 = (onlyName98 : LocaleString).add(suffix98);
                                case Talisman(value):
                                    var onlyName99 = ii.getOnlyName(batchNames);
                                    var suffix99: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix99 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix99 = suffix145;
                                    }
                                    text2 = (onlyName99 : LocaleString).add(suffix99);
                                case BagItem(value):
                                    var onlyName100 = ii.getOnlyName(batchNames);
                                    var suffix100: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix100 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix100 = suffix145;
                                    }
                                    text2 = (onlyName100 : LocaleString).add(suffix100);
                                case __D_Passive:
                                    text2 = "";
                                case Consumable(value):
                                    var onlyName101 = ii.getOnlyName(batchNames);
                                    var suffix101: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix101 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix101 = suffix145;
                                    }
                                    text2 = (onlyName101 : LocaleString).add(suffix101);
                                case PreciousLoot(value):
                                    var onlyName102 = ii.getOnlyName(batchNames);
                                    var suffix102: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix102 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix102 = suffix145;
                                    }
                                    text2 = (onlyName102 : LocaleString).add(suffix102);
                                case Meta(value):
                                    var onlyName103 = ii.getOnlyName(batchNames);
                                    var suffix103: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix103 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix103 = suffix145;
                                    }
                                    text2 = (onlyName103 : LocaleString).add(suffix103);
                                case Perk(value):
                                    var onlyName104 = ii.getOnlyName(batchNames);
                                    var suffix104: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix104 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix104 = suffix145;
                                    }
                                    text2 = (onlyName104 : LocaleString).add(suffix104);
                                case Skin(value):
                                    var onlyName105 = ii.getOnlyName(batchNames);
                                    var suffix105: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix105 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix105 = suffix145;
                                    }
                                    text2 = (onlyName105 : LocaleString).add(suffix105);
                                case Head(value):
                                    var onlyName106 = ii.getOnlyName(batchNames);
                                    var suffix106: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix106 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix106 = suffix145;
                                    }
                                    text2 = (onlyName106 : LocaleString).add(suffix106);
                                case Aspect(value):
                                    var onlyName107 = ii.getOnlyName(batchNames);
                                    var suffix107: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix107 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix107 = suffix145;
                                    }
                                    text2 = (onlyName107 : LocaleString).add(suffix107);
                                case BossRushStatueUnlock(value):
                                    var onlyName108 = ii.getOnlyName(batchNames);
                                    var suffix108: String;
                                    if (ii.hasLevels()) {
                                        var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                        suffix108 = suffix145;
                                    } else {
                                        var suffix145 = "";
                                        suffix108 = suffix145;
                                    }
                                    text2 = (onlyName108 : LocaleString).add(suffix108);
                            }
                            untranslated = langT8.untranslated("{" + text2 + "@BR}");
                        } else {
                            if (tier2 == "Tactic") {
                                var langT9 = Lang.t;
                                var iiKind15 = ii.kind;
                                var text2:String;
                                switch (iiKind15) {
                                    case Weapon(value):
                                        var onlyName109 = ii.getOnlyName(batchNames);
                                        var suffix109: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix109 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix109 = suffix145;
                                        }
                                        text2 = (onlyName109 : LocaleString).add(suffix109);
                                    case Active(value):
                                        var onlyName110 = ii.getOnlyName(batchNames);
                                        var suffix110: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix110 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix110 = suffix145;
                                        }
                                        text2 = (onlyName110 : LocaleString).add(suffix110);
                                    case Talisman(value):
                                        var onlyName111 = ii.getOnlyName(batchNames);
                                        var suffix111: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix111 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix111 = suffix145;
                                        }
                                        text2 = (onlyName111 : LocaleString).add(suffix111);
                                    case BagItem(value):
                                        var onlyName112 = ii.getOnlyName(batchNames);
                                        var suffix112: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix112 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix112 = suffix145;
                                        }
                                        text2 = (onlyName112 : LocaleString).add(suffix112);
                                    case __D_Passive:
                                        text2 = "";
                                    case Consumable(value):
                                        var onlyName113 = ii.getOnlyName(batchNames);
                                        var suffix113: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix113 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix113 = suffix145;
                                        }
                                        text2 = (onlyName113 : LocaleString).add(suffix113);
                                    case PreciousLoot(value):
                                        var onlyName114 = ii.getOnlyName(batchNames);
                                        var suffix114: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix114 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix114 = suffix145;
                                        }
                                        text2 = (onlyName114 : LocaleString).add(suffix114);
                                    case Meta(value):
                                        var onlyName115 = ii.getOnlyName(batchNames);
                                        var suffix115: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix115 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix115 = suffix145;
                                        }
                                        text2 = (onlyName115 : LocaleString).add(suffix115);
                                    case Perk(value):
                                        var onlyName116 = ii.getOnlyName(batchNames);
                                        var suffix116: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix116 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix116 = suffix145;
                                        }
                                        text2 = (onlyName116 : LocaleString).add(suffix116);
                                    case Skin(value):
                                        var onlyName117 = ii.getOnlyName(batchNames);
                                        var suffix117: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix117 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix117 = suffix145;
                                        }
                                        text2 = (onlyName117 : LocaleString).add(suffix117);
                                    case Head(value):
                                        var onlyName118 = ii.getOnlyName(batchNames);
                                        var suffix118: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix118 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix118 = suffix145;
                                        }
                                        text2 = (onlyName118 : LocaleString).add(suffix118);
                                    case Aspect(value):
                                        var onlyName119 = ii.getOnlyName(batchNames);
                                        var suffix119: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix119 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix119 = suffix145;
                                        }
                                        text2 = (onlyName119 : LocaleString).add(suffix119);
                                    case BossRushStatueUnlock(value):
                                        var onlyName120 = ii.getOnlyName(batchNames);
                                        var suffix120: String;
                                        if (ii.hasLevels()) {
                                            var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                            suffix120 = suffix145;
                                        } else {
                                            var suffix145 = "";
                                            suffix120 = suffix145;
                                        }
                                        text2 = (onlyName120 : LocaleString).add(suffix120);
                                }
                                untranslated = langT9.untranslated("{" + text2 + "@TA}");
                            } else {
                                if (tier2 == "Survival") {
                                    var langT10 = Lang.t;
                                    var iiKind16 = ii.kind;
                                    var text2:String;
                                    switch (iiKind16) {
                                        case Weapon(value):
                                            var onlyName121 = ii.getOnlyName(batchNames);
                                            var suffix121: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix121 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix121 = suffix145;
                                            }
                                            text2 = (onlyName121 : LocaleString).add(suffix121);
                                        case Active(value):
                                            var onlyName122 = ii.getOnlyName(batchNames);
                                            var suffix122: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix122 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix122 = suffix145;
                                            }
                                            text2 = (onlyName122 : LocaleString).add(suffix122);
                                        case Talisman(value):
                                            var onlyName123 = ii.getOnlyName(batchNames);
                                            var suffix123: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix123 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix123 = suffix145;
                                            }
                                            text2 = (onlyName123 : LocaleString).add(suffix123);
                                        case BagItem(value):
                                            var onlyName124 = ii.getOnlyName(batchNames);
                                            var suffix124: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix124 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix124 = suffix145;
                                            }
                                            text2 = (onlyName124 : LocaleString).add(suffix124);
                                        case __D_Passive:
                                            text2 = "";
                                        case Consumable(value):
                                            var onlyName125 = ii.getOnlyName(batchNames);
                                            var suffix125: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix125 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix125 = suffix145;
                                            }
                                            text2 = (onlyName125 : LocaleString).add(suffix125);
                                        case PreciousLoot(value):
                                            var onlyName126 = ii.getOnlyName(batchNames);
                                            var suffix126: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix126 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix126 = suffix145;
                                            }
                                            text2 = (onlyName126 : LocaleString).add(suffix126);
                                        case Meta(value):
                                            var onlyName127 = ii.getOnlyName(batchNames);
                                            var suffix127: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix127 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix127 = suffix145;
                                            }
                                            text2 = (onlyName127 : LocaleString).add(suffix127);
                                        case Perk(value):
                                            var onlyName128 = ii.getOnlyName(batchNames);
                                            var suffix128: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix128 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix128 = suffix145;
                                            }
                                            text2 = (onlyName128 : LocaleString).add(suffix128);
                                        case Skin(value):
                                            var onlyName129 = ii.getOnlyName(batchNames);
                                            var suffix129: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix129 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix129 = suffix145;
                                            }
                                            text2 = (onlyName129 : LocaleString).add(suffix129);
                                        case Head(value):
                                            var onlyName130 = ii.getOnlyName(batchNames);
                                            var suffix130: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix130 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix130 = suffix145;
                                            }
                                            text2 = (onlyName130 : LocaleString).add(suffix130);
                                        case Aspect(value):
                                            var onlyName131 = ii.getOnlyName(batchNames);
                                            var suffix131: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix131 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix131 = suffix145;
                                            }
                                            text2 = (onlyName131 : LocaleString).add(suffix131);
                                        case BossRushStatueUnlock(value):
                                            var onlyName132 = ii.getOnlyName(batchNames);
                                            var suffix132: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix132 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix132 = suffix145;
                                            }
                                            text2 = (onlyName132 : LocaleString).add(suffix132);
                                    }
                                    untranslated = langT10.untranslated("{" + text2 + "@SU}");
                                } else {
                                    var iiKind17 = ii.kind;
                                    switch (iiKind17) {
                                        case Weapon(value):
                                            var onlyName133 = ii.getOnlyName(batchNames);
                                            var suffix133: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix133 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix133 = suffix145;
                                            }
                                            untranslated = (onlyName133 : LocaleString).add(suffix133);
                                        case Active(value):
                                            var onlyName134 = ii.getOnlyName(batchNames);
                                            var suffix134: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix134 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix134 = suffix145;
                                            }
                                            untranslated = (onlyName134 : LocaleString).add(suffix134);
                                        case Talisman(value):
                                            var onlyName135 = ii.getOnlyName(batchNames);
                                            var suffix135: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix135 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix135 = suffix145;
                                            }
                                            untranslated = (onlyName135 : LocaleString).add(suffix135);
                                        case BagItem(value):
                                            var onlyName136 = ii.getOnlyName(batchNames);
                                            var suffix136: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix136 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix136 = suffix145;
                                            }
                                            untranslated = (onlyName136 : LocaleString).add(suffix136);
                                        case __D_Passive:
                                            untranslated = "";
                                        case Consumable(value):
                                            var onlyName137 = ii.getOnlyName(batchNames);
                                            var suffix137: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix137 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix137 = suffix145;
                                            }
                                            untranslated = (onlyName137 : LocaleString).add(suffix137);
                                        case PreciousLoot(value):
                                            var onlyName138 = ii.getOnlyName(batchNames);
                                            var suffix138: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix138 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix138 = suffix145;
                                            }
                                            untranslated = (onlyName138 : LocaleString).add(suffix138);
                                        case Meta(value):
                                            var onlyName139 = ii.getOnlyName(batchNames);
                                            var suffix139: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix139 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix139 = suffix145;
                                            }
                                            untranslated = (onlyName139 : LocaleString).add(suffix139);
                                        case Perk(value):
                                            var onlyName140 = ii.getOnlyName(batchNames);
                                            var suffix140: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix140 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix140 = suffix145;
                                            }
                                            untranslated = (onlyName140 : LocaleString).add(suffix140);
                                        case Skin(value):
                                            var onlyName141 = ii.getOnlyName(batchNames);
                                            var suffix141: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix141 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix141 = suffix145;
                                            }
                                            untranslated = (onlyName141 : LocaleString).add(suffix141);
                                        case Head(value):
                                            var onlyName142 = ii.getOnlyName(batchNames);
                                            var suffix142: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix142 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix142 = suffix145;
                                            }
                                            untranslated = (onlyName142 : LocaleString).add(suffix142);
                                        case Aspect(value):
                                            var onlyName143 = ii.getOnlyName(batchNames);
                                            var suffix143: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix143 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix143 = suffix145;
                                            }
                                            untranslated = (onlyName143 : LocaleString).add(suffix143);
                                        case BossRushStatueUnlock(value):
                                            var onlyName144 = ii.getOnlyName(batchNames);
                                            var suffix144: String;
                                            if (ii.hasLevels()) {
                                                var suffix145 = (" " : LocaleString).add(ii.getNameSuffix());
                                                suffix144 = suffix145;
                                            } else {
                                                var suffix145 = "";
                                                suffix144 = suffix145;
                                            }
                                            untranslated = (onlyName144 : LocaleString).add(suffix144);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            tName.text = untranslated;
            var tDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, true, fbPerk);
            var subIcon: HSprite = Assets.ui.h_get("unlocked");
            fbPerk.addChild(subIcon);
            fbPerk.getProperties(subIcon).isAbsolute = true;
            fbPerk.onBeforeReflow = () -> {
        var str2: String;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup: LibGroup;
        var sprite: HSprite;
        var suffix8: HSprite;
        var scaleX: Float;
        var onlyName16: Icon;
        var suffix16: Icon;
        var pixelScale: Float = this.pixelScale;
        subIcon.scaleX = pixelScale;
        subIcon.scaleY = pixelScale;
        var pixelScale2: Float = this.pixelScale;
        icon.scaleX = pixelScale2;
        icon.scaleY = pixelScale2;
        tName.onResize();
        var n: Int = Std.int(this.pixelScale * 3.0);
        fbPerk.horizontalSpacing = n;
        var diff: Int = Std.int(this.perkMask.width - this.perkFlow.x);
        var maxWidth: Null<Int> = fbPerk.maxWidth = diff;
        fbPerk.minWidth = maxWidth;
        var minWidth: Int = Std.int(0.3 * cast(fbPerk.minWidth, Int));
        fbPerk.getProperties(tName).minWidth = minWidth;
        var maxWidthWanted: Int = Std.int(0.62 * cast(fbPerk.minWidth, Int));
        tDesc.maxWidthWanted = maxWidthWanted;
        tDesc.onResize();
        tDesc.onResize();
        var kind2: tool.InventItemKind = ii.kind;
        switch (kind2) {
            case Weapon(var26):
                var dup = var26;
                str2 = var26;
            case Active(var98):
                var dup = var98;
                str2 = var98;
            case Talisman(flag2):
                var dup = flag2;
                str2 = flag2;
            case BagItem(var100):
                var dup = var100;
                str2 = var100;
            case __D_Passive:
                str2 = null;
            case Consumable(var102):
                var dup = var102;
                str2 = var102;
            case PreciousLoot(var103):
                var dup = var103;
                str2 = var103;
            case Meta(var104):
                var dup = var104;
                str2 = var104;
            case Perk(var105):
                var dup = var105;
                str2 = var105;
            case Skin(var106):
                var dup = var106;
                str2 = var106;
            case Head(var107):
                var dup = var107;
                str2 = var107;
            case Aspect(var108):
                var dup = var108;
                str2 = var108;
            case BossRushStatueUnlock(var109):
                var dup = var109;
                str2 = var109;
        }
        if (this.alreadyKnown(str2)) {
                        {
                                var sheet:SpriteLib = null;
                                var frame = 0;
                                if (sheet != null) {
                                    if (sheet.pages == null || sheet.pages.length == 0) {
                                        throw "sprite sheet has no backing texture, please generate one";
                                    }
                                    if (subIcon.allocated && subIcon.lib != null) {
                                        subIcon.lib.removeChild(subIcon);
                                    }
                                    subIcon.lib = sheet;
                                    if (subIcon.allocated) {
                                        subIcon.lib.addChild(subIcon);
                                    }
                                    if (subIcon.pivot.isUndefined) {
                                        var y = subIcon.lib.defaultCenterY;
                                        subIcon.setCenterRatio(subIcon.lib.defaultCenterX, y);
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
                                    subIcon.frameData = lib2.getFrameData(subIcon.groupName, frame);
                                    if (subIcon.frameData == null) {
                                        throw 'Unknown frame: ${subIcon.groupName}($frame)';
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
                                    subIcon.setFrame(frame);
                                } else {
                                    subIcon.setEmptyTexture();
                                }
                            }
            subIcon.visible = true;
            icon.alpha = tName.alpha = tDesc.alpha = 0.5;
        } else {
            var kindId: String = ii.getKindId();
            if (!this.requirementsOk(kindId)) {
                                {
                                        var sheet:SpriteLib = null;
                                        var frame = 0;
                                        if (sheet != null) {
                                            if (sheet.pages == null || sheet.pages.length == 0) {
                                                throw "sprite sheet has no backing texture, please generate one";
                                            }
                                            if (subIcon.allocated && subIcon.lib != null) {
                                                subIcon.lib.removeChild(subIcon);
                                            }
                                            subIcon.lib = sheet;
                                            if (subIcon.allocated) {
                                                subIcon.lib.addChild(subIcon);
                                            }
                                            if (subIcon.pivot.isUndefined) {
                                                var y = subIcon.lib.defaultCenterY;
                                                subIcon.setCenterRatio(subIcon.lib.defaultCenterX, y);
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
                                            subIcon.frameData = lib2.getFrameData(subIcon.groupName, frame);
                                            if (subIcon.frameData == null) {
                                                throw 'Unknown frame: ${subIcon.groupName}($frame)';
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
                                            subIcon.setFrame(frame);
                                        } else {
                                            subIcon.setEmptyTexture();
                                        }
                                    }
                scaleX = this.pixelScale * 0.75;
                subIcon.scaleX = scaleX;
                subIcon.scaleY = scaleX;
                subIcon.visible = true;
                icon.alpha = tName.alpha = tDesc.alpha = 0.5;
            } else {
                icon.alpha = tName.alpha = tDesc.alpha = 1.0;
                subIcon.visible = false;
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
            case Active(iiKind):
                iiKind18 = iiKind;
                iiKind19 = iiKind;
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
            var text3: String;
            return this.requirementsOk(ii.getKindId());
        }
        return false;
    };
        } else {
            this.reset = Assets.makeText("---", null, true, fbPerk);
            this.refreshResetLabel();
            fbPerk.onBeforeReflow = function() {
        this.reset.onResize();
        this.reset.textColor = (this.hero.inventory.countItemGroup(12) <= 0 || this.hero._level.game.data.money < this.getResetCost() || !this.isRemainingPerksCanBeRerolled() ? 10066329 : 16777215);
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
            this.reset.text = Lang.t._("Reset mutations || Mutation reset");
        } else {
            this.reset.text = pr.Game.ME.data.money < this.getResetCost()
                ? Lang.t._("Reset mutations ({::gold::@LO}{iconCoin@img})",{ gold: this.getResetCost() })
                : Lang.t._("Reset mutations ({::gold::@GO}{iconCoin@img})",{ gold: this.getResetCost() });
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
            Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_click1, 0.5);
        }
        this.tw.completeAll();
        var tile: h2d.Tile = (this.perks[this.curPerkId].canBeSelected() ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
        this.selection.tile = tile;
        var selection3: h2d.ScaleGrid = this.selection;
        var x: Float = this.perks[this.curPerkId].fb.x - Std.int(this.pixelScale * 2.0);
        var y: Float = this.perks[this.curPerkId].fb.y - Std.int(this.pixelScale * 2.0);
        selection3.x = x;
        selection3.y = y;
        var selection4: h2d.ScaleGrid = this.selection;
        var fbBox: UIBox = this.perks[this.curPerkId].fb.box;
        var n: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.pixelScale) * 2;
        var n2: Int = Std.int(this.pixelScale * 4.0);
        var spanpixelScale:Float = (n + n2);
        var pixelScale:Float = this.pixelScale;
        selection4.width = Std.int(spanpixelScale / pixelScale);
        var selection2: h2d.ScaleGrid = this.selection;
        var fbBox2: UIBox = this.perks[this.curPerkId].fb.box;
        var n3: Int = fbBox2.hei + Std.int(fbBox2.padV * fbBox2.pixelScale) * 2;
        var n4: Int = Std.int(this.pixelScale * 5.0);
        var spanpixelScale2:Float = (n3 + n4);
        var pixelScale2:Float = this.pixelScale;
        selection2.height = Std.int(spanpixelScale2 / pixelScale2);
        var newY: Float = this.perkFlow.y;
        if (scroll) {
            var value: Float = newY + this.perks[this.curPerkId].fb.y;
            var fbBox3: UIBox = this.perks[this.curPerkId].fb.box;
            var value2: Float = value + (fbBox3.hei + Std.int(fbBox3.padV * fbBox3.pixelScale) * 2);
            if (this.perkMask.height * 0.75 < value2 && -(this.perkFlow.outerHeight - this.perkMask.height) < newY) {
                var fbY: Float = this.perks[this.curPerkId].fb.y;
                var fbBox4: UIBox = this.perks[this.curPerkId].fb.box;
                newY = -(fbY + (fbBox4.hei + Std.int(fbBox4.padV * fbBox4.pixelScale) * 2) - this.perkMask.height * 0.75);
            } else {
                var value3: Float = newY + this.perks[this.curPerkId].fb.y;
                if (value3 < this.perkMask.height * 0.15 && newY < 0.0) {
                    newY = -(this.perks[this.curPerkId].fb.y - this.perkMask.height * 0.15);
                }
            }
            if (newY < -(this.perkFlow.outerHeight - this.perkMask.height)) {
                newY = -(this.perkFlow.outerHeight - this.perkMask.height);
            }
            if (newY > 0.0) {
                newY = 0.0;
            }
            if (instant) {
                var perkFlow: h2d.Flow;
                perkFlow = this.perkFlow;
                perkFlow.y = newY;
            } else {
                var tw2: Tweenie = this.tw;
                var v02: Null<Float>;
                var guits_speedCursor = "ts_speedCursor";
                v02 = Data.gui.byId.get(guits_speedCursor).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                }

                tw2.createS(this.perkFlow.y, newY, TType.TEaseOut, cast(v02, Float));
            }
            var tw3: Tweenie = this.tw;
            var v03_2: Null<Float>;
            if (instant) {
                var v03: Null<Float>;
                var guits_speedCursor = "ts_speedCursor";
                v03 = Data.gui.byId.get(guits_speedCursor).v0;
                if (v03 == null) {
                    throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                }
                v03_2 = v03;
            } else {
                v03_2 = cast 0;
            }

            tw3.createS(this.gt.alpha, (newY < 0.0 ? 1.0 : 0.0), cast(v03_2, Float));
            var tw4: Tweenie = this.tw;
            var value4: Float = newY + this.perkFlow.outerHeight;
            var value5: Float = (this.perkMask.height < value4 ? 1.0 : 0.0);
            var v04_2: Null<Float>;
            if (instant) {
                var v04: Null<Float>;
                var guits_speedCursor = "ts_speedCursor";
                v04 = Data.gui.byId.get(guits_speedCursor).v0;
                if (v04 == null) {
                    throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                }
                v04_2 = v04;
            } else {
                v04_2 = cast 0;
            }

            tw4.createS(this.gb.alpha, value5, cast(v04_2, Float));
        } else {
            var value6: Float = newY + this.perks[this.curPerkId].fb.y;
            var fbBox5: UIBox = this.perks[this.curPerkId].fb.box;
            var value7: Float = value6 + (fbBox5.hei + Std.int(fbBox5.padV * fbBox5.pixelScale) * 2);
            if (this.perkMask.height < value7 && -(this.perkFlow.outerHeight - this.perkMask.height) < newY) {
                var fbY2: Float = this.perks[this.curPerkId].fb.y;
                var fbBox6: UIBox = this.perks[this.curPerkId].fb.box;
                newY = -(fbY2 + (fbBox6.hei + Std.int(fbBox6.padV * fbBox6.pixelScale) * 2) - this.perkMask.height);
                var tw5: Tweenie = this.tw;
                var v05: Null<Float>;
                var guits_speedCursor = "ts_speedCursor";
                v05 = Data.gui.byId.get(guits_speedCursor).v0;
                if (v05 == null) {
                    throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                }

                tw5.createS(this.perkFlow.y, newY, TType.TEaseOut, cast(v05, Float));
            } else {
                var value8: Float = newY + this.perks[this.curPerkId].fb.y;
                if (value8 < 0.0 && newY < 0.0) {
                    newY = -this.perks[this.curPerkId].fb.y;
                    var tw6: Tweenie = this.tw;
                    var v06: Null<Float>;
                    var guits_speedCursor = "ts_speedCursor";
                    v06 = Data.gui.byId.get(guits_speedCursor).v0;
                    if (v06 == null) {
                        throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                    }

                    tw6.createS(this.perkFlow.y, newY, TType.TEaseOut, cast(v06, Float));
                }
            }
        }
        var tw7: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller: UIBox = this.boxScroller;
        var hei: Int = boxScroller.hei;
        var value9: Float = boxScroller.padV * boxScroller.pixelScale;

        tw7.createMs(this.sliderScroller.y, boxScrollerY + (hei + Std.int(value9) * 2) * -(newY / (this.perkFlow.outerHeight - this.perkMask.height)), 200.0);
    }

    public function onValidate(): Void {
        if (this.perks[this.curPerkId].canBeSelected()) {
            if (this.perks[this.curPerkId].ii == null) {
                this.onReset();
            } else {
                this.onChoose();
            }
        } else {
            if (!this.cd.has("nopeEffect")) {
                this.cpBaseX = this.perks[this.curPerkId].fb.x;
                this.cd.setS("nopeEffect", 0.4, true, function(): Float {
        var fb: FlowBox = this.perks[this.curPerkId].fb;
        var x: Float = this.cpBaseX;
        fb.x = x;
        return x;
    });
            }
            Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_error2, null);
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
        Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_select, null);
        if (!pr.Game.ME.isTraining() && (!pr.Game.ME.isBossRush() || !pr.Game.ME.bossRush.shouldPerkResetBeFree())) {
            var text: String = Lang.t._("Voulez vous vraiment réinitialiser vos mutations pour {::gold::@GO}{iconCoin@img} ?",{ gold: this.getResetCost() });
            new Confirmation(this, text, () -> this.resetPerks(), function(): Void {
            }, null, null, hxd.Res.sfx.inter.pick_buy);
        } else {
            this.resetPerks();
            this.onResize();
        }
    }

    public function resetPerks(): Void {
        var perkAllowBypass: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var iKind: tool.InventItemKind;
        var kindId2: String;
        var str: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var kind4: tool.InventItemKind;
        var createItemIcon: Icon;
        var n: Null<Int>;
        for (i in this.hero.inventory.items.copy()) {
            if (i.isGroup(12) && !i.hasTag("UnrerollablePerk")) {
                perkAllowBypass = this.perkAllowBypass;
                iKind = i.kind;
                switch (iKind) {
                    case Weapon(var48):
                        kindId2 = var48;
                        str = var48;
                    case Active(var49):
                        kindId2 = var49;
                        str = var49;
                    case Talisman(var50):
                        kindId2 = var50;
                        str = var50;
                    case BagItem(var51):
                        kindId2 = var51;
                        str = var51;
                    case __D_Passive:
                        str = null;
                    case Consumable(var53):
                        kindId2 = var53;
                        str = var53;
                    case PreciousLoot(var54):
                        kindId2 = var54;
                        str = var54;
                    case Meta(var55):
                        kindId2 = var55;
                        str = var55;
                    case Perk(var56):
                        kindId2 = var56;
                        str = var56;
                    case Skin(var57):
                        kindId2 = var57;
                        str = var57;
                    case Head(var58):
                        kindId2 = var58;
                        str = var58;
                    case Aspect(var59):
                        kindId2 = var59;
                        str = var59;
                    case BossRushStatueUnlock(var60):
                        kindId2 = var60;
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
                        kindId2 = var83;
                        str = var83;
                    case Active(var84):
                        kindId2 = var84;
                        str = var84;
                    case Talisman(var85):
                        kindId2 = var85;
                        str = var85;
                    case BagItem(var86):
                        kindId2 = var86;
                        str = var86;
                    case __D_Passive:
                        str = null;
                    case Consumable(var88):
                        kindId2 = var88;
                        str = var88;
                    case PreciousLoot(var89):
                        kindId2 = var89;
                        str = var89;
                    case Meta(var90):
                        kindId2 = var90;
                        str = var90;
                    case Perk(var91):
                        kindId2 = var91;
                        str = var91;
                    case Skin(var92):
                        kindId2 = var92;
                        str = var92;
                    case Head(var93):
                        kindId2 = var93;
                        str = var93;
                    case Aspect(var94):
                        kindId2 = var94;
                        str = var94;
                    case BossRushStatueUnlock(var95):
                        kindId2 = var95;
                        str = var95;
                }
                item._itemData = dataItem.byId.get(str);
            }
            if (item._itemData.group == Data.Item_group.Perk) {
                kind4 = item.kind;
                switch (kind4) {
                    case Weapon(var103):
                        kindId2 = var103;
                        str = var103;
                    case Active(var104):
                        kindId2 = var104;
                        str = var104;
                    case Talisman(var105):
                        kindId2 = var105;
                        str = var105;
                    case BagItem(var106):
                        kindId2 = var106;
                        str = var106;
                    case __D_Passive:
                        str = null;
                    case Consumable(var108):
                        kindId2 = var108;
                        str = var108;
                    case PreciousLoot(var109):
                        kindId2 = var109;
                        str = var109;
                    case Meta(var110):
                        kindId2 = var110;
                        str = var110;
                    case Perk(var111):
                        kindId2 = var111;
                        str = var111;
                    case Skin(var112):
                        kindId2 = var112;
                        str = var112;
                    case Head(var113):
                        kindId2 = var113;
                        str = var113;
                    case Aspect(var114):
                        kindId2 = var114;
                        str = var114;
                    case BossRushStatueUnlock(var115):
                        kindId2 = var115;
                        str = var115;
                }
                createItemIcon = Icon.createItemIcon(str, me.perkStock);
                var hasPerkCooldownFor: Bool;
                hasPerkCooldownFor = me.game != null
                    && me.game.hero != null
                    && !me.game.hero.destroyed
                    && me.game.hero.hasPerkCooldownFor(null, item.getKindId());
                createItemIcon.alpha = (hasPerkCooldownFor ? 0.25 : me.maxAlpha);
            }
        }
        me.perkStock.minWidth = me.perkStock.minHeight = me.game.hero.inventory.hasPerk() ? 24 : 0;
        me.updateLifeSize(null);
        me.onResize();
        var data: tool.GameData = pr.Game.ME.data;
        data.perkResetCount++;
        this.refreshResetLabel();
        if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) == 0) {
            this.title.text = Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null);
        } else {
            this.title.text = this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) > 1 ? Lang.t.get("CHOISISSEZ ::n:: MUTATIONS", { _n: this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) }) : Lang.t.get("CHOISISSEZ 1 MUTATION", null);
        }
    }

    public function onChoose(): Void {
        var kindId2: String;
        var str: String;
        var iiKind2: tool.InventItemKind;
        var pt: h2d.col.Point;
        if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) <= 0) {
            Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_error2, null);
        } else {
            var iiKind: tool.InventItemKind = this.perks[this.curPerkId].ii.kind;
            switch (iiKind) {
                case Weapon(var53):
                    kindId2 = var53;
                    str = var53;
                case Active(var54):
                    kindId2 = var54;
                    str = var54;
                case Talisman(var55):
                    kindId2 = var55;
                    str = var55;
                case BagItem(var56):
                    kindId2 = var56;
                    str = var56;
                case __D_Passive:
                    str = null;
                case Consumable(var58):
                    kindId2 = var58;
                    str = var58;
                case PreciousLoot(var59):
                    kindId2 = var59;
                    str = var59;
                case Meta(var60):
                    kindId2 = var60;
                    str = var60;
                case Perk(var61):
                    kindId2 = var61;
                    str = var61;
                case Skin(var62):
                    kindId2 = var62;
                    str = var62;
                case Head(var63):
                    kindId2 = var63;
                    str = var63;
                case Aspect(var64):
                    kindId2 = var64;
                    str = var64;
                case BossRushStatueUnlock(var65):
                    kindId2 = var65;
                    str = var65;
            }
            var flag: Bool;
            if (!this.alreadyKnown(str)) {
                iiKind2 = this.perks[this.curPerkId].ii.kind;
                switch (iiKind2) {
                    case Weapon(id):
                        kindId2 = id;
                    case Active(id):
                        kindId2 = id;
                    case Talisman(id):
                        kindId2 = id;
                    case BagItem(id):
                        kindId2 = id;
                    case __D_Passive:
                        kindId2 = null;
                    case Consumable(id):
                        kindId2 = id;
                    case PreciousLoot(id):
                        kindId2 = id;
                    case Meta(id):
                        kindId2 = id;
                    case Perk(id):
                        kindId2 = id;
                    case Skin(id):
                        kindId2 = id;
                    case Head(id):
                        kindId2 = id;
                    case Aspect(id):
                        kindId2 = id;
                    case BossRushStatueUnlock(id):
                        kindId2 = id;
                }
                flag = !this.requirementsOk(kindId2);
            } else {
                flag = true;
            }
            if (flag) {
                Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_error2, null);
            } else {
                this.hero.applyItemPickEffect(this.source, this.perks[this.curPerkId].ii);
                pt = this.perks[this.curPerkId].fb.localToGlobal(null);
                HUD.ME.onItemPick(this.perks[this.curPerkId].ii, pt.x + Std.int(this.pixelScale * 12.0), pt.y + Std.int(this.pixelScale * 12.0));
                this.hero.updateLifeBar();
                this.perkFlow.reflow();
                this.select(this.curPerkId);
                if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) == 0) {
                    this.title.text = Lang.t.get("NOMBRE MAXIMUM DE MUTATIONS ATTEINT", null);
                } else {
                    this.title.text = if (this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) > 1) {
                        Lang.t.get("CHOISISSEZ ::n:: MUTATIONS", { _n: this.getMaxPerksHere() - this.hero.inventory.countItemGroup(12) });
                    } else {
                        Lang.t.get("CHOISISSEZ 1 MUTATION", null);
                    };
                }
            }
        }
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.25): Void {
        super.blur(sigma, gain);
        this.fControlLabel.visible = false;
        pr.Game.ME.hud.blur();
    }

    public override function unblur(): Void {
        super.unblur();
        this.fControlLabel.visible = true;
        pr.Game.ME.hud.unblur();
    }

    public function goToPrevCategory(): Void {
        var kindId2: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var ii3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var tier13: String;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier23: String;
        var ii4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var tier14: String;
        var kindId3: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var flag: Bool;
        if (this.perks[this.curPerkId].ii != null) {
            var ii2: tool.InventItem = this.perks[this.curPerkId].ii;
            var tier12: String = ii2.getItemData().tier1Id.toString();
            kindId2 = "Brutality";
            if (tier12 != "Brutality") {
                if (ii2._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = ii2.kind;
                    switch (kind3) {
                        case Weapon(id):
                            kindId2 = id;
                        case Active(id):
                            kindId2 = id;
                        case Talisman(id):
                            kindId2 = id;
                        case BagItem(id):
                            kindId2 = id;
                        case __D_Passive:
                            kindId2 = null;
                        case Consumable(id):
                            kindId2 = id;
                        case PreciousLoot(id):
                            kindId2 = id;
                        case Meta(id):
                            kindId2 = id;
                        case Perk(id):
                            kindId2 = id;
                        case Skin(id):
                            kindId2 = id;
                        case Head(id):
                            kindId2 = id;
                        case Aspect(id):
                            kindId2 = id;
                        case BossRushStatueUnlock(id):
                            kindId2 = id;
                    }
                    ii2._itemData = dataItem2.byId.get(kindId2);
                }
                tier22 = ii2._itemData.tier2Id.toString();
                kindId2 = "Brutality";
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
            var flag2: Bool;
            if (this.perks[this.curPerkId].ii != null) {
                ii3 = this.perks[this.curPerkId].ii;
                if (ii3._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = ii3.kind;
                    switch (kind4) {
                        case Weapon(id):
                            kindId2 = id;
                        case Active(id):
                            kindId2 = id;
                        case Talisman(id):
                            kindId2 = id;
                        case BagItem(id):
                            kindId2 = id;
                        case __D_Passive:
                            kindId2 = null;
                        case Consumable(id):
                            kindId2 = id;
                        case PreciousLoot(id):
                            kindId2 = id;
                        case Meta(id):
                            kindId2 = id;
                        case Perk(id):
                            kindId2 = id;
                        case Skin(id):
                            kindId2 = id;
                        case Head(id):
                            kindId2 = id;
                        case Aspect(id):
                            kindId2 = id;
                        case BossRushStatueUnlock(id):
                            kindId2 = id;
                    }
                    ii3._itemData = dataItem3.byId.get(kindId2);
                }
                tier13 = ii3._itemData.tier1Id.toString();
                kindId2 = "Tactic";
                if (tier13 != "Tactic") {
                    if (ii3._itemData == null) {
                        dataItem4 = Data.item;
                        kind5 = ii3.kind;
                        switch (kind5) {
                            case Weapon(id):
                                kindId2 = id;
                            case Active(id):
                                kindId2 = id;
                            case Talisman(id):
                                kindId2 = id;
                            case BagItem(id):
                                kindId2 = id;
                            case __D_Passive:
                                kindId2 = null;
                            case Consumable(id):
                                kindId2 = id;
                            case PreciousLoot(id):
                                kindId2 = id;
                            case Meta(id):
                                kindId2 = id;
                            case Perk(id):
                                kindId2 = id;
                            case Skin(id):
                                kindId2 = id;
                            case Head(id):
                                kindId2 = id;
                            case Aspect(id):
                                kindId2 = id;
                            case BossRushStatueUnlock(id):
                                kindId2 = id;
                        }
                        ii3._itemData = dataItem4.byId.get(kindId2);
                    }
                    tier23 = ii3._itemData.tier2Id.toString();
                    kindId2 = "Tactic";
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
                var flag3: Bool;
                if (this.perks[this.curPerkId].ii != null) {
                    ii4 = this.perks[this.curPerkId].ii;
                    if (ii4._itemData == null) {
                        dataItem5 = Data.item;
                        kind6 = ii4.kind;
                        switch (kind6) {
                            case Weapon(id):
                                kindId2 = id;
                            case Active(id):
                                kindId2 = id;
                            case Talisman(id):
                                kindId2 = id;
                            case BagItem(id):
                                kindId2 = id;
                            case __D_Passive:
                                kindId2 = null;
                            case Consumable(id):
                                kindId2 = id;
                            case PreciousLoot(id):
                                kindId2 = id;
                            case Meta(id):
                                kindId2 = id;
                            case Perk(id):
                                kindId2 = id;
                            case Skin(id):
                                kindId2 = id;
                            case Head(id):
                                kindId2 = id;
                            case Aspect(id):
                                kindId2 = id;
                            case BossRushStatueUnlock(id):
                                kindId2 = id;
                        }
                        ii4._itemData = dataItem5.byId.get(kindId2);
                    }
                    tier14 = ii4._itemData.tier1Id.toString();
                    kindId3 = "Survival";
                    if (tier14 != "Survival") {
                        if (ii4._itemData == null) {
                            dataItem6 = Data.item;
                            kind7 = ii4.kind;
                            switch (kind7) {
                                case Weapon(id):
                                    kindId3 = id;
                                case Active(id):
                                    kindId3 = id;
                                case Talisman(id):
                                    kindId3 = id;
                                case BagItem(id):
                                    kindId3 = id;
                                case __D_Passive:
                                    kindId3 = null;
                                case Consumable(id):
                                    kindId3 = id;
                                case PreciousLoot(id):
                                    kindId3 = id;
                                case Meta(id):
                                    kindId3 = id;
                                case Perk(id):
                                    kindId3 = id;
                                case Skin(id):
                                    kindId3 = id;
                                case Head(id):
                                    kindId3 = id;
                                case Aspect(id):
                                    kindId3 = id;
                                case BossRushStatueUnlock(id):
                                    kindId3 = id;
                            }
                            ii4._itemData = dataItem6.byId.get(kindId3);
                        }
                        flag3 = ii4._itemData.tier2Id == Data.TierKind.Survival;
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
        var kindId2: String;
        var tier12: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var tier22: String;
        var ii3: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var tier13: String;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var tier23: String;
        var ii4: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var tier14: String;
        var kindId3: String;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        if (this.perks[this.curPerkId].ii == null && this.brutFirstPerk != null) {
            this.select(this.perks.indexOf(this.brutFirstPerk, null));
        } else {
            var flag: Bool;
            if (this.perks[this.curPerkId].ii != null) {
                ii2 = this.perks[this.curPerkId].ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(id):
                            kindId2 = id;
                        case Active(id):
                            kindId2 = id;
                        case Talisman(id):
                            kindId2 = id;
                        case BagItem(id):
                            kindId2 = id;
                        case __D_Passive:
                            kindId2 = null;
                        case Consumable(id):
                            kindId2 = id;
                        case PreciousLoot(id):
                            kindId2 = id;
                        case Meta(id):
                            kindId2 = id;
                        case Perk(id):
                            kindId2 = id;
                        case Skin(id):
                            kindId2 = id;
                        case Head(id):
                            kindId2 = id;
                        case Aspect(id):
                            kindId2 = id;
                        case BossRushStatueUnlock(id):
                            kindId2 = id;
                    }
                    ii2._itemData = dataItem.byId.get(kindId2);
                }
                tier12 = ii2._itemData.tier1Id.toString();
                kindId2 = "Brutality";
                if (tier12 != "Brutality") {
                    if (ii2._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii2.kind;
                        switch (kind3) {
                            case Weapon(id):
                                kindId2 = id;
                            case Active(id):
                                kindId2 = id;
                            case Talisman(id):
                                kindId2 = id;
                            case BagItem(id):
                                kindId2 = id;
                            case __D_Passive:
                                kindId2 = null;
                            case Consumable(id):
                                kindId2 = id;
                            case PreciousLoot(id):
                                kindId2 = id;
                            case Meta(id):
                                kindId2 = id;
                            case Perk(id):
                                kindId2 = id;
                            case Skin(id):
                                kindId2 = id;
                            case Head(id):
                                kindId2 = id;
                            case Aspect(id):
                                kindId2 = id;
                            case BossRushStatueUnlock(id):
                                kindId2 = id;
                        }
                        ii2._itemData = dataItem2.byId.get(kindId2);
                    }
                    tier22 = ii2._itemData.tier2Id.toString();
                    kindId2 = "Brutality";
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
                var flag2: Bool;
                if (this.perks[this.curPerkId].ii != null) {
                    ii3 = this.perks[this.curPerkId].ii;
                    if (ii3._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = ii3.kind;
                        switch (kind4) {
                            case Weapon(id):
                                kindId2 = id;
                            case Active(id):
                                kindId2 = id;
                            case Talisman(id):
                                kindId2 = id;
                            case BagItem(id):
                                kindId2 = id;
                            case __D_Passive:
                                kindId2 = null;
                            case Consumable(id):
                                kindId2 = id;
                            case PreciousLoot(id):
                                kindId2 = id;
                            case Meta(id):
                                kindId2 = id;
                            case Perk(id):
                                kindId2 = id;
                            case Skin(id):
                                kindId2 = id;
                            case Head(id):
                                kindId2 = id;
                            case Aspect(id):
                                kindId2 = id;
                            case BossRushStatueUnlock(id):
                                kindId2 = id;
                        }
                        ii3._itemData = dataItem3.byId.get(kindId2);
                    }
                    tier13 = ii3._itemData.tier1Id.toString();
                    kindId2 = "Tactic";
                    if (tier13 != "Tactic") {
                        if (ii3._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = ii3.kind;
                            switch (kind5) {
                                case Weapon(id):
                                    kindId2 = id;
                                case Active(id):
                                    kindId2 = id;
                                case Talisman(id):
                                    kindId2 = id;
                                case BagItem(id):
                                    kindId2 = id;
                                case __D_Passive:
                                    kindId2 = null;
                                case Consumable(id):
                                    kindId2 = id;
                                case PreciousLoot(id):
                                    kindId2 = id;
                                case Meta(id):
                                    kindId2 = id;
                                case Perk(id):
                                    kindId2 = id;
                                case Skin(id):
                                    kindId2 = id;
                                case Head(id):
                                    kindId2 = id;
                                case Aspect(id):
                                    kindId2 = id;
                                case BossRushStatueUnlock(id):
                                    kindId2 = id;
                            }
                            ii3._itemData = dataItem4.byId.get(kindId2);
                        }
                        tier23 = ii3._itemData.tier2Id.toString();
                        kindId2 = "Tactic";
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
                    var flag3: Bool;
                    if (this.perks[this.curPerkId].ii != null) {
                        ii4 = this.perks[this.curPerkId].ii;
                        if (ii4._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = ii4.kind;
                            switch (kind6) {
                                case Weapon(id):
                                    kindId2 = id;
                                case Active(id):
                                    kindId2 = id;
                                case Talisman(id):
                                    kindId2 = id;
                                case BagItem(id):
                                    kindId2 = id;
                                case __D_Passive:
                                    kindId2 = null;
                                case Consumable(id):
                                    kindId2 = id;
                                case PreciousLoot(id):
                                    kindId2 = id;
                                case Meta(id):
                                    kindId2 = id;
                                case Perk(id):
                                    kindId2 = id;
                                case Skin(id):
                                    kindId2 = id;
                                case Head(id):
                                    kindId2 = id;
                                case Aspect(id):
                                    kindId2 = id;
                                case BossRushStatueUnlock(id):
                                    kindId2 = id;
                            }
                            ii4._itemData = dataItem5.byId.get(kindId2);
                        }
                        tier14 = ii4._itemData.tier1Id.toString();
                        kindId3 = "Survival";
                        if (tier14 != "Survival") {
                            if (ii4._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = ii4.kind;
                                switch (kind7) {
                                    case Weapon(id):
                                        kindId3 = id;
                                    case Active(id):
                                        kindId3 = id;
                                    case Talisman(id):
                                        kindId3 = id;
                                    case BagItem(id):
                                        kindId3 = id;
                                    case __D_Passive:
                                        kindId3 = null;
                                    case Consumable(id):
                                        kindId3 = id;
                                    case PreciousLoot(id):
                                        kindId3 = id;
                                    case Meta(id):
                                        kindId3 = id;
                                    case Perk(id):
                                        kindId3 = id;
                                    case Skin(id):
                                        kindId3 = id;
                                    case Head(id):
                                        kindId3 = id;
                                    case Aspect(id):
                                        kindId3 = id;
                                    case BossRushStatueUnlock(id):
                                        kindId3 = id;
                                }
                                ii4._itemData = dataItem6.byId.get(kindId3);
                            }
                            flag3 = ii4._itemData.tier2Id == Data.TierKind.Survival;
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
        var maxTotalPerk: Int = (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.mutationLimit > -1 ? pr.Game.ME.data.cgData.mutationLimit : Std.int(cast Const.value0("MaxPerks")));
        var maxPerkHere: Int = (Std.is(this.source, en.inter.npc.PerkMaster) ? (cast this.source : en.inter.npc.PerkMaster).maxPerkHere : 99);
        return (maxTotalPerk < maxPerkHere ? maxTotalPerk : maxPerkHere);
    }

    public function alreadyKnown(k: String): Bool {
        return this.hero.inventory.hasItem(k);
    }

    public function requirementsOk(k: String): Bool {
        var i = Data.item.byId.get(k);
        if (i.commonProps.minPerks != null && this.hero.inventory.countItemGroup(12) < cast(i.commonProps.minPerks, Int)) {
            return false;
        }
        if (cast(i.commonProps.perkInFirstShopOnly, Bool) && this.getMaxPerksHere() != 1 && !this.perkAllowBypass.exists(k)) {
            return false;
        }
        var isUniquePerk: Bool = false;
        var iTags: Array<Data.Item_tags> = i.tags;
        var idx: Int = 0;
        while (idx < iTags.length) {
            var ii: Int = idx;
            idx++;
            var tag: Data.Item_tags = iTags[ii];
            if (tag.tagId == Data.ItemTagKind.UniquePerk) {
                isUniquePerk = true;
                break;
            }
        }
        if (isUniquePerk && this.hero.inventory.hasItem(i.commonProps.item.id.toString())) {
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
        var truelleData: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get("PerkResetCosts"));
        var a: Array<Float> = (truelleData == null ? null : truelleData.value0);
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
        var x: Float = this.fControlLabel.x + this.fControlLabel.outerWidth - this.fCount.outerWidth;
        var y: Float = this.fControlLabel.y - this.fCount.outerHeight - Std.int(this.pixelScale * 10.0);
        fCount.x = x;
        fCount.y = y;
        var customStageWidth: Int = w();
        var coWindowWid: String = "co_windowWid";
        var v02: Null<Float> = Data.gui.byId.get(coWindowWid).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + coWindowWid;
        }
        this.perkMask.width = Std.int(customStageWidth * (cast(v02, Float) * 0.01));
        var height: Int = Std.int(this.pixelScale * 200.0);
        this.perkMask.height = height;
        this.boxScroller.onResize(Std.int(this.pixelScale * 10.0), this.perkMask.height * 0.9);
        var boxScroller2: UIBox = this.boxScroller;
        var boxScroller3: UIBox = this.boxScroller;
        var x2: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.pixelScale) * 2) * 0.5;
        boxScroller2.x = x2;
        boxScroller2.y = this.perkMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.pixelScale;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var x3: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.pixelScale) * 2 >> 1);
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
        var x4: Float = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.pixelScale) * 2 + this.boxScroller.x + Std.int(this.pixelScale * 10.0);
        perkFlow.x = x4;
        this.perkFlow.reflow();
        this.fbMain.verticalSpacing = Std.int(this.pixelScale * 2.0);
        var paddingBottom: Int = Std.int(this.pixelScale * 5.0);
        this.fbMain.getProperties(this.title).paddingBottom = paddingBottom;
        this.title.onResize();
        var line3: HSprite = this.line;
        var n: Int = this.perkMask.width - Std.int(this.pixelScale * 12.0);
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
        var pixelScale2: Float = this.pixelScale;
        line4.scaleY = pixelScale2;
        this.fbMain.reflow();
        var fbMain: FlowBox = this.fbMain;
        var customStageWidth2: Int = w();
        var fbMainBox: UIBox = this.fbMain.box;
        var x5: Float = Std.int(customStageWidth2 - (fbMainBox.wid + Std.int(fbMainBox.padH * fbMainBox.pixelScale) * 2)) >> 1;
        var y2: Float = Std.int(pr.Game.ME.hud.perkStock.localToGlobal(null).y - this.fbMain.outerHeight) * 0.5;
        fbMain.x = x5;
        fbMain.y = y2;
        var gb2: HSprite = this.gb;
        var pixelScale3: Int = Std.int(this.pixelScale);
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
        var scaleX: Float = this.pixelScale * 0.15;
        gb6.scaleX = scaleX;
        var gt2: HSprite = this.gt;
        var scaleX2: Float = this.pixelScale * 0.15;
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
        var pixelScale4: Int = Std.int(this.pixelScale);
        gt6.y = -pixelScale4;
        var selection: h2d.ScaleGrid = this.selection;
        var pixelScale5: Float = this.pixelScale;
        selection.scaleX = pixelScale5;
        selection.scaleY = pixelScale5;
        this.select(this.curPerkId, true);
    }

    public override function update(): Void {
        if (this.controller != null) {
            var isPressedDir: Bool;
            if (this.curPerkId < this.perks.length - 1) {
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var isDownDir: Bool = controller6.isDownDir(GameAction.DOWN);
                isPressedDir = isDownDir && !this.cd.has("moveLock");
            } else {
                isPressedDir = this.controller.isPressedDir(GameAction.DOWN);
            }
            if (isPressedDir) {
                if (!Math.isNaN(this.cpBaseX)) {
                    this.cd.unset("nopeEffect");
                    var fb2: FlowBox = this.perks[this.curPerkId].fb;
                    fb2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curPerkId + 1);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps1.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var isPressedDir2: Bool;
            if (this.curPerkId > 0) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var isDownDir2: Bool = controller8.isDownDir(GameAction.UP);
                isPressedDir2 = isDownDir2 && !this.cd.has("moveLock");
            } else {
                isPressedDir2 = this.controller.isPressedDir(GameAction.UP);
            }
            if (isPressedDir2) {
                if (!Math.isNaN(this.cpBaseX)) {
                    this.cd.unset("nopeEffect");
                    var fb3: FlowBox = this.perks[this.curPerkId].fb;
                    fb3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curPerkId - 1);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps2.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var isDownDir3: Bool = controller10.isDownDir(GameAction.DOWN);
            var flag: Bool;
            if (!isDownDir3) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var isDownDir4: Bool = controller2.isDownDir(GameAction.UP);
                flag = !isDownDir4;
            } else {
                flag = false;
            }
            if (flag) {
                this.cd.unset("fast");
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller11.isPressed(GameAction.UI_PREV);
            if (isPressed) {
                this.goToPrevCategory();
            } else {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var isPressed2: Bool = controller3.isPressed(GameAction.UI_NEXT);
                if (isPressed2) {
                    this.goToNextCategory();
                } else {
                    var controller4: tool.Controller.ControllerAccess = this.controller;
                    var isPressed3: Bool = controller4.isPressed(GameAction.VALIDATE);
                    if (isPressed3) {
                        this.onValidate();
                    } else {
                        var controller5: tool.Controller.ControllerAccess = this.controller;
                        var isPressed4: Bool = controller5.isPressed(GameAction.CANCEL);
                        if (isPressed4) {
                            Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_back, null);

                            this.tw.createMs(this.fCount.alpha, 0.0, 100.0);

                            this.tw.createMs(this.fControlLabel.alpha, 0.0, 100.0);

                            this.tw.createMs(this.fbMain.y, this.fbMain.y - (h()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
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
        if (this.cd.has("nopeEffect")) {
            var fb2: FlowBox = this.perks[this.curPerkId].fb;
            var x: Float = this.cpBaseX + Math.cos(this.ftime / 1.25) * 10.0;
            fb2.x = x;
        }
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = Data.gui.byId.get("co_blinkCursorSpeed").v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
    }
}
