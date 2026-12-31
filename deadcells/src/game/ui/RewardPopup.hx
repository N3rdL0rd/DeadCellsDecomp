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
    public var item: Rows.ItemRow2;
    public var blackBG: HSprite;
    public var wrapper: h2d.Object;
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

    public function new(item: Rows.ItemRow2, onValidate: (Void -> Void), isMetaItem: Bool = false) {
        super(Main.ME);
        this.item = item;
        this.onValidate = onValidate;
        var ii: tool.InventItem = tool.InventItem.fromItem(item.id, null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("RewardPopup", true);
        var zzSmooth0: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (zzParent != null) {
            zzParent.addChild(hSprite);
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
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (n >> 16 & 255) / 255.0;
        blackBGColor.y = (n >> 8 & 255) / 255.0;
        blackBGColor.z = (n & 255) / 255.0;
        blackBGColor.w = (n >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.5;
        this.wrapper = new h2d.Object(this.root);
        this.root.addChildAt(this.wrapper, 1);
        this.box = UIBox.drawBoxValidation(0.0, 0.0, 6, 6, false, true);
        this.wrapper.addChild(this.box);
        if (isMetaItem) {
            this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "NEW_META_ITEM_UNLOCKED", null), null, this.wrapper, null);
        } else {
            this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "NOUVEL OBJET DÉBLOQUÉ !", null), null, this.wrapper, null);
        }
        var zzSmooth1: Null<Bool> = null;
        var wrapper2: h2d.Object = this.wrapper;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.topLine = hSprite2;
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.topLine.alpha = cast(v02, Float);
        var zzSmooth2: Null<Bool> = null;
        var wrapper3: h2d.Object = this.wrapper;
        var hSprite3: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.botLine = hSprite3;
        var layoutKey2: String = "co_alphaLine";
        var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey2;
        }
        this.botLine.alpha = cast(v03, Float);
        this.fItem = new h2d.Flow(this.wrapper);
        this.fItem.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        var icon: Skill = new Skill(null, this.fItem, false);
        icon.useItem(tool.InventItem.fromItem(item.id, null));
        var fText: h2d.Flow = new h2d.Flow(this.fItem);
        fText.set_isVertical(true);
        var textItem: Text = Assets.makeText(Lang.t.get(item.name, null), null, true, fText);
        var textDesc: Text = Assets.makeText(ii.getGameplayDesc(null), null, false, fText);
        fText.onBeforeReflow = () -> {
        var n2: Int = Std.int(this.box.wid * 0.85);
        var value2: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 2);
        var n3: Int = n2 - Std.int(value2 * icon.get_pixelScale());
        var fItemHorizontalSpacing: Int = this.fItem.horizontalSpacing;
        var itemWid: Float = n3 - fItemHorizontalSpacing;
        textItem.maxWidthWanted = itemWid;
        textItem.onResize();
        var n: Int = Std.int(this.box.wid * 0.85);
        var value3: Float = Skill.ICONBG_SIZE + (icon.mainBg == null ? 0 : 2);
        var n4: Int = n - Std.int(value3 * icon.get_pixelScale());
        var fItemHorizontalSpacing2: Int = this.fItem.horizontalSpacing;
        var descWid: Float = n4 - fItemHorizontalSpacing2;
        textDesc.maxWidthWanted = descWid;
        textDesc.onResize();
        var n5: Int = Std.int(this.get_pixelScale() * 3.0);
        fText.set_verticalSpacing(n5);
        return;
    };
        this.fItem.onBeforeReflow = () -> {
                this.fItem.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        icon.onResize();
        fText.reflow();
        var fItem: h2d.Flow = this.fItem;
        var outerHeight: Int = fText.get_outerHeight();
        var iconbgSize: Int = Skill.ICONBG_SIZE;
        var n6: Int = (icon.mainBg == null ? 0 : 2);
var iconHei: Float = (iconbgSize + n6) * icon.get_pixelScale();
        fItem.set_verticalAlign(Std.int(iconHei) < outerHeight ? h2d.Flow.FlowAlign.Top : h2d.Flow.FlowAlign.Middle);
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
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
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
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/jingle_unlock_collector2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.onResize();
        this.delayer.addS(null, () -> {
        var x2: Float = this.root.globalToLocal(icon.localToGlobal(null)).x;
        var iconbgSize2: Int = Skill.ICONBG_SIZE;
        var n7: Int = (icon.mainBg == null ? 0 : 2);
        var value4: Float = x2 + (Std.int((iconbgSize2 + n7) * icon.get_pixelScale()) >> 1);
        var y2: Float = this.root.globalToLocal(icon.localToGlobal(null)).y;
        var iconbgSize3: Int = Skill.ICONBG_SIZE;
        var n8: Int = (icon.mainBg == null ? 0 : 12);
        var value5: Float = y2 + (Std.int((iconbgSize3 + n8) * icon.get_pixelScale()) >> 1);
        var n9: Int = 0;
        var n10: Int = 50 + Std.random(11);
        while (n9 < n10) {
            n9++;
            var tileRandom: h2d.Tile = Assets.fx.getTileRandom("fxDotLarge", (null : Int->Int), null);
            var this2: RewardPopup = this;
            var pixelScale2: Float = this2.get_pixelScale();
            var amp_pixelScale2: Float = pixelScale2 * 10.0;
            var value6: Float = Math.random() * amp_pixelScale2;
            var value7: Float = value4 + value6 * (Std.random(2) * 2 - 1);
            var this3: RewardPopup = this;
            var pixelScale4: Float = this3.get_pixelScale();
            var amp_pixelScale4: Float = pixelScale4 * 10.0;
            var value8: Float = Math.random() * amp_pixelScale4;
            var n: Float = Std.random(2) * 2 - 1;
                                    var py: Float = value5 + value8 * n;
            var alloc2: HParticle = this.fxPool.alloc(this.fxSb, new tool.FxTileCache.FxTile(null, tileRandom), value7, py, false, null, null);
            var value9: Float = 2.0 + Math.random() * 4.0;
            var value10: Float = value5 - alloc2.y;
            var value11: Float = Math.atan2(value10, value4 - alloc2.x);
            var value12: Float = Math.cos(value11);
            alloc2.dx = -value12 * value9;
            var value13: Float = Math.sin(value11);
            alloc2.dy = -value13 * value9;
            alloc2.setFadeS(0.3 + Math.random() * 0.10000000000000003, 0.0, 0.2 + Math.random() * 0.09999999999999998);
            alloc2.frictX = alloc2.frictY = 0.97 + Math.random() * 0.020000000000000018;
            alloc2.set_lifeS(0.4 + Math.random() * 0.4);
            var this4: RewardPopup = this;
            var pixelScale6: Float = this4.get_pixelScale();
            var value14: Float = 1.0 + Math.random() * 3.0;
            alloc2.scaleX = alloc2.scaleY = pixelScale6 * value14;
            alloc2.scaleMul = 0.96 + Math.random() * 0.020000000000000018;
            alloc2.colorAnimS(12701214, 13391904, 0.3 + Math.random() * 0.3);
            alloc2.gy = Math.random() * 0.2;
        }
        var tileRandom2: h2d.Tile = Assets.fx.getTileRandom("circleReward", (null : Int->Int), null);
        var alloc3: HParticle = this.fxPool.alloc(this.fxSb, new tool.FxTileCache.FxTile(null, tileRandom2), value4, value5, false, null, null);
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
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        blackBG2.scaleX = customStageWidth;
        var blackBG3: HSprite = this.blackBG;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        blackBG3.scaleY = customStageHeight;
        var box2: UIBox = this.box;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value: Float = customStageWidth2 * 0.4;
        var value2: Int = Std.int(value);
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        box2.onResize(value2, Std.int(customStageHeight2 * 0.4));
        this.title.onResize();
        var title3: Text = this.title;
        var boxWid: Int = this.box.wid;
        var title2: Text = this.title;
        var n: Int = Std.int(title2.get_textWidth() * title2.scaleX);
        title3.x = boxWid - n >> 1;
        title3.y = 0.0;
        var topLine2: HSprite = this.topLine;
        var boxWid2: Int = this.box.wid;
        var n2: Int = Std.int(this.get_pixelScale() * 6.0);
        topLine2.scaleX = boxWid2 - n2;
        var topLine3: HSprite = this.topLine;
        var pixelScale: Int = Std.int(this.get_pixelScale());
        topLine3.scaleY = pixelScale;
        var topLine4: HSprite = this.topLine;
        var x: Float = Std.int(this.get_pixelScale() * 3.0);
        var titleY: Float = this.title.y;
        var title4: Text = this.title;
        var y: Float = titleY + Std.int(title4.get_textHeight() * title4.scaleY) + Std.int(this.get_pixelScale() * 3.0);
        topLine4.x = x;
        topLine4.y = y;
        this.fItem.reflow();
        if (this.item.group != 13 && this.item.id != "BankUnlock") {
            var fItem3: h2d.Flow = this.fItem;
            var x2: Float = this.box.wid - this.fItem.get_outerWidth() >> 1;
            var n3: Int = this.box.hei - this.fItem.get_outerHeight();
            fItem3.x = x2;
            fItem3.y = n3 >> 1;
        } else {
            var fItem2: h2d.Flow = this.fItem;
            var x3: Float = this.box.wid - this.fItem.get_outerWidth() >> 1;
            var n4: Int = Std.int(this.box.hei * 0.33);
            var n5: Int = this.fItem.get_outerHeight() >> 1;
            fItem2.x = x3;
            fItem2.y = n4 - n5;
            var skinText3: Text = this.skinText;
            skinText3.maxWidthWanted = Std.int(this.box.wid * 0.85);
            skinText3.onResize();
            var skinText4: Text = this.skinText;
            var boxWid3: Int = this.box.wid;
            var skinText5: Text = this.skinText;
            var x4: Float = boxWid3 - Std.int(skinText5.get_textWidth() * skinText5.scaleX) >> 1;
            var n6: Int = Std.int(this.box.hei * 0.66);
            var skinText2: Text = this.skinText;
            var n7: Int = Std.int(skinText2.get_textHeight() * skinText2.scaleY) >> 1;
            skinText4.x = x4;
            skinText4.y = n6 - n7;
        }
        this.clYes.reflow();
        var clYes: ControlLabel = this.clYes;
        var x5: Float = this.box.wid - this.clYes.get_outerWidth() >> 1;
        var boxHei: Int = this.box.hei;
        var outerHeight: Int = this.clYes.get_outerHeight();
        clYes.x = x5;
        clYes.y = boxHei - outerHeight;
        var botLine2: HSprite = this.botLine;
        var boxWid4: Int = this.box.wid;
        var n8: Int = Std.int(this.get_pixelScale() * 6.0);
        botLine2.scaleX = boxWid4 - n8;
        var botLine3: HSprite = this.botLine;
        var pixelScale2: Int = Std.int(this.get_pixelScale());
        botLine3.scaleY = pixelScale2;
        var botLine4: HSprite = this.botLine;
        var x6: Float = Std.int(this.get_pixelScale() * 3.0);
        var y2: Float = this.clYes.y - Std.int(this.get_pixelScale() * 4.0);
        botLine4.x = x6;
        botLine4.y = y2;
        var wrapper: h2d.Object = this.wrapper;
        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var box4: UIBox = this.box;
        var x7: Float = customStageWidth3 - (box4.wid + Std.int(box4.padH * box4.get_pixelScale()) * 2) >> 1;
        var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var box3: UIBox = this.box;
        var y3: Int = customStageHeight3 - (box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2) >> 1;
        wrapper.x = x7;
        wrapper.y = y3;
    }

    public override function onDispose(): Void {
        super.onDispose();
        var blackBG2: HSprite = this.blackBG;
        if (blackBG2 != null && blackBG2.parent != null) {
            blackBG2.parent.removeChild(blackBG2);
        }
        this.wrapper.removeChildren();
        var wrapper: h2d.Object = this.wrapper;
        if (wrapper != null && wrapper.parent != null) {
            wrapper.parent.removeChild(wrapper);
        }
        var clYes: ControlLabel = this.clYes;
        if (clYes != null && clYes.parent != null) {
            clYes.parent.removeChild(clYes);
        }
        this.controller.dispose();
        this.controller = null;
        this.fxPool.dispose();
        this.fxPool = null;
    }

    public override function update(): Void {
        super.update();
        this.fxPool.update(this.tmod * 0.5, null);
        var controller: tool.Controller.ControllerAccess = this.controller;
        var rtAction:Int = 14;
            var flag: Bool;
        if (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer)) {
            var parent: tool.Controller = controller.parent;
            if (!parent.padIsPressed(parent.get_bindings().padA[rtAction]) && !parent.padIsPressed(parent.get_bindings().padB[rtAction]) && !parent.padIsPressed(parent.get_bindings().padC[rtAction])) {
                var primary: Int;
                primary = parent.get_bindings().primary[rtAction];
                var isPressed: Bool;
                if (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                    isPressed = false;
                } else {
                    isPressed = hxd.Key.isPressed(primary);
                }
                var isPressed2: Bool;
                if (!isPressed) {
                    var secondary: Int;
                    secondary = parent.get_bindings().secondary[rtAction];
                    if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                        isPressed2 = false;
                    } else {
                        isPressed2 = hxd.Key.isPressed(secondary);
                    }
                } else {
                    isPressed2 = true;
                }
                if (!isPressed2) {
                    var third: Int;
                    third = parent.get_bindings().third[rtAction];
                    var isPressed3: Bool = parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isPressed(third);
                    flag = isPressed3;
                } else {
                    flag = true;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.onValidate();
            this.destroyed = true;
        }
    }
}
