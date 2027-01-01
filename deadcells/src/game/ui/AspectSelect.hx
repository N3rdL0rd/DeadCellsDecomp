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
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;

typedef AspectEntry = {
    var fb: FlowBox;
    var ii: tool.InventItem;
}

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
    public var aspects: Array<AspectEntry>;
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
        this.fbMain.isVertical = true;
        this.fbMain.horizontalAlign = h2d.Flow.FlowAlign.Middle;
        this.title = Assets.makeMedievalText(Lang.t._("Title"), null, this.fbMain, null);
        this.title.text = Lang.t.get("PICK AN ASPECT || Aspect selection prompt", null);
        this.title.textAlign = h2d.Text.Align.MultilineCenter;
        var hSprite: HSprite = Assets.ui.h_get("walterWhite", this.fbMain);
        this.line = hSprite;
        this.line.alpha = 0.2;
        var controls: Array<FullControllerAction> = [
        cast { acts: [14], label: Lang.t._("Valider"), cond: (null : (Void -> Bool)) },
        cast { acts: [16], label: Lang.t._("Retour"), cond: (null : (Void -> Bool)) }];
        super.createControlLabel(controls);
        this.aspectMask = new h2d.Mask(0, 0, this.fbMain);
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.aspectMask.addChild(this.boxScroller);
        var hSprite3: HSprite = Assets.ui.h_get("sliderButtonOff", 0.5, 0.5, this.aspectMask);
        this.sliderScroller = hSprite3;
        this.aspectInter = new h2d.Interactive(0.0, 0.0, this.aspectMask, null);
        var fn: (Void -> Float);
        this.aspectInter.onWheel = function(e: hxd.Event) {
            var centerFactorX: Float;
            var pivot5: h2d.Flow;
            var value: Float;
            var box: UIBox;
            var n: Int;
            var fn2: (Void -> Dynamic);
            var fn3: (Void -> Float);
            var fn4: ((Dynamic) -> Void);
            var fn5: ((Float) -> Void);
            var hSprite: Bool;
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
            if (e.wheelDelta > 0.0 && this.aspectFlow.y > -this.aspectFlow.outerHeight + this.aspectMask.height || e.wheelDelta < 1.0 && this.aspectFlow.y < 0.0) {
                var slider = this.sliderScroller;
                var top = this.boxScroller.y;
                var box = this.boxScroller;
                var extent: Float = box.hei + Std.int(box.padV * box.pixelScale) * 2;
                var position = top + extent * -(this.aspectFlow.y / (this.aspectFlow.outerHeight - this.aspectMask.height));
                slider.y = position;
                if (e.wheelDelta > 0.0) {
                    var f = this.aspectFlow;
                    var step = this.pixelScale * 20.0;
                    var nextY = f.y - Std.int(step);
                    f.y = nextY;
                } else if (e.wheelDelta < 1.0) {
                    var f = this.aspectFlow;
                    var step = this.pixelScale * 20.0;
                    var nextY = f.y + Std.int(step);
                    f.y = nextY;
                }
                if (this.aspectFlow.y > 0.0) {
                    var f = this.aspectFlow;
                    f.y = 0.0;
                }
                if (this.aspectFlow.y < -this.aspectFlow.outerHeight + this.aspectMask.height) {
                    var f = this.aspectFlow;
                    var clampY: Float = -this.aspectFlow.outerHeight + this.aspectMask.height;
                    f.y = clampY;
                }
                var manager = this.tw;
                var from = this.boxScroller.y;
                var bounds = this.boxScroller;
                var base = bounds.hei;
                var padding = bounds.padV * bounds.pixelScale;
                manager.createMs(this.sliderScroller.y, from + (base + Std.int(padding) * 2) * -(this.aspectFlow.y / (this.aspectFlow.outerHeight - this.aspectMask.height)), 200.0);
            }
        };
        this.aspectFlow = new h2d.Flow(this.aspectMask);
        this.aspectFlow.isVertical = true;
        this.selection = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, this.aspectFlow);
        this.aspectFlow.getProperties(this.selection).isAbsolute = true;
        var items: Array<Data.Item> = ([] : Array<Data.Item>);
        for (item in Data.item.all.castArray()) {
            if (item.group == Data.Item_group.Aspect && pr.Game.ME.user.itemMeta.hasUnlockedItem(item.id.toString())) {
                items.push(item);
            }
        }
        var aspectItems: Array<Data.Item> = items;
        aspectItems.sort((a, b) -> Reflect.compare(Lang.t.get(a.name, null), Lang.t.get(b.name, null)));
        this.aspects = ([] : Array<AspectEntry>);
        var lastGroup: Dynamic = null;
        for (p in aspectItems) {
            this.addaspect(tool.InventItem.fromItem(p.id.toString(), null));
        }
        this.aspectFlow.onBeforeReflow = function() {
            this.aspectFlow.verticalSpacing = Std.int(this.pixelScale * 2.0);
            for (p in this.aspects) {
                p.fb.reflow();
            }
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
        this.warning = Assets.makeText(Lang.t._("U34_ASPECT_WARNING || Aspect warning"), 16711680, true, this.fbMain);
        this.curAspectId = 0;
        Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_select, null);
        this.onResize();
        var fbMain3: FlowBox = this.fbMain;
        var customStageHeight: Int = h();
        fbMain3.y -= customStageHeight;
        this.fControlLabel.alpha = 0.0;
        this.tw.createMs(this.fbMain.y, this.fbMain.y + ((h()) : Int), TType.TBurnIn, 150.0).onEnd = function() {
            this.tw.createMs(this.fControlLabel.alpha, 1.0, 100.0);
        };
    }

    public function addaspect(ii: tool.InventItem): Void {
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
        var text: String;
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
        var str2: String;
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
        var fbAspect: FlowBox = FlowBox.createBoxMain(this.aspectFlow, (ii != null ? 5 : 10), 5, 0);
        fbAspect.verticalAlign = h2d.Flow.FlowAlign.Middle;
        fbAspect.box.alpha = 0.2;
        fbAspect.enableInteractive = true;
        fbAspect.interactive.cursor = hxd.Cursor.Button;
        fbAspect.interactive.propagateEvents = true;
        var aspect: AspectEntry = { fb: fbAspect, ii: ii };
        this.aspects.push(aspect);
        fbAspect.interactive.onMove = (e) -> {
        var indexOf: Int = this.aspects.indexOf(aspect, null);
        this.select(indexOf, false, false);
        return;
    };
        fbAspect.interactive.onClick = (e) -> {
        var indexOf: Int = this.aspects.indexOf(aspect, null);
        this.select(indexOf, false, false);
        this.onValidate();
        return;
    };
        if (ii != null) {
            var icon: Icon = Icon.createItemIcon(ii.getKindId(), fbAspect);
            var tName: Text = new Text(fbAspect, true, null);
            var untranslated: String;
            var tier2:String = null;
            var batchNames = false;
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
                    var text:String;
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
                            text = (onlyName13 : LocaleString).add(suffix13);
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
                            text = (onlyName14 : LocaleString).add(suffix14);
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
                            text = (onlyName15 : LocaleString).add(suffix15);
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
                            text = (onlyName16 : LocaleString).add(suffix16);
                        case __D_Passive:
                            text = "";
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
                            text = (onlyName17 : LocaleString).add(suffix17);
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
                            text = (onlyName18 : LocaleString).add(suffix18);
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
                            text = (onlyName19 : LocaleString).add(suffix19);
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
                            text = (onlyName20 : LocaleString).add(suffix20);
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
                            text = (onlyName21 : LocaleString).add(suffix21);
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
                            text = (onlyName22 : LocaleString).add(suffix22);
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
                            text = (onlyName23 : LocaleString).add(suffix23);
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
                            text = (onlyName24 : LocaleString).add(suffix24);
                    }
                    untranslated = langT2.untranslated("{" + text + "@CL}");
                } else {
                    var hasTier:Bool;
                    if (tier2 == null) {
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
                        var tier = ii._itemData.tier1Id.toString();
                        var inner = false;
                        if (ii.hasAffix("Legendary")) {
                            var langT3 = Lang.t;
                            var iiKind6 = ii.kind;
                            var str2:String;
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
                                    str2 = (onlyName25 : LocaleString).add(suffix25);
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
                                    str2 = (onlyName26 : LocaleString).add(suffix26);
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
                                    str2 = (onlyName27 : LocaleString).add(suffix27);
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
                                    str2 = (onlyName28 : LocaleString).add(suffix28);
                                case __D_Passive:
                                    str2 = "";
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
                                    str2 = (onlyName29 : LocaleString).add(suffix29);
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
                                    str2 = (onlyName30 : LocaleString).add(suffix30);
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
                                    str2 = (onlyName31 : LocaleString).add(suffix31);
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
                                    str2 = (onlyName32 : LocaleString).add(suffix32);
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
                                    str2 = (onlyName33 : LocaleString).add(suffix33);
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
                                    str2 = (onlyName34 : LocaleString).add(suffix34);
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
                                    str2 = (onlyName35 : LocaleString).add(suffix35);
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
                                    str2 = (onlyName36 : LocaleString).add(suffix36);
                            }
                            untranslated = langT3.untranslated("{" + str2 + "@LE}");
                        } else {
                            if (ii.hasAffix("Colorless")) {
                                var langT4 = Lang.t;
                                var iiKind7 = ii.kind;
                                var str2:String;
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
                                        str2 = (onlyName37 : LocaleString).add(suffix37);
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
                                        str2 = (onlyName38 : LocaleString).add(suffix38);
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
                                        str2 = (onlyName39 : LocaleString).add(suffix39);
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
                                        str2 = (onlyName40 : LocaleString).add(suffix40);
                                    case __D_Passive:
                                        str2 = "";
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
                                        str2 = (onlyName41 : LocaleString).add(suffix41);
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
                                        str2 = (onlyName42 : LocaleString).add(suffix42);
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
                                        str2 = (onlyName43 : LocaleString).add(suffix43);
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
                                        str2 = (onlyName44 : LocaleString).add(suffix44);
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
                                        str2 = (onlyName45 : LocaleString).add(suffix45);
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
                                        str2 = (onlyName46 : LocaleString).add(suffix46);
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
                                        str2 = (onlyName47 : LocaleString).add(suffix47);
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
                                        str2 = (onlyName48 : LocaleString).add(suffix48);
                                }
                                untranslated = langT4.untranslated("{" + str2 + "@CL}");
                            } else {
                                var flag2: Bool;
                                var flag2:Bool;
                                if (tier == null) {
                                    if (ii._itemData == null) {
                                        var dataItem3 = Data.item;
                                        var iiKind8 = ii.kind;
                                        var text:String;
                                        switch (iiKind8) {
                                            case Weapon(var733):
                                                text = var733;
                                            case Active(var734):
                                                text = var734;
                                            case Talisman(var735):
                                                text = var735;
                                            case BagItem(var736):
                                                text = var736;
                                            case __D_Passive:
                                                text = null;
                                            case Consumable(var738):
                                                text = var738;
                                            case PreciousLoot(var739):
                                                text = var739;
                                            case Meta(var740):
                                                text = var740;
                                            case Perk(var741):
                                                text = var741;
                                            case Skin(var742):
                                                text = var742;
                                            case Head(var743):
                                                text = var743;
                                            case Aspect(var744):
                                                text = var744;
                                            case BossRushStatueUnlock(var745):
                                                text = var745;
                                        }
                                        ii._itemData = dataItem3.byId.get(text);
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
                                        var str2:String;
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
                                                str2 = (onlyName49 : LocaleString).add(suffix49);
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
                                                str2 = (onlyName50 : LocaleString).add(suffix50);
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
                                                str2 = (onlyName51 : LocaleString).add(suffix51);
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
                                                str2 = (onlyName52 : LocaleString).add(suffix52);
                                            case __D_Passive:
                                                str2 = "";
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
                                                str2 = (onlyName53 : LocaleString).add(suffix53);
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
                                                str2 = (onlyName54 : LocaleString).add(suffix54);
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
                                                str2 = (onlyName55 : LocaleString).add(suffix55);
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
                                                str2 = (onlyName56 : LocaleString).add(suffix56);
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
                                                str2 = (onlyName57 : LocaleString).add(suffix57);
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
                                                str2 = (onlyName58 : LocaleString).add(suffix58);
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
                                                str2 = (onlyName59 : LocaleString).add(suffix59);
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
                                                str2 = (onlyName60 : LocaleString).add(suffix60);
                                        }
                                        untranslated = langT5.untranslated("{" + str2 + "@BR}");
                                    } else {
                                        if (tier == "Tactic") {
                                            var langT6 = Lang.t;
                                            var iiKind11 = ii.kind;
                                            var str2:String;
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
                                                    str2 = (onlyName61 : LocaleString).add(suffix61);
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
                                                    str2 = (onlyName62 : LocaleString).add(suffix62);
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
                                                    str2 = (onlyName63 : LocaleString).add(suffix63);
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
                                                    str2 = (onlyName64 : LocaleString).add(suffix64);
                                                case __D_Passive:
                                                    str2 = "";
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
                                                    str2 = (onlyName65 : LocaleString).add(suffix65);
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
                                                    str2 = (onlyName66 : LocaleString).add(suffix66);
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
                                                    str2 = (onlyName67 : LocaleString).add(suffix67);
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
                                                    str2 = (onlyName68 : LocaleString).add(suffix68);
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
                                                    str2 = (onlyName69 : LocaleString).add(suffix69);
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
                                                    str2 = (onlyName70 : LocaleString).add(suffix70);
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
                                                    str2 = (onlyName71 : LocaleString).add(suffix71);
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
                                                    str2 = (onlyName72 : LocaleString).add(suffix72);
                                            }
                                            untranslated = langT6.untranslated("{" + str2 + "@TA}");
                                        } else {
                                            if (tier == "Survival") {
                                                var langT7 = Lang.t;
                                                var iiKind12 = ii.kind;
                                                var str2:String;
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
                                                        str2 = (onlyName73 : LocaleString).add(suffix73);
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
                                                        str2 = (onlyName74 : LocaleString).add(suffix74);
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
                                                        str2 = (onlyName75 : LocaleString).add(suffix75);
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
                                                        str2 = (onlyName76 : LocaleString).add(suffix76);
                                                    case __D_Passive:
                                                        str2 = "";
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
                                                        str2 = (onlyName77 : LocaleString).add(suffix77);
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
                                                        str2 = (onlyName78 : LocaleString).add(suffix78);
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
                                                        str2 = (onlyName79 : LocaleString).add(suffix79);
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
                                                        str2 = (onlyName80 : LocaleString).add(suffix80);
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
                                                        str2 = (onlyName81 : LocaleString).add(suffix81);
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
                                                        str2 = (onlyName82 : LocaleString).add(suffix82);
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
                                                        str2 = (onlyName83 : LocaleString).add(suffix83);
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
                                                        str2 = (onlyName84 : LocaleString).add(suffix84);
                                                }
                                                untranslated = langT7.untranslated("{" + str2 + "@SU}");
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
                            var text:String;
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
                                    text = (onlyName97 : LocaleString).add(suffix97);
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
                                    text = (onlyName98 : LocaleString).add(suffix98);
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
                                    text = (onlyName99 : LocaleString).add(suffix99);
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
                                    text = (onlyName100 : LocaleString).add(suffix100);
                                case __D_Passive:
                                    text = "";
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
                                    text = (onlyName101 : LocaleString).add(suffix101);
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
                                    text = (onlyName102 : LocaleString).add(suffix102);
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
                                    text = (onlyName103 : LocaleString).add(suffix103);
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
                                    text = (onlyName104 : LocaleString).add(suffix104);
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
                                    text = (onlyName105 : LocaleString).add(suffix105);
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
                                    text = (onlyName106 : LocaleString).add(suffix106);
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
                                    text = (onlyName107 : LocaleString).add(suffix107);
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
                                    text = (onlyName108 : LocaleString).add(suffix108);
                            }
                            untranslated = langT8.untranslated("{" + text + "@BR}");
                        } else {
                            if (tier2 == "Tactic") {
                                var langT9 = Lang.t;
                                var iiKind15 = ii.kind;
                                var text:String;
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
                                        text = (onlyName109 : LocaleString).add(suffix109);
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
                                        text = (onlyName110 : LocaleString).add(suffix110);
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
                                        text = (onlyName111 : LocaleString).add(suffix111);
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
                                        text = (onlyName112 : LocaleString).add(suffix112);
                                    case __D_Passive:
                                        text = "";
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
                                        text = (onlyName113 : LocaleString).add(suffix113);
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
                                        text = (onlyName114 : LocaleString).add(suffix114);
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
                                        text = (onlyName115 : LocaleString).add(suffix115);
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
                                        text = (onlyName116 : LocaleString).add(suffix116);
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
                                        text = (onlyName117 : LocaleString).add(suffix117);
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
                                        text = (onlyName118 : LocaleString).add(suffix118);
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
                                        text = (onlyName119 : LocaleString).add(suffix119);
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
                                        text = (onlyName120 : LocaleString).add(suffix120);
                                }
                                untranslated = langT9.untranslated("{" + text + "@TA}");
                            } else {
                                if (tier2 == "Survival") {
                                    var langT10 = Lang.t;
                                    var iiKind16 = ii.kind;
                                    var text:String;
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
                                            text = (onlyName121 : LocaleString).add(suffix121);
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
                                            text = (onlyName122 : LocaleString).add(suffix122);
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
                                            text = (onlyName123 : LocaleString).add(suffix123);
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
                                            text = (onlyName124 : LocaleString).add(suffix124);
                                        case __D_Passive:
                                            text = "";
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
                                            text = (onlyName125 : LocaleString).add(suffix125);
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
                                            text = (onlyName126 : LocaleString).add(suffix126);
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
                                            text = (onlyName127 : LocaleString).add(suffix127);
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
                                            text = (onlyName128 : LocaleString).add(suffix128);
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
                                            text = (onlyName129 : LocaleString).add(suffix129);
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
                                            text = (onlyName130 : LocaleString).add(suffix130);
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
                                            text = (onlyName131 : LocaleString).add(suffix131);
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
                                            text = (onlyName132 : LocaleString).add(suffix132);
                                    }
                                    untranslated = langT10.untranslated("{" + text + "@SU}");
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
            var tDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, true, fbAspect);
            var subIcon: HSprite = Assets.ui.h_get("unlocked");
            fbAspect.addChild(subIcon);
            fbAspect.getProperties(subIcon).isAbsolute = true;
            fbAspect.onBeforeReflow = () -> {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup: LibGroup;
        var sprite: HSprite;
        var pixelScale: Float = this.pixelScale;
        subIcon.scaleX = pixelScale;
        subIcon.scaleY = pixelScale;
        var pixelScale2: Float = this.pixelScale;
        icon.scaleX = pixelScale2;
        icon.scaleY = pixelScale2;
        tName.onResize();
        var n: Int = Std.int(this.pixelScale * 3.0);
        fbAspect.horizontalSpacing = n;
        var diff: Int = Std.int(this.aspectMask.width - this.aspectFlow.x);
        var maxWidth: Null<Int> = fbAspect.maxWidth = diff;
        fbAspect.minWidth = maxWidth;
        var minWidth: Int = Std.int(0.3 * cast(fbAspect.minWidth, Int));
        fbAspect.getProperties(tName).minWidth = minWidth;
        var maxWidthWanted: Int = Std.int(0.62 * cast(fbAspect.minWidth, Int));
        tDesc.maxWidthWanted = maxWidthWanted;
        tDesc.onResize();
        tDesc.onResize();
        if (this.isEquipped(ii.getKindId())) {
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
                                        subIcon.setCenterRatio(subIcon.lib.defaultCenterX, subIcon.lib.defaultCenterY);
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
            icon.alpha = tName.alpha = tDesc.alpha = 1.0;
            subIcon.visible = false;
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
            Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_click1, 0.5);
        }
        this.tw.completeAll();
        this.selection.tile = Assets.ui.getTile("boxSelect");
        var selection3: h2d.ScaleGrid = this.selection;
        var x: Float = this.aspects[this.curAspectId].fb.x - Std.int(this.pixelScale * 2.0);
        var y: Float = this.aspects[this.curAspectId].fb.y - Std.int(this.pixelScale * 2.0);
        selection3.x = x;
        selection3.y = y;
        var selection4: h2d.ScaleGrid = this.selection;
        var fbBox: UIBox = this.aspects[this.curAspectId].fb.box;
        var n: Int = fbBox.wid + Std.int(fbBox.padH * fbBox.pixelScale) * 2;
        var n2: Int = Std.int(this.pixelScale * 4.0);
        var spanpixelScale:Float = (n + n2);
        var pixelScale:Float = this.pixelScale;
        selection4.width = Std.int(spanpixelScale / pixelScale);
        var selection2: h2d.ScaleGrid = this.selection;
        var fbBox2: UIBox = this.aspects[this.curAspectId].fb.box;
        var n3: Int = fbBox2.hei + Std.int(fbBox2.padV * fbBox2.pixelScale) * 2;
        var n4: Int = Std.int(this.pixelScale * 5.0);
        var spanpixelScale2:Float = (n3 + n4);
        var pixelScale2:Float = this.pixelScale;
        selection2.height = Std.int(spanpixelScale2 / pixelScale2);
        var newY: Float = this.aspectFlow.y;
        if (scroll) {
            var value: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox3: UIBox = this.aspects[this.curAspectId].fb.box;
            var value2: Float = value + (fbBox3.hei + Std.int(fbBox3.padV * fbBox3.pixelScale) * 2);
            if (this.aspectMask.height * 0.75 < value2 && -(this.aspectFlow.outerHeight - this.aspectMask.height) < newY) {
                var fbY: Float = this.aspects[this.curAspectId].fb.y;
                var fbBox4: UIBox = this.aspects[this.curAspectId].fb.box;
                newY = -(fbY + (fbBox4.hei + Std.int(fbBox4.padV * fbBox4.pixelScale) * 2) - this.aspectMask.height * 0.75);
            } else {
                var value3: Float = newY + this.aspects[this.curAspectId].fb.y;
                if (value3 < this.aspectMask.height * 0.15 && newY < 0.0) {
                    newY = -(this.aspects[this.curAspectId].fb.y - this.aspectMask.height * 0.15);
                }
            }
            if (newY < -(this.aspectFlow.outerHeight - this.aspectMask.height)) {
                newY = -(this.aspectFlow.outerHeight - this.aspectMask.height);
            }
            if (newY > 0.0) {
                newY = 0.0;
            }
            if (instant) {
                var aspectFlow: h2d.Flow;
                aspectFlow = this.aspectFlow;
                aspectFlow.y = newY;
            } else {
                var tw2: Tweenie = this.tw;
                var v02: Null<Float>;
                var guits_speedCursor = "ts_speedCursor";
                v02 = Data.gui.byId.get(guits_speedCursor).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                }

                tw2.createS(this.aspectFlow.y, newY, TType.TEaseOut, cast(v02, Float));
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
            var value4: Float = newY + this.aspectFlow.outerHeight;
            var value5: Float = (this.aspectMask.height < value4 ? 1.0 : 0.0);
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
            var value6: Float = newY + this.aspects[this.curAspectId].fb.y;
            var fbBox5: UIBox = this.aspects[this.curAspectId].fb.box;
            var value7: Float = value6 + (fbBox5.hei + Std.int(fbBox5.padV * fbBox5.pixelScale) * 2);
            if (this.aspectMask.height < value7 && -(this.aspectFlow.outerHeight - this.aspectMask.height) < newY) {
                var fbY2: Float = this.aspects[this.curAspectId].fb.y;
                var fbBox6: UIBox = this.aspects[this.curAspectId].fb.box;
                newY = -(fbY2 + (fbBox6.hei + Std.int(fbBox6.padV * fbBox6.pixelScale) * 2) - this.aspectMask.height);
                var tw5: Tweenie = this.tw;
                var v05: Null<Float>;
                var guits_speedCursor = "ts_speedCursor";
                v05 = Data.gui.byId.get(guits_speedCursor).v0;
                if (v05 == null) {
                    throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                }

                tw5.createS(this.aspectFlow.y, newY, TType.TEaseOut, cast(v05, Float));
            } else {
                var value8: Float = newY + this.aspects[this.curAspectId].fb.y;
                if (value8 < 0.0 && newY < 0.0) {
                    newY = -this.aspects[this.curAspectId].fb.y;
                    var tw6: Tweenie = this.tw;
                    var v06: Null<Float>;
                    var guits_speedCursor = "ts_speedCursor";
                    v06 = Data.gui.byId.get(guits_speedCursor).v0;
                    if (v06 == null) {
                        throw "Castle - GUI : there is no float value for " + guits_speedCursor;
                    }

                    tw6.createS(this.aspectFlow.y, newY, TType.TEaseOut, cast(v06, Float));
                }
            }
        }
        var tw7: Tweenie = this.tw;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller: UIBox = this.boxScroller;
        var hei: Int = boxScroller.hei;
        var value9: Float = boxScroller.padV * boxScroller.pixelScale;

        tw7.createMs(this.sliderScroller.y, boxScrollerY + (hei + Std.int(value9) * 2) * -(newY / (this.aspectFlow.outerHeight - this.aspectMask.height)), 200.0);
    }

    public function onValidate(): Void {
        if (this.selectedAspectId == this.curAspectId) {
            this.resetAspects();
        } else {
            this.onChoose();
        }
    }

    public function resetAspects(): Void {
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
            if (item.getItemData().group == Data.Item_group.Aspect) {
                Icon.createItemIcon(item.getKindId(), me.aspectStock);
            }
        }
        me.updateLifeSize(null);
        this.title.text = Lang.t.get("PICK AN ASPECT || Aspect selection prompt", null);
    }

    public function onChoose(): Void {
        this.hero.inventory.removeAllAspects();
        this.hero.onEquipedItemsChange(true);
        this.hero.applyItemPickEffect(this.source, this.aspects[this.curAspectId].ii);
        this.selectedAspectId = this.curAspectId;
        var pt: h2d.col.Point = this.aspects[this.curAspectId].fb.localToGlobal(null);
        HUD.ME.onItemPick(this.aspects[this.curAspectId].ii, pt.x + Std.int(this.pixelScale * 12.0), pt.y + Std.int(this.pixelScale * 12.0));
        this.hero.updateLifeBar();
        this.aspectFlow.reflow();
        this.select(this.curAspectId);
        this.title.text = Lang.t.get("PICK AN ASPECT || Aspect selection prompt", null);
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
        var customStageWidth: Int = w();
        var v02: Null<Float> = Data.gui.byId.get("co_windowWid").v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        this.aspectMask.width = Std.int(customStageWidth * (cast(v02, Float) * 0.01));
        var height: Int = Std.int(this.pixelScale * 180.0);
        this.aspectMask.height = height;
        this.boxScroller.onResize(Std.int(this.pixelScale * 10.0), this.aspectMask.height * 0.9);
        var boxScroller2: ui.UIBox = this.boxScroller;
        var boxScroller3: ui.UIBox = this.boxScroller;
        var x: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.pixelScale) * 2) * 0.5;
        boxScroller2.x = x;
        boxScroller2.y = this.aspectMask.height * 0.05;
        var sliderScroller2: libs.heaps.slib.HSprite = this.sliderScroller;
        var pixelScale: Float = this.pixelScale;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: libs.heaps.slib.HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: ui.UIBox = this.boxScroller;
        var x2: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.pixelScale) * 2 >> 1);
        sliderScroller3.x = x2;
        sliderScroller3.y = this.boxScroller.y;
        var aspectMaskWidth: Int = this.aspectMask.width;
        this.aspectInter.width = aspectMaskWidth;
        var aspectMaskHeight: Int = this.aspectMask.height;
        this.aspectInter.height = aspectMaskHeight;
        var aspectFlow: h2d.Flow = this.aspectFlow;
        var boxScroller5: ui.UIBox = this.boxScroller;
        var x3: Float = boxScroller5.wid + Std.int(boxScroller5.padH * boxScroller5.pixelScale) * 2 + this.boxScroller.x + Std.int(this.pixelScale * 10.0);
        aspectFlow.x = x3;
        this.aspectFlow.reflow();
        this.fbMain.verticalSpacing = Std.int(this.pixelScale * 2.0);
        var paddingBottom: Int = Std.int(this.pixelScale * 5.0);
        this.fbMain.getProperties(this.title).paddingBottom = paddingBottom;
        this.title.onResize();
        this.warning.onResize();
        var line3: libs.heaps.slib.HSprite = this.line;
        var n: Int = this.aspectMask.width - Std.int(this.pixelScale * 12.0);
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
                var pivot3: libs.heaps.slib.SpritePivot = line2.pivot;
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
                var pivot5: libs.heaps.slib.SpritePivot = line2.pivot;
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
        var pixelScale2: Float = this.pixelScale;
        line4.scaleY = pixelScale2;
        this.fbMain.reflow();
        var fbMain: ui.FlowBox = this.fbMain;
        var customStageWidth2: Int = w();
        var fbMainBox: ui.UIBox = this.fbMain.box;
        var x4: Float = Std.int(customStageWidth2 - (fbMainBox.wid + Std.int(fbMainBox.padH * fbMainBox.pixelScale) * 2)) >> 1;
        var y: Float = Std.int(pr.Game.ME.hud.perkStock.localToGlobal(null).y - this.fbMain.outerHeight) * 0.5;
        fbMain.x = x4;
        fbMain.y = y;
        var gb2: libs.heaps.slib.HSprite = this.gb;
        var pixelScale3: Int = Std.int(this.pixelScale);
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
                var pivot7: libs.heaps.slib.SpritePivot = gb5.pivot;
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
                var pivot9: libs.heaps.slib.SpritePivot = gb5.pivot;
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
        var scaleX: Float = this.pixelScale * 0.15;
        gb6.scaleX = scaleX;
        var gt2: libs.heaps.slib.HSprite = this.gt;
        var scaleX2: Float = this.pixelScale * 0.15;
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
                var pivot11: libs.heaps.slib.SpritePivot = gt4.pivot;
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
                var pivot13: libs.heaps.slib.SpritePivot = gt4.pivot;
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
        var pixelScale4: Int = Std.int(this.pixelScale);
        gt6.y = -pixelScale4;
        var selection: h2d.ScaleGrid = this.selection;
        var pixelScale5: Float = this.pixelScale;
        selection.scaleX = pixelScale5;
        selection.scaleY = pixelScale5;
        this.select(this.curAspectId, true);
    }

    public override function update(): Void {
        if (this.controller != null) {
            var isPressedDir: Bool;
            if (this.curAspectId < this.aspects.length - 1) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var isDownDir: Bool = controller4.isDownDir(GameAction.DOWN);
                isPressedDir = isDownDir && !this.cd.has("moveLock");
            } else {
                isPressedDir = this.controller.isPressedDir(GameAction.DOWN);
            }
            if (isPressedDir) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var fb2: FlowBox = this.aspects[this.curAspectId].fb;
                    fb2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId + 1);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps1.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var isPressedDir2: Bool;
            if (this.curAspectId > 0) {
                var controller6: tool.Controller.ControllerAccess = this.controller;
                var isDownDir2: Bool = controller6.isDownDir(GameAction.UP);
                isPressedDir2 = isDownDir2 && !this.cd.has("moveLock");
            } else {
                isPressedDir2 = this.controller.isPressedDir(GameAction.UP);
            }
            if (isPressedDir2) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var fb3: FlowBox = this.aspects[this.curAspectId].fb;
                    fb3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.select(this.curAspectId - 1);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps2.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var isDownDir3: Bool = controller8.isDownDir(GameAction.DOWN);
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
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller9.isPressed(GameAction.VALIDATE);
            if (isPressed) {
                this.onValidate();
            } else {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var isPressed2: Bool = controller3.isPressed(GameAction.CANCEL);
                if (isPressed2) {
                    Audio.ME.playUIEvent(hxd.Res.sfx.ui.menu_back, null);
                    if (Std.is(this.source, en.inter.npc.AspectMaster)) {
                        (cast this.source : en.inter.npc.AspectMaster).selectedAspectId = this.selectedAspectId;
                    }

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

    public override function postUpdate(): Void {
        super.postUpdate();
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = Data.gui.byId.get("co_blinkCursorSpeed").v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
    }
}
