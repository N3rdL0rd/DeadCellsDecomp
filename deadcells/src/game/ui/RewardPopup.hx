// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.ControlLabel;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;

class RewardPopup extends Process {
    public var item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var blackBG: HSprite;
    public var wrapper: h2d.Object<Dynamic>;
    public var box: UIBox;
    public var title: Text;
    public var skinText: Text;
    public var fItem: h2d.Flow;
    public var clYes: ControlLabel;
    public var topLine: HSprite;
    public var botLine: HSprite;
    public var fxSb: h2d.SpriteBatch;
    public var fxPool: ParticlePool;
    public var controller: tool.Controller.ControllerAccess;
    public var onValidate: (Void -> Void);

    public function new(item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }, onValidate: (Void -> Void), isMetaItem: Bool = false) {
        super(Main.ME);
        this.item = item;
        this.onValidate = onValidate;
        var ii: tool.InventItem = tool.InventItem.fromItem(item.id, null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("RewardPopup", true);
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
        var var33: Null<Float> = 1.0;
        if (var33 == null) {
            var33 = 1.0;
        }
        var var35: Int = Std.int(cast(var33, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (var35 >> 16 & 255) / 255.0;
        blackBGColor.y = (var35 >> 8 & 255) / 255.0;
        blackBGColor.z = (var35 & 255) / 255.0;
        blackBGColor.w = (var35 >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.5;
        this.wrapper = new h2d.Object<Dynamic>(this.root);
        this.root.addChildAt(this.wrapper, 1);
        this.box = UIBox.drawBoxValidation(0.0, 0.0, 6, 6, false, true);
        this.wrapper.addChild(this.box);
        if (isMetaItem) {
            this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "NEW_META_ITEM_UNLOCKED", null), null, this.wrapper, null);
        } else {
            this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "NOUVEL OBJET DÉBLOQUÉ !", null), null, this.wrapper, null);
        }
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.topLine = hSprite2;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        this.topLine.alpha = cast(v02, Float);
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        var hSprite3: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.botLine = hSprite3;
        var v03: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        this.botLine.alpha = cast(v03, Float);
        this.fItem = new h2d.Flow(this.wrapper);
        this.fItem.set_verticalAlign(h2d.FlowAlign.Top);
        var icon: Skill = new Skill(null, this.fItem, false);
        icon.useItem(tool.InventItem.fromItem(item.id, null));
        var fText: h2d.Flow = new h2d.Flow(this.fItem);
        fText.set_isVertical(true);
        var textItem: Text = Assets.makeText(Lang.t.get(item.name, null), null, true, fText);
        var textDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, false, fText);
        fText.onBeforeReflow = () -> {
        var var17: Int = Std.int(this.box.wid * 0.85);
        var var20: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 2);
        var var24: Int = var17 - Std.int(icon.get_pixelScale() * var20);
        var fItemHorizontalSpacing: Int = this.fItem.horizontalSpacing;
        textItem.maxWidthWanted = var24 - fItemHorizontalSpacing;
        textItem.onResize();
        var var35: Int = Std.int(this.box.wid * 0.85);
        var var42: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 2);
        var var48: Int = var35 - Std.int(icon.get_pixelScale() * var42);
        var fItemHorizontalSpacing2: Int = this.fItem.horizontalSpacing;
        textDesc.maxWidthWanted = var48 - fItemHorizontalSpacing2;
        textDesc.onResize();
        var var61: Int = Std.int(this.get_pixelScale() * 3.0);
        fText.set_verticalSpacing(var61);
        return;
    };
        this.fItem.onBeforeReflow = () -> {
        var var16: h2d.FlowAlign;
        this.fItem.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        icon.onResize();
        fText.reflow();
        var fItem2: h2d.Flow = this.fItem;
        var outerHeight: Int = fText.get_outerHeight();
        var var11: Int = Skill.ICONBG_SIZE;
        var var13: Int = (icon.mainBg == null ? 0 : 2);
        if (Std.int(icon.get_pixelScale() * (var11 + var13)) < outerHeight) {
            var16 = h2d.FlowAlign.Top;
        } else {
            var16 = h2d.FlowAlign.Middle;
        }
        fItem2.set_verticalAlign(var16);
        return;
    };
        if (item.group == 13) {
            this.skinText = Assets.makeText(GetText.inlineL113(Lang.t, "Vous pourrez vous équiper de cette tenue auprès du Tailleur, dans la salle des fioles.", null), null, true, this.wrapper);
            this.skinText.set_textColor(cast(Text.COLORS.get("MI"), Int));
        }
        if (item.id == "BankUnlock") {
            this.skinText = Assets.makeText(GetText.inlineL113(Lang.t, "U28_BANK_UNLOCK_DESC_ADD", null), null, true, this.wrapper);
            this.skinText.set_textColor(cast(Text.COLORS.get("MI"), Int));
        }
        this.clYes = new ControlLabel([14], GetText.inlineL113(Lang.t, "Valider", null), null, null, null, null);
        this.clYes.set_enableInteractive(true);
        this.clYes.interactive.set_cursor(hxd.Cursor.Button);
        this.clYes.interactive.onClick = (this_) -> {
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        onValidate();
        this.destroyed = true;
        return;
    };
        this.wrapper.addChild(this.clYes);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new h2d.SpriteBatch(assetsFx2.pages[0], null);
        this.root.addChildAt(this.fxSb, 10);
        this.fxSb.blendMode = h2d.BlendMode.Add;
        this.fxSb.hasRotationScale = true;
        this.fxSb.smooth = false;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxPool = new ParticlePool(assetsFx.pages[0], 2048, 30);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/jingle_unlock_collector2.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.onResize();
        this.delayer.addS(null, () -> {
        var x2: Float = this.root.globalToLocal(icon.localToGlobal(null)).x;
        var var7: Int = Skill.ICONBG_SIZE;
        var var9: Int = (icon.mainBg == null ? 0 : 2);
        var var14: Float = x2 + (Std.int(icon.get_pixelScale() * (var7 + var9)) >> 1);
        var y2: Float = this.root.globalToLocal(icon.localToGlobal(null)).y;
        var var65: Int = Skill.ICONBG_SIZE;
        var var68: Int = (icon.mainBg == null ? 0 : 12);
        var var18: Float = y2 + (Std.int(icon.get_pixelScale() * (var65 + var68)) >> 1);
        var var76: Int = 0;
        var var79: Int = 50 + Std.random(11);
        while (var76 < var79) {
            var76++;
            var tileRandom: h2d.Tile = Assets.fx.getTileRandom("fxDotLarge", 0.0, 0.0, null, null);
            var var80: RewardPopup = this;
            var pixelScale: (Void -> Float) = var80.get_pixelScale;
            var pixelScale2: Float = var80.get_pixelScale();
            var var84: Float = Math.random() * (pixelScale2 * 10.0);
            var var90: Float = var14 + var84 * (Std.random(2) * 2 - 1);
            var var91: RewardPopup = this;
            var pixelScale3: (Void -> Float) = var91.get_pixelScale;
            var pixelScale4: Float = var91.get_pixelScale();
            var var96: Float = Math.random() * (pixelScale4 * 10.0);
            var var35: Float = Std.random(2) * 2 - 1;
            var fxPool2: ParticlePool = this.fxPool;
            var fxSb2: h2d.SpriteBatch = this.fxSb;
            var fxTile: tool.FxTileCache.FxTile = new tool.FxTileCache.FxTile(null, tileRandom);
            var alloc2: HParticle = fxPool2.alloc(fxSb2, fxTile, var90, var18 + var96 * var35, false, null, null);
            var var111: Float = 2.0 + Math.random() * 4.0;
            var y3: Float = alloc2.y;
            var var113: Float = var18 - alloc2.y;
            var x3: Float = alloc2.x;
            var var115: Float = Math.atan2(var113, var14 - alloc2.x);
            var var116: Float = Math.cos(var115);
            alloc2.dx = -var116 * var111;
            var var119: Float = Math.sin(var115);
            alloc2.dy = -var119 * var111;
            alloc2.setFadeS(0.3 + Math.random() * 0.10000000000000003, 0.0, 0.2 + Math.random() * 0.09999999999999998);
            var var135: Float = Math.random() * 0.020000000000000018;
            alloc2.frictX = alloc2.frictY = 0.97 + var135;
            alloc2.set_lifeS(0.4 + Math.random() * 0.4);
            var var143: RewardPopup = this;
            var pixelScale5: (Void -> Float) = var143.get_pixelScale;
            var pixelScale6: Float = var143.get_pixelScale();
            var var150: Float = 1.0 + Math.random() * 3.0;
            alloc2.scaleX = alloc2.scaleY = pixelScale6 * var150;
            alloc2.scaleMul = 0.96 + Math.random() * 0.020000000000000018;
            alloc2.colorAnimS(12701214, 13391904, 0.3 + Math.random() * 0.3);
            alloc2.gy = Math.random() * 0.2;
        }
        var tileRandom2: h2d.Tile = Assets.fx.getTileRandom("circleReward", 0.0, 0.0, null, null);
        var alloc3: HParticle = this.fxPool.alloc(this.fxSb, new tool.FxTileCache.FxTile(null, tileRandom2), var14, var18, false, null, null);
        alloc3.a = 0.5;
        alloc3.ds = 0.15;
        alloc3.dsFrict = 0.96;
        alloc3.set_lifeS(0.5);
        alloc3.setFadeS(0.3 + Math.random() * 0.10000000000000003, 0.0, 0.2 + Math.random() * 0.09999999999999998);
        return;
    }, 0.25);
    }

    public override function onResize(): Void {
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        var var41: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var41 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var41 = hxd.Window.getInstance().get_width();
        }
        blackBG2.posChanged = true;
        blackBG2.scaleX = var41;
        var blackBG3: HSprite = this.blackBG;
        var var47: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var47 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var47 = hxd.Window.getInstance().get_height();
        }
        blackBG3.posChanged = true;
        blackBG3.scaleY = var47;
        var box2: UIBox = this.box;
        var var55: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var55 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var55 = hxd.Window.getInstance().get_width();
        }
        var var58: Float = var55 * 0.4;
        var var59: Int = Std.int(var58);
        var var63: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var63 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var63 = hxd.Window.getInstance().get_height();
        }
        box2.onResize(var59, Std.int(var63 * 0.4));
        this.title.onResize();
        var title3: Text = this.title;
        var boxWid: Int = this.box.wid;
        var title2: Text = this.title;
        var var18: Int = Std.int(title2.get_textWidth() * title2.scaleX);
        title3.posChanged = true;
        title3.x = boxWid - var18 >> 1;
        title3.posChanged = true;
        title3.y = 0.0;
        var topLine2: HSprite = this.topLine;
        var boxWid2: Int = this.box.wid;
        var var87: Int = Std.int(this.get_pixelScale() * 6.0);
        topLine2.posChanged = true;
        topLine2.scaleX = boxWid2 - var87;
        var topLine3: HSprite = this.topLine;
        var pixelScale: Int = Std.int(this.get_pixelScale());
        topLine3.posChanged = true;
        topLine3.scaleY = pixelScale;
        var topLine4: HSprite = this.topLine;
        var var103: Float = Std.int(this.get_pixelScale() * 3.0);
        var titleY: Float = this.title.y;
        var title4: Text = this.title;
        var var115: Float = titleY + Std.int(title4.get_textHeight() * title4.scaleY) + Std.int(this.get_pixelScale() * 3.0);
        topLine4.posChanged = true;
        topLine4.x = var103;
        topLine4.posChanged = true;
        topLine4.y = var115;
        this.fItem.reflow();
        if (this.item.group != 13 && this.item.id != "BankUnlock") {
            var fItem3: h2d.Flow = this.fItem;
            var var187: Float = this.box.wid - this.fItem.get_outerWidth() >> 1;
            var var192: Int = this.box.hei - this.fItem.get_outerHeight();
            fItem3.posChanged = true;
            fItem3.x = var187;
            fItem3.posChanged = true;
            fItem3.y = var192 >> 1;
        } else {
            var fItem2: h2d.Flow = this.fItem;
            var var128: Float = this.box.wid - this.fItem.get_outerWidth() >> 1;
            var var134: Int = Std.int(this.box.hei * 0.33);
            var var138: Int = this.fItem.get_outerHeight() >> 1;
            fItem2.posChanged = true;
            fItem2.x = var128;
            fItem2.posChanged = true;
            fItem2.y = var134 - var138;
            var skinText3: Text = this.skinText;
            skinText3.maxWidthWanted = Std.int(this.box.wid * 0.85);
            skinText3.onResize();
            var skinText4: Text = this.skinText;
            var boxWid3: Int = this.box.wid;
            var skinText5: Text = this.skinText;
            var var163: Float = boxWid3 - Std.int(skinText5.get_textWidth() * skinText5.scaleX) >> 1;
            var var169: Int = Std.int(this.box.hei * 0.66);
            var skinText2: Text = this.skinText;
            var var174: Int = Std.int(skinText2.get_textHeight() * skinText2.scaleY) >> 1;
            skinText4.posChanged = true;
            skinText4.x = var163;
            skinText4.posChanged = true;
            skinText4.y = var169 - var174;
        }
        this.clYes.reflow();
        var clYes2: ControlLabel = this.clYes;
        var var205: Float = this.box.wid - this.clYes.get_outerWidth() >> 1;
        var boxHei: Int = this.box.hei;
        var outerHeight: Int = this.clYes.get_outerHeight();
        clYes2.posChanged = true;
        clYes2.x = var205;
        clYes2.posChanged = true;
        clYes2.y = boxHei - outerHeight;
        var botLine2: HSprite = this.botLine;
        var boxWid4: Int = this.box.wid;
        var var221: Int = Std.int(this.get_pixelScale() * 6.0);
        botLine2.posChanged = true;
        botLine2.scaleX = boxWid4 - var221;
        var botLine3: HSprite = this.botLine;
        var pixelScale2: Int = Std.int(this.get_pixelScale());
        botLine3.posChanged = true;
        botLine3.scaleY = pixelScale2;
        var botLine4: HSprite = this.botLine;
        var var237: Float = Std.int(this.get_pixelScale() * 3.0);
        var var246: Float = this.clYes.y - Std.int(this.get_pixelScale() * 4.0);
        botLine4.posChanged = true;
        botLine4.x = var237;
        botLine4.posChanged = true;
        botLine4.y = var246;
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var var253: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var253 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var253 = hxd.Window.getInstance().get_width();
        }
        var box4: UIBox = this.box;
        var var268: Float = var253 - (box4.wid + Std.int(box4.padH * box4.get_pixelScale()) * 2) >> 1;
        var var273: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var273 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var273 = hxd.Window.getInstance().get_height();
        }
        var box3: UIBox = this.box;
        var var285: Int = var273 - (box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2) >> 1;
        wrapper2.posChanged = true;
        wrapper2.x = var268;
        wrapper2.posChanged = true;
        wrapper2.y = var285;
    }

    public override function onDispose(): Void {
        super.onDispose();
        var blackBG2: HSprite = this.blackBG;
        if (blackBG2 != null && blackBG2.parent != null) {
            blackBG2.parent.removeChild(blackBG2);
        }
        this.wrapper.removeChildren();
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        if (wrapper2 != null && wrapper2.parent != null) {
            wrapper2.parent.removeChild(wrapper2);
        }
        var clYes2: ControlLabel = this.clYes;
        if (clYes2 != null && clYes2.parent != null) {
            clYes2.parent.removeChild(clYes2);
        }
        this.controller.dispose();
        this.controller = null;
        this.fxPool.dispose();
        this.fxPool = null;
    }

    public override function update(): Void {
        super.update();
        this.fxPool.update(this.tmod * 0.5, null);
        var controller2: tool.Controller.ControllerAccess = this.controller;
        var var88: Bool;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                var var54: Int;
                var54 = parent2.get_bindings().primary[14];
                var var62: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var54 >= 0) {
                    var62 = hxd.Key.isPressed(var54);
                } else {
                    var62 = false;
                }
                var var19: Bool;
                if (!var62) {
                    var var66: Int;
                    var66 = parent2.get_bindings().secondary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var66 >= 0) {
                        var19 = hxd.Key.isPressed(var66);
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = true;
                }
                if (!var19) {
                    var var78: Int;
                    var78 = parent2.get_bindings().third[14];
                    var var21: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var78 >= 0) {
                        var21 = hxd.Key.isPressed(var78);
                    } else {
                        var21 = false;
                    }
                    var88 = var21;
                } else {
                    var88 = true;
                }
            } else {
                var88 = true;
            }
        } else {
            var88 = false;
        }
        if (var88) {
            this.onValidate();
            this.destroyed = true;
        }
    }
}
