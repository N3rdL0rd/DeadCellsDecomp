// This file has been completely decompiled.
package ui;

import achievements.EAchievement;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.StatCat;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class StatsPanel extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var fb: FlowBox;
    public var title: Text;
    public var line: HSprite;
    public var fStats: h2d.Flow;
    public var fContent: h2d.Flow;
    public var interactive: h2d.Interactive;
    public var contentMask: h2d.Mask;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var gb: HSprite;
    public var gt: HSprite;
    public var stats: Array<Text>;
    public var curStatId: Int;
    public var selection: HSprite;

    public function new() {
        var var345: Int;
        var var107: (Void -> Float);
        var var109: ((Float) -> Void);
        var var357: Int;
        super(Main.ME);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        pr.Game.ME.hud.hide(null);
        pr.Game.ME.modalPause();
        this.controller = Boot.ME.controller.createAccess("StatsPanel", true);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 5, cast 7);
        this.root.addChildAt(this.fb, 0);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.title = Assets.makeText(GetText.inlineL113(Lang.t, "PROGRESSION", null), null, true, this.fb);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var fb2: FlowBox = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fb2 != null) {
            fb2.addChild(hSprite);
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
        var var41: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var41[0] = cast { acts: [26, 27], label: Lang.t.get("Défiler", null), cond: null };
        var41[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var41));
        this.fStats = new h2d.Flow(this.fb);
        this.fStats.set_verticalAlign(h2d.FlowAlign.Top);
        var var156: Null<Int> = 0;
        var var52: Null<Float> = cast 0;
        var var53: Null<Float> = 0.5;
        var fStats4: h2d.Flow = this.fStats;
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var156 == null) {
            var156 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "selectLeftRight", var156, null);
        if (fStats4 != null) {
            fStats4.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var52, Float);
        pivot3.centerFactorY = cast(var53, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite3.smooth = zzSmooth1;
        }
        this.selection = hSprite3;
        this.fStats.getProperties(this.selection).set_isAbsolute(true);
        var fCategory: h2d.Flow = new h2d.Flow(this.fStats);
        fCategory.set_isVertical(true);
        fCategory.onBeforeReflow = () -> {
        var var50: Int;
        var s: Text;
        var var221: h2d.Flow;
        var minWidth2: Null<Int>;
        var inter: h2d.Interactive;
        var var44: Int = Std.int(cast(this.fStats.minWidth, Int) * 0.35);
        var maxWidth: Null<Int> = fCategory.set_maxWidth(var44);
        fCategory.set_minWidth(maxWidth);
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var50 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var50 = hxd.Window.getInstance().get_height();
        }
        var var52: Float = var50 * 0.7;
        var var53: Int = Std.int(var52);
        var maxHeight: Null<Int> = fCategory.set_maxHeight(var53);
        fCategory.set_minHeight(maxHeight);
        var var61: Int = Std.int(this.get_pixelScale() * 5.0);
        fCategory.set_paddingLeft(var61);
        fCategory.set_paddingRight(var61);
        var var70: Int = Std.int(this.get_pixelScale() * 3.0);
        fCategory.set_verticalSpacing(var70);
        fCategory.removeChildren();
        this.stats = ([] : Array<Text>);
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Améliorations", null), null, true, fCategory));
        var var86: Int = Std.int(this.get_pixelScale() * 10.0);
        fCategory.addSpacing(var86);
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Armes", null), null, true, fCategory));
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Compétences", null), null, true, fCategory));
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Mutations", null), null, true, fCategory));
        var var130: Int = Std.int(this.get_pixelScale() * 10.0);
        fCategory.addSpacing(var130);
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Général", null), null, true, fCategory));
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Exploration", null), null, true, fCategory));
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Biomes", null), null, true, fCategory));
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Monstres", null), null, true, fCategory));
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Morts", null), null, true, fCategory));
        var var200: Int = Std.int(this.get_pixelScale() * 10.0);
        fCategory.addSpacing(var200);
        this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Hauts faits", null), null, true, fCategory));
        var statsLength: Int = this.stats.length;
        for (i in 0...statsLength) {
            s = this.stats[i];
            var221 = fCategory;
            minWidth2 = var221.minWidth;
            inter = new h2d.Interactive(cast(var221.minWidth, Int) / s.scaleX, s.get_textHeight(), s, null);
            inter.onMove = (this_) -> this.select(i);
        }
        return;
    };
        var wrapperContent: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(this.fStats);
        var boxContent: UIBox = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        wrapperContent.addChild(boxContent);
        boxContent.alpha = 0.2;
        this.contentMask = new h2d.Mask(0, 0, wrapperContent);
        this.interactive = new h2d.Interactive(0.0, 0.0, this.contentMask, null);
        this.interactive.onWheel = function(e: hxd.Event) {
        var fContentY: Float;
        var var9: HSprite;
        var var44: Float;
        var var45: UIBox;
        var var13: Float;
        var var58: Float;
        var var64: h2d.Flow;
        var var72: Float;
        var var76: h2d.Flow;
        var gbColor: Float;
        var var87: Float;
        var var89: h2d.Flow;
        var var93: Float;
        var var101: h2d.Flow;
        var var102: Int;
        var tw2: Int;
        var var119: Float;
        var var20: Tweenie;
        var var126: Float;
        var var127: UIBox;
        var var128: Int;
        var var133: Float;
        var var22: (Void -> Dynamic);
        var var134: (Void -> Float);
        var var23: ((Dynamic) -> Void);
        var var24: ((Float) -> Void);
        var _tween: Tween;
        var outerHeight: Int = this.fContent.get_outerHeight();
        if (this.contentMask.height < outerHeight) {
            if (e.wheelDelta > 0.0) {
                fContentY = this.fContent.y;
                if (!(-this.fContent.get_outerHeight() + this.contentMask.height < fContentY)) {
                    if (e.wheelDelta < 1.0 && this.fContent.y < 0.0) {
                        var9 = this.sliderScroller;
                        var44 = this.boxScroller.y;
                        var45 = this.boxScroller;
                        var13 = var45.hei + Std.int(var45.padV * var45.get_pixelScale()) * 2;
                        var58 = this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height);
                        var9.posChanged = true;
                        var9.y = var44 + var13 * -var58;
                        if (e.wheelDelta > 0.0) {
                            var64 = this.fContent;
                            var72 = var64.y - Std.int(this.get_pixelScale() * 20.0);
                            var64.posChanged = true;
                            var64.y = var72;
                        } else {
                            if (e.wheelDelta < 1.0) {
                                var76 = this.fContent;
                                gbColor = var76.y + Std.int(this.get_pixelScale() * 20.0);
                                var76.posChanged = true;
                                var76.y = gbColor;
                            }
                        }
                        var87 = this.fContent.y;
                        if (var87 > 0.0) {
                            var89 = this.fContent;
                            var89.posChanged = true;
                            var89.y = 0.0;
                        }
                        var93 = this.fContent.y;
                        if (var93 < -this.fContent.get_outerHeight() + this.contentMask.height) {
                            var101 = this.fContent;
                            var102 = this.fContent.get_outerHeight();
                            tw2 = this.contentMask.height;
                            var101.posChanged = true;
                            var101.y = -var102 + tw2;
                        }
                        this.gt.alpha = (this.fContent.y < 0.0 ? 1.0 : 0.0);
                        var119 = this.fContent.y + this.fContent.get_outerHeight();
                        this.gb.alpha = (this.contentMask.height < var119 ? 1.0 : 0.0);
                        var20 = this.tw;
                        var126 = this.boxScroller.y;
                        var127 = this.boxScroller;
                        var128 = var127.hei;
                        var133 = var127.padV * var127.get_pixelScale();
                        var22 = () -> this.sliderScroller.y;
                        if (var22 == null) {
                            var134 = null;
                        } else {
                            var134 = (__anon_6276).bind(var22);
                        }
                        var23 = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
                        var24 = var23;
                        _tween = Tweenie.inlineL357(var20, var134, var24, null, var126 + (var128 + Std.int(var133) * 2) * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height)), 200.0);
                    }
                } else {
                    var9 = this.sliderScroller;
                    var44 = this.boxScroller.y;
                    var45 = this.boxScroller;
                    var13 = var45.hei + Std.int(var45.padV * var45.get_pixelScale()) * 2;
                    var58 = this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height);
                    var9.posChanged = true;
                    var9.y = var44 + var13 * -var58;
                    if (e.wheelDelta > 0.0) {
                        var64 = this.fContent;
                        var72 = var64.y - Std.int(this.get_pixelScale() * 20.0);
                        var64.posChanged = true;
                        var64.y = var72;
                    } else {
                        if (e.wheelDelta < 1.0) {
                            var76 = this.fContent;
                            gbColor = var76.y + Std.int(this.get_pixelScale() * 20.0);
                            var76.posChanged = true;
                            var76.y = gbColor;
                        }
                    }
                    var87 = this.fContent.y;
                    if (var87 > 0.0) {
                        var89 = this.fContent;
                        var89.posChanged = true;
                        var89.y = 0.0;
                    }
                    var93 = this.fContent.y;
                    if (var93 < -this.fContent.get_outerHeight() + this.contentMask.height) {
                        var101 = this.fContent;
                        var102 = this.fContent.get_outerHeight();
                        tw2 = this.contentMask.height;
                        var101.posChanged = true;
                        var101.y = -var102 + tw2;
                    }
                    this.gt.alpha = (this.fContent.y < 0.0 ? 1.0 : 0.0);
                    var119 = this.fContent.y + this.fContent.get_outerHeight();
                    this.gb.alpha = (this.contentMask.height < var119 ? 1.0 : 0.0);
                    var20 = this.tw;
                    var126 = this.boxScroller.y;
                    var127 = this.boxScroller;
                    var128 = var127.hei;
                    var133 = var127.padV * var127.get_pixelScale();
                    var22 = () -> this.sliderScroller.y;
                    if (var22 == null) {
                        var134 = null;
                    } else {
                        var134 = (__anon_6276).bind(var22);
                    }
                    var23 = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
                    var24 = var23;
                    _tween = Tweenie.inlineL357(var20, var134, var24, null, var126 + (var128 + Std.int(var133) * 2) * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height)), 200.0);
                }
            } else {
                if (e.wheelDelta < 1.0 && this.fContent.y < 0.0) {
                    var9 = this.sliderScroller;
                    var44 = this.boxScroller.y;
                    var45 = this.boxScroller;
                    var13 = var45.hei + Std.int(var45.padV * var45.get_pixelScale()) * 2;
                    var58 = this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height);
                    var9.posChanged = true;
                    var9.y = var44 + var13 * -var58;
                    if (e.wheelDelta > 0.0) {
                        var64 = this.fContent;
                        var72 = var64.y - Std.int(this.get_pixelScale() * 20.0);
                        var64.posChanged = true;
                        var64.y = var72;
                    } else {
                        if (e.wheelDelta < 1.0) {
                            var76 = this.fContent;
                            gbColor = var76.y + Std.int(this.get_pixelScale() * 20.0);
                            var76.posChanged = true;
                            var76.y = gbColor;
                        }
                    }
                    var87 = this.fContent.y;
                    if (var87 > 0.0) {
                        var89 = this.fContent;
                        var89.posChanged = true;
                        var89.y = 0.0;
                    }
                    var93 = this.fContent.y;
                    if (var93 < -this.fContent.get_outerHeight() + this.contentMask.height) {
                        var101 = this.fContent;
                        var102 = this.fContent.get_outerHeight();
                        tw2 = this.contentMask.height;
                        var101.posChanged = true;
                        var101.y = -var102 + tw2;
                    }
                    this.gt.alpha = (this.fContent.y < 0.0 ? 1.0 : 0.0);
                    var119 = this.fContent.y + this.fContent.get_outerHeight();
                    this.gb.alpha = (this.contentMask.height < var119 ? 1.0 : 0.0);
                    var20 = this.tw;
                    var126 = this.boxScroller.y;
                    var127 = this.boxScroller;
                    var128 = var127.hei;
                    var133 = var127.padV * var127.get_pixelScale();
                    var22 = () -> this.sliderScroller.y;
                    if (var22 == null) {
                        var134 = null;
                    } else {
                        var134 = () -> cast(var22(), Float);
                    }
                    var23 = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
        };
                    var24 = var23;
                    _tween = Tweenie.inlineL357(var20, var134, var24, null, var126 + (var128 + Std.int(var133) * 2) * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height)), 200.0);
                }
            }
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.contentMask.addChild(this.boxScroller);
        var var195: Null<Float> = 0.5;
        var var72: Null<Float> = 0.5;
        var contentMask2: h2d.Mask = this.contentMask;
        if (var72 == null) {
            var72 = 0.0;
        }
        if (var195 == null) {
            var195 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (contentMask2 != null) {
            contentMask2.addChild(hSprite4);
        }
        var pivot4: SpritePivot = hSprite4.pivot;
        pivot4.centerFactorX = cast(var195, Float);
        pivot4.centerFactorY = cast(var72, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite4.smooth = zzSmooth2;
        }
        this.sliderScroller = hSprite4;
        var var212: Null<Int> = 0;
        var var214: Null<Float> = cast 0;
        var var77: Null<Float> = cast 0;
        if (var77 == null) {
            var77 = 0.0;
        }
        if (var214 == null) {
            var214 = 0.0;
        }
        if (var212 == null) {
            var212 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "gradientTop", var212, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(var214, Float);
        pivot5.centerFactorY = cast(var77, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.gb = hSprite2;
        var gb7: HSprite = this.gb;
        gb7.posChanged = true;
        gb7.rotation = -Math.PI / 2.0;
        var gbColor: h3d.Vector = this.gb.color;
        var var237: Null<Float> = 1.0;
        if (var237 == null) {
            var237 = 1.0;
        }
        var var86: Int = Std.int(cast(var237, Float) * 255.0) << 24 | 1383997;
        gbColor.x = (var86 >> 16 & 255) / 255.0;
        gbColor.y = (var86 >> 8 & 255) / 255.0;
        gbColor.z = (var86 & 255) / 255.0;
        gbColor.w = (var86 >>> 24) / 255.0;
        var var266: Null<Int> = 0;
        var var268: Null<Float> = cast 0;
        var var270: Null<Float> = cast 0;
        if (var270 == null) {
            var270 = 0.0;
        }
        if (var268 == null) {
            var268 = 0.0;
        }
        if (var266 == null) {
            var266 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "gradientTop", var266, null);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var268, Float);
        pivot6.centerFactorY = cast(var270, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite5.smooth = zzSmooth4;
        }
        this.gt = hSprite5;
        var gt5: HSprite = this.gt;
        gt5.posChanged = true;
        gt5.rotation = Math.PI / 2.0;
        var gtColor: h3d.Vector = this.gt.color;
        var var294: Null<Float> = 1.0;
        if (var294 == null) {
            var294 = 1.0;
        }
        var var303: Int = Std.int(cast(var294, Float) * 255.0) << 24 | 1383997;
        gtColor.x = (var303 >> 16 & 255) / 255.0;
        gtColor.y = (var303 >> 8 & 255) / 255.0;
        gtColor.z = (var303 & 255) / 255.0;
        gtColor.w = (var303 >>> 24) / 255.0;
        this.fContent = new h2d.Flow(this.contentMask);
        this.fContent.set_isVertical(true);
        this.fContent.onBeforeReflow = () -> {
        var var59: Int;
        var var46: h2d.col.IPoint;
        var var244: h2d.col.IPoint;
        var var56: Int = Std.int(cast(this.fStats.minWidth, Int) * 0.65);
        this.contentMask.width = var56;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var59 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var59 = hxd.Window.getInstance().get_height();
        }
        var var61: Float = var59 * 0.7;
        var var62: Int = Std.int(var61);
        this.contentMask.height = var62;
        boxContent.onResize(this.contentMask.width, this.contentMask.height);
        this.fContent.set_minWidth(this.fContent.set_maxWidth(this.contentMask.width - Std.int(this.get_pixelScale() * 30.0)));
        this.fContent.set_padding(Std.int(this.get_pixelScale() * 3.0));
        var fContent2: h2d.Flow = this.fContent;
        var v02: Null<Float> = (cast Data.gui.byId.get("st_spacingContent") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "st_spacingContent";
        }
        fContent2.set_verticalSpacing(Std.int(this.get_pixelScale() * cast(v02, Float)));
        this.fContent.removeChildren();
        var var104: Int = Type.enumIndex(Type.createEnumIndex(StatCat, this.curStatId, null));
        switch (var104) {
            case 0:
                this.showMetaUpgrade();
            case 1:
                this.showWeapons();
            case 2:
                this.showSkills();
            case 3:
                this.showPerks();
            case 4:
                this.showGeneral();
            case 5:
                this.showExploration();
            case 6:
                this.showBiomes();
            case 7:
                this.showMonster();
            case 8:
                this.showDeath();
            case 9:
                this.showAchievements();
        }
        var gb2: HSprite = this.gb;
        var contentMaskHeight: Int = this.contentMask.height;
        gb2.posChanged = true;
        gb2.y = contentMaskHeight;
        var gb4: HSprite = this.gb;
        var contentMaskWidth: Int = this.contentMask.width;
        var gb3: HSprite = this.gb;
        if (!gb3.destroyed && gb3.lib != null && gb3.groupName != null && gb3.frameData != null) {
            var frameData2: FrameData = gb3.frameData;
            gb3.rawTile.setPosition(frameData2.x, frameData2.y);
            gb3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var46 = new h2d.col.IPoint();
            if (!gb3.pivot.isUndefined && !gb3.pivot.usingFactor) {
                var46.x = -Std.int(gb3.pivot.coordX + realX2);
                var46.y = -Std.int(gb3.pivot.coordY + realY2);
            } else {
                if (!gb3.pivot.isUndefined && gb3.pivot.usingFactor) {
                    var46.x = -Std.int(realWid2 * gb3.pivot.centerFactorX + realX2);
                    var46.y = -Std.int(realHei2 * gb3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = gb3.rawTile.width;
            var rawTileHeight: Float = gb3.rawTile.height;
            var46 = new h2d.col.IPoint();
            if (!gb3.pivot.isUndefined && !gb3.pivot.usingFactor) {
                var46.x = -Std.int(gb3.pivot.coordX);
                var46.y = -Std.int(gb3.pivot.coordY);
            } else {
                if (!gb3.pivot.isUndefined && gb3.pivot.usingFactor) {
                    var46.x = -Std.int(rawTileWidth * gb3.pivot.centerFactorX);
                    var46.y = -Std.int(rawTileHeight * gb3.pivot.centerFactorY);
                }
            }
        }
        gb3.rawTile.dx = var46.x;
        gb3.rawTile.dy = var46.y;
        gb4.posChanged = true;
        gb4.scaleY = contentMaskWidth / gb3.rawTile.height;
        var gb5: HSprite = this.gb;
        var var208: Float = this.get_pixelScale() * 0.15;
        gb5.posChanged = true;
        gb5.scaleX = var208;
        var gt2: HSprite = this.gt;
        var var216: Float = this.get_pixelScale() * 0.15;
        gt2.posChanged = true;
        gt2.scaleX = var216;
        var gt3: HSprite = this.gt;
        var contentMaskWidth2: Int = this.contentMask.width;
        var gb6: HSprite = this.gb;
        if (!gb6.destroyed && gb6.lib != null && gb6.groupName != null && gb6.frameData != null) {
            var frameData3: FrameData = gb6.frameData;
            gb6.rawTile.setPosition(frameData3.x, frameData3.y);
            gb6.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var244 = new h2d.col.IPoint();
            if (!gb6.pivot.isUndefined && !gb6.pivot.usingFactor) {
                var244.x = -Std.int(gb6.pivot.coordX + realX3);
                var244.y = -Std.int(gb6.pivot.coordY + realY3);
            } else {
                if (!gb6.pivot.isUndefined && gb6.pivot.usingFactor) {
                    var244.x = -Std.int(realWid3 * gb6.pivot.centerFactorX + realX3);
                    var244.y = -Std.int(realHei3 * gb6.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = gb6.rawTile.width;
            var rawTileHeight2: Float = gb6.rawTile.height;
            var244 = new h2d.col.IPoint();
            if (!gb6.pivot.isUndefined && !gb6.pivot.usingFactor) {
                var244.x = -Std.int(gb6.pivot.coordX);
                var244.y = -Std.int(gb6.pivot.coordY);
            } else {
                if (!gb6.pivot.isUndefined && gb6.pivot.usingFactor) {
                    var244.x = -Std.int(rawTileWidth2 * gb6.pivot.centerFactorX);
                    var244.y = -Std.int(rawTileHeight2 * gb6.pivot.centerFactorY);
                }
            }
        }
        gb6.rawTile.dx = var244.x;
        gb6.rawTile.dy = var244.y;
        gt3.posChanged = true;
        gt3.scaleY = contentMaskWidth2 / gb6.rawTile.height;
        var gt4: HSprite = this.gt;
        var contentMaskWidth3: Int = this.contentMask.width;
        gt4.posChanged = true;
        gt4.x = contentMaskWidth3;
        return;
    };
        this.fStats.onBeforeReflow = () -> {
        var var24: Int;
        var fStats2: h2d.Flow = this.fStats;
        var fStats3: h2d.Flow = this.fStats;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var24 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var24 = hxd.Window.getInstance().get_width();
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        fStats2.set_minWidth(fStats3.set_maxWidth(Std.int(var24 * (cast(v02, Float) * 0.01))));
        fCategory.reflow();
        this.fContent.reflow();
        return;
    };
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.curStatId = 0;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var y2: Float = fb3.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var345 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var345 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y = y2 - var345;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var106: (Void -> Dynamic) = () -> this.fb.y;
        if (var106 == null) {
            var107 = null;
        } else {
            var107 = () -> cast(var106(), Float);
        }
        var var108: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var109 = var108;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var357 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var357 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var107, var109, null, fbY + var357, TType.TBurnIn, 150.0);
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

    public function showMetaUpgrade(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var item: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: h2d.Tile;
        var langT: GetText;
        var itemName: String;
        var get2: String;
        var langT2: GetText;
        var itemGameplayDesc: String;
        var get3: String;
        var flow: h2d.Flow;
        var bitmap: h2d.Bitmap;
        var pixelScale: Float;
        var flow2: h2d.Flow;
        var var9: Int;
        var var90: Float;
        var tile2: h2d.Tile;
        var tileWidth: Float;
        var scaleX2: Float;
        var makeText2: Text;
        var makeText3: Text;
        var var10: Int;
        var b: Bool = false;
        for (meta in pr.Game.ME.user.itemMeta.getAllMetaKeys()) {
            dataItem = Data.item;
            byId2 = dataItem.byId;
            item = dataItem.byId.get(meta);
            item3 = Assets.getItem(meta);
            langT = Lang.t;
            itemName = item.name;
            get2 = langT.get(item.name, null);
            langT2 = Lang.t;
            itemGameplayDesc = item.gameplayDesc;
            get3 = langT2.get(item.gameplayDesc, null);
            flow = new h2d.Flow(this.fContent);
            flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow.set_verticalAlign(h2d.FlowAlign.Top);
            bitmap = new h2d.Bitmap(item3, flow);
            pixelScale = this.get_pixelScale();
            bitmap.posChanged = true;
            bitmap.scaleX = pixelScale;
            bitmap.posChanged = true;
            bitmap.scaleY = pixelScale;
            flow2 = new h2d.Flow(flow);
            var9 = Std.int(this.get_pixelScale() * 3.0);
            var9 = -var9;
            flow2.set_paddingTop(var9);
            flow2.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow2.set_isVertical(true);
            var9 = cast(this.fContent.maxWidth, Int);
            var9 -= this.fContent.paddingLeft;
            var9 -= this.fContent.paddingRight;
            var90 = var9;
            tile2 = bitmap.tile;
            tileWidth = bitmap.tile.width;
            scaleX2 = bitmap.scaleX;
            var9 = Std.int(var90 - tileWidth * bitmap.scaleX - flow.horizontalSpacing);
            makeText2 = Assets.makeText(get2, null, true, flow2);
            makeText2.maxWidthWanted = var9;
            makeText2.onResize();
            makeText3 = Assets.makeText(get3, Text.COLORS.get("ST"), false, flow2);
            makeText3.maxWidthWanted = var9;
            makeText3.onResize();
            b = true;
        }
        var fContent2: h2d.Flow = this.fContent;
        var line1: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent2 != null) {
            fContent2.addChild(line1);
        }
        var line1Pivot: SpritePivot = line1.pivot;
        line1Pivot.centerFactorX = 0.0;
        line1Pivot.centerFactorY = 0.0;
        line1Pivot.usingFactor = true;
        line1Pivot.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            line1.smooth = zzSmooth5;
        }
        line1.posChanged = true;
        line1.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale2: Float = this.get_pixelScale();
        line1.posChanged = true;
        line1.scaleY = pixelScale2;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line1.alpha = cast(v02, Float);
        line1.set_visible(b);
        b = false;
        var9 = pr.Game.ME.user.itemMeta.getHealingsCount();
        if (var9 > 0) {
            var9 = pr.Game.ME.user.itemMeta.getHealingsCount();
            item = switch (var9) {
                case 1: Data.item.byId.get("Flask1");
                case 2: Data.item.byId.get("Flask2");
                case 3: Data.item.byId.get("Flask3");
                default: Data.item.byId.get("Flask4");
            }
            var item4: h2d.Tile = Assets.getItem(item.id);
            var get4: String = Lang.t.get(item.name, null);
            var gameplayDesc2: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow3: h2d.Flow = new h2d.Flow(this.fContent);
            flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow3.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap2: h2d.Bitmap = new h2d.Bitmap(item4, flow3);
            var pixelScale3: Float = this.get_pixelScale();
            bitmap2.posChanged = true;
            bitmap2.scaleX = pixelScale3;
            bitmap2.posChanged = true;
            bitmap2.scaleY = pixelScale3;
            var flow4: h2d.Flow = new h2d.Flow(flow3);
            var9 = Std.int(this.get_pixelScale() * 3.0);
            var9 = -var9;
            flow4.set_paddingTop(var9);
            flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow4.set_isVertical(true);
            var9 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap2.tile.width * bitmap2.scaleX - flow3.horizontalSpacing);
            var makeText4: Text = Assets.makeText(get4, null, true, flow4);
            makeText4.maxWidthWanted = var9;
            makeText4.onResize();
            var makeText5: Text = Assets.makeText(gameplayDesc2, Text.COLORS.get("ST"), false, flow4);
            makeText5.maxWidthWanted = var9;
            makeText5.onResize();
            b = true;
        }
        var9 = pr.Game.ME.user.itemMeta.getMetaMoneyCount();
        if (var9 > 0) {
            var9 = pr.Game.ME.user.itemMeta.getMetaMoneyCount();
            item = switch (var9) {
                case 1: Data.item.byId.get("Money1");
                case 2: Data.item.byId.get("Money2");
                case 3: Data.item.byId.get("Money3");
                case 4: Data.item.byId.get("Money4");
                default: Data.item.byId.get("Money5");
            }
            var item5: h2d.Tile = Assets.getItem(item.id);
            var get5: String = Lang.t.get(item.name, null);
            var gameplayDesc3: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow5: h2d.Flow = new h2d.Flow(this.fContent);
            flow5.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow5.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap3: h2d.Bitmap = new h2d.Bitmap(item5, flow5);
            var pixelScale4: Float = this.get_pixelScale();
            bitmap3.posChanged = true;
            bitmap3.scaleX = pixelScale4;
            bitmap3.posChanged = true;
            bitmap3.scaleY = pixelScale4;
            var flow6: h2d.Flow = new h2d.Flow(flow5);
            var9 = Std.int(this.get_pixelScale() * 3.0);
            var9 = -var9;
            flow6.set_paddingTop(var9);
            flow6.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow6.set_isVertical(true);
            var9 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap3.tile.width * bitmap3.scaleX - flow5.horizontalSpacing);
            var makeText6: Text = Assets.makeText(get5, null, true, flow6);
            makeText6.maxWidthWanted = var9;
            makeText6.onResize();
            var makeText7: Text = Assets.makeText(gameplayDesc3, Text.COLORS.get("ST"), false, flow6);
            makeText7.maxWidthWanted = var9;
            makeText7.onResize();
            b = true;
        }
        var9 = pr.Game.ME.user.itemMeta.getRecycleCount();
        if (var9 > 0) {
            if (pr.Game.ME.user.itemMeta.getRecycleCount() == 1) {
                item = Data.item.byId.get("Recycling1");
            } else {
                item = Data.item.byId.get("Recycling2");
            }
            var item6: h2d.Tile = Assets.getItem(item.id);
            var get6: String = Lang.t.get(item.name, null);
            var gameplayDesc4: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow7: h2d.Flow = new h2d.Flow(this.fContent);
            flow7.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow7.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap4: h2d.Bitmap = new h2d.Bitmap(item6, flow7);
            var pixelScale5: Float = this.get_pixelScale();
            bitmap4.posChanged = true;
            bitmap4.scaleX = pixelScale5;
            bitmap4.posChanged = true;
            bitmap4.scaleY = pixelScale5;
            var flow8: h2d.Flow = new h2d.Flow(flow7);
            var9 = Std.int(this.get_pixelScale() * 3.0);
            var9 = -var9;
            flow8.set_paddingTop(var9);
            flow8.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow8.set_isVertical(true);
            var9 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap4.tile.width * bitmap4.scaleX - flow7.horizontalSpacing);
            var makeText8: Text = Assets.makeText(get6, null, true, flow8);
            makeText8.maxWidthWanted = var9;
            makeText8.onResize();
            var makeText9: Text = Assets.makeText(gameplayDesc4, Text.COLORS.get("ST"), false, flow8);
            makeText9.maxWidthWanted = var9;
            makeText9.onResize();
            b = true;
        }
        var fContent3: h2d.Flow = this.fContent;
        var line2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent3 != null) {
            fContent3.addChild(line2);
        }
        var line2Pivot: SpritePivot = line2.pivot;
        line2Pivot.centerFactorX = 0.0;
        line2Pivot.centerFactorY = 0.0;
        line2Pivot.usingFactor = true;
        line2Pivot.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            line2.smooth = zzSmooth6;
        }
        line2.posChanged = true;
        line2.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale6: Float = this.get_pixelScale();
        line2.posChanged = true;
        line2.scaleY = pixelScale6;
        var v03: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line2.alpha = cast(v03, Float);
        line2.set_visible(b);
        b = false;
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("RandomCC")) {
            item = Data.item.byId.get("RandomCC");
            var item7: h2d.Tile = Assets.getItem(item.id);
            var get7: String = Lang.t.get(item.name, null);
            var gameplayDesc5: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow9: h2d.Flow = new h2d.Flow(this.fContent);
            flow9.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow9.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap5: h2d.Bitmap = new h2d.Bitmap(item7, flow9);
            var pixelScale7: Float = this.get_pixelScale();
            bitmap5.posChanged = true;
            bitmap5.scaleX = pixelScale7;
            bitmap5.posChanged = true;
            bitmap5.scaleY = pixelScale7;
            var flow10: h2d.Flow = new h2d.Flow(flow9);
            var10 = Std.int(this.get_pixelScale() * 3.0);
            var10 = -var10;
            flow10.set_paddingTop(var10);
            flow10.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow10.set_isVertical(true);
            var10 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap5.tile.width * bitmap5.scaleX - flow9.horizontalSpacing);
            var makeText10: Text = Assets.makeText(get7, null, true, flow10);
            makeText10.maxWidthWanted = var10;
            makeText10.onResize();
            var makeText11: Text = Assets.makeText(gameplayDesc5, Text.COLORS.get("ST"), false, flow10);
            makeText11.maxWidthWanted = var10;
            makeText11.onResize();
            b = true;
        }
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("RandomBow")) {
            item = Data.item.byId.get("RandomBow");
            var item8: h2d.Tile = Assets.getItem(item.id);
            var get8: String = Lang.t.get(item.name, null);
            var gameplayDesc6: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow11: h2d.Flow = new h2d.Flow(this.fContent);
            flow11.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow11.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap6: h2d.Bitmap = new h2d.Bitmap(item8, flow11);
            var pixelScale8: Float = this.get_pixelScale();
            bitmap6.posChanged = true;
            bitmap6.scaleX = pixelScale8;
            bitmap6.posChanged = true;
            bitmap6.scaleY = pixelScale8;
            var flow12: h2d.Flow = new h2d.Flow(flow11);
            var10 = Std.int(this.get_pixelScale() * 3.0);
            var10 = -var10;
            flow12.set_paddingTop(var10);
            flow12.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow12.set_isVertical(true);
            var10 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap6.tile.width * bitmap6.scaleX - flow11.horizontalSpacing);
            var makeText12: Text = Assets.makeText(get8, null, true, flow12);
            makeText12.maxWidthWanted = var10;
            makeText12.onResize();
            var makeText13: Text = Assets.makeText(gameplayDesc6, Text.COLORS.get("ST"), false, flow12);
            makeText13.maxWidthWanted = var10;
            makeText13.onResize();
            b = true;
        }
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("RandomShield")) {
            item = Data.item.byId.get("RandomShield");
            var item9: h2d.Tile = Assets.getItem(item.id);
            var get9: String = Lang.t.get(item.name, null);
            var gameplayDesc7: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow13: h2d.Flow = new h2d.Flow(this.fContent);
            flow13.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow13.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap7: h2d.Bitmap = new h2d.Bitmap(item9, flow13);
            var pixelScale9: Float = this.get_pixelScale();
            bitmap7.posChanged = true;
            bitmap7.scaleX = pixelScale9;
            bitmap7.posChanged = true;
            bitmap7.scaleY = pixelScale9;
            var flow14: h2d.Flow = new h2d.Flow(flow13);
            var10 = Std.int(this.get_pixelScale() * 3.0);
            var10 = -var10;
            flow14.set_paddingTop(var10);
            flow14.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow14.set_isVertical(true);
            var10 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap7.tile.width * bitmap7.scaleX - flow13.horizontalSpacing);
            var makeText14: Text = Assets.makeText(get9, null, true, flow14);
            makeText14.maxWidthWanted = var10;
            makeText14.onResize();
            var makeText15: Text = Assets.makeText(gameplayDesc7, Text.COLORS.get("ST"), false, flow14);
            makeText15.maxWidthWanted = var10;
            makeText15.onResize();
            b = true;
        }
        var fContent4: h2d.Flow = this.fContent;
        var line3: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent4 != null) {
            fContent4.addChild(line3);
        }
        var line3Pivot: SpritePivot = line3.pivot;
        line3Pivot.centerFactorX = 0.0;
        line3Pivot.centerFactorY = 0.0;
        line3Pivot.usingFactor = true;
        line3Pivot.isUndefined = false;
        var zzSmooth7: Null<Bool> = null;
        if (zzSmooth7 != null) {
            line3.smooth = zzSmooth7;
        }
        line3.posChanged = true;
        line3.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale10: Float = this.get_pixelScale();
        line3.posChanged = true;
        line3.scaleY = pixelScale10;
        var v04: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line3.alpha = cast(v04, Float);
        line3.set_visible(b);
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("ShopRerolls")) {
            item = Data.item.byId.get("ShopRerolls");
            var item10: h2d.Tile = Assets.getItem(item.id);
            var get10: String = Lang.t.get(item.name, null);
            var gameplayDesc8: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow15: h2d.Flow = new h2d.Flow(this.fContent);
            flow15.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow15.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap8: h2d.Bitmap = new h2d.Bitmap(item10, flow15);
            var pixelScale11: Float = this.get_pixelScale();
            bitmap8.posChanged = true;
            bitmap8.scaleX = pixelScale11;
            bitmap8.posChanged = true;
            bitmap8.scaleY = pixelScale11;
            var flow16: h2d.Flow = new h2d.Flow(flow15);
            flow16.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow16.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow16.set_isVertical(true);
            var var759: Int = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap8.tile.width * bitmap8.scaleX - flow15.horizontalSpacing);
            var makeText16: Text = Assets.makeText(get10, null, true, flow16);
            makeText16.maxWidthWanted = var759;
            makeText16.onResize();
            var makeText17: Text = Assets.makeText(gameplayDesc8, Text.COLORS.get("ST"), false, flow16);
            makeText17.maxWidthWanted = var759;
            makeText17.onResize();
        }
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("ShopCategories")) {
            item = Data.item.byId.get("ShopCategories");
            var item11: h2d.Tile = Assets.getItem(item.id);
            var get11: String = Lang.t.get(item.name, null);
            var gameplayDesc9: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow17: h2d.Flow = new h2d.Flow(this.fContent);
            flow17.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow17.set_verticalAlign(h2d.FlowAlign.Top);
            var bitmap9: h2d.Bitmap = new h2d.Bitmap(item11, flow17);
            var pixelScale12: Float = this.get_pixelScale();
            bitmap9.posChanged = true;
            bitmap9.scaleX = pixelScale12;
            bitmap9.posChanged = true;
            bitmap9.scaleY = pixelScale12;
            var flow18: h2d.Flow = new h2d.Flow(flow17);
            flow18.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow18.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow18.set_isVertical(true);
            var var845: Int = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap9.tile.width * bitmap9.scaleX - flow17.horizontalSpacing);
            var makeText18: Text = Assets.makeText(get11, null, true, flow18);
            makeText18.maxWidthWanted = var845;
            makeText18.onResize();
            var makeText19: Text = Assets.makeText(gameplayDesc9, Text.COLORS.get("ST"), false, flow18);
            makeText19.maxWidthWanted = var845;
            makeText19.onResize();
        }
    }

    public function showWeapons(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var fromItem2: tool.InventItem;
        var flow3: h2d.Flow;
        var skill: Skill;
        var flow4: h2d.Flow;
        var var213: Int;
        var var216: Float;
        var pixelScale2: (Void -> Float);
        var var220: Int;
        var horizontalSpacing2: Int;
        var var57: Float;
        var var223: Int;
        var makeText4: Text;
        var makeText5: Text;
        var makeText6: Text;
        var var60: String = GetText.inlineL113(Lang.t, "Schémas d'armes rapportés au Collecteur", null);
        var userStatsWeaponBlueprintBring: Dynamic = pr.Game.ME.user.userStats.weaponBlueprintBring;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        var var6: Int = this.fContent.children.length;
        if (var6 > 1) {
            var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -var6;
        }
        var makeText2: Text = Assets.makeText(var60, null, true, flow);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText2);
        var var73: Null<Int> = var6;
        properties.minWidth = var73;
        makeText2.maxWidthWanted = cast(var73, Int);
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsWeaponBlueprintBring) + "@PE}"), null, true, flow);
        var var90: String = GetText.inlineL113(Lang.t, "Armes disponibles", null);
        var weaponsUnlocked: Dynamic = pr.Game.ME.user.userStats.get_weaponsUnlocked();
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        var6 = this.fContent.children.length;
        if (var6 > 1) {
            var v03: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow2).paddingTop = -var6;
        }
        var makeText3: Text = Assets.makeText(var90, null, true, flow2);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties2: h2d.Flow.FlowProperties = flow2.getProperties(makeText3);
        var var126: Null<Int> = var6;
        properties2.minWidth = var126;
        makeText3.maxWidthWanted = cast(var126, Int);
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(weaponsUnlocked) + "@PE}"), null, true, flow2);
        var fContent2: h2d.Flow = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth8: Null<Bool> = null;
        if (zzSmooth8 != null) {
            hSprite.smooth = zzSmooth8;
        }
        hSprite.posChanged = true;
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.posChanged = true;
        hSprite.scaleY = pixelScale;
        var v04: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite.alpha = cast(v04, Float);
        for (i in pr.Game.ME.user.itemMeta.getAllUnlockedWeapons()) {
            dataItem = Data.item;
            byId2 = dataItem.byId;
            get2 = dataItem.byId.get(i);
            fromItem2 = tool.InventItem.fromItem(i, null);
            flow3 = new h2d.Flow(this.fContent);
            flow3.set_paddingLeft(Std.int(this.get_pixelScale() * 2.0));
            flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow3.set_verticalAlign(h2d.FlowAlign.Top);
            skill = new Skill(null, flow3, false);
            skill.disableAmmo = true;
            skill.useItem(fromItem2);
            flow4 = new h2d.Flow(flow3);
            flow4.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow4.set_isVertical(true);
            var213 = (cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight;
            var216 = Skill.ICONBG_SIZE + (skill.mainBg == null ? 0 : 2);
            pixelScale2 = skill.get_pixelScale;
            var220 = var213 - Std.int(skill.get_pixelScale() * var216);
            horizontalSpacing2 = flow3.horizontalSpacing;
            var57 = var220 - flow3.horizontalSpacing;
            var223 = Std.int(var57);
            makeText4 = Assets.makeText(fromItem2.getOnlyName(), null, true, flow4);
            makeText4.maxWidthWanted = var223;
            makeText4.onResize();
            makeText5 = Assets.makeText(fromItem2.getGameplayDesc(null), null, false, flow4);
            makeText5.maxWidthWanted = var223;
            makeText5.onResize();
            if (get2.ambiantDesc != null) {
                makeText6 = Assets.makeText(Lang.t.get(get2.ambiantDesc, null), Text.COLORS.get("ST"), false, flow4);
                makeText6.maxWidthWanted = var223;
                makeText6.onResize();
            }
        }
    }

    public function showSkills(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var fromItem2: tool.InventItem;
        var flow3: h2d.Flow;
        var skill: Skill;
        var flow4: h2d.Flow;
        var var213: Int;
        var var216: Float;
        var pixelScale2: (Void -> Float);
        var var220: Int;
        var horizontalSpacing2: Int;
        var var57: Float;
        var var223: Int;
        var makeText4: Text;
        var makeText5: Text;
        var makeText6: Text;
        var var60: String = GetText.inlineL113(Lang.t, "Schémas de compétences rapportés au Collecteur", null);
        var userStatsActiveBlueprintBring: Dynamic = pr.Game.ME.user.userStats.activeBlueprintBring;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        var var6: Int = this.fContent.children.length;
        if (var6 > 1) {
            var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -var6;
        }
        var makeText2: Text = Assets.makeText(var60, null, true, flow);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText2);
        var var73: Null<Int> = var6;
        properties.minWidth = var73;
        makeText2.maxWidthWanted = cast(var73, Int);
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsActiveBlueprintBring) + "@PE}"), null, true, flow);
        var var90: String = GetText.inlineL113(Lang.t, "Compétences disponibles", null);
        var activesUnlocked: Dynamic = pr.Game.ME.user.userStats.get_activesUnlocked();
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        var6 = this.fContent.children.length;
        if (var6 > 1) {
            var v03: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow2).paddingTop = -var6;
        }
        var makeText3: Text = Assets.makeText(var90, null, true, flow2);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties2: h2d.Flow.FlowProperties = flow2.getProperties(makeText3);
        var var126: Null<Int> = var6;
        properties2.minWidth = var126;
        makeText3.maxWidthWanted = cast(var126, Int);
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(activesUnlocked) + "@PE}"), null, true, flow2);
        var fContent2: h2d.Flow = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth9: Null<Bool> = null;
        if (zzSmooth9 != null) {
            hSprite.smooth = zzSmooth9;
        }
        hSprite.posChanged = true;
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.posChanged = true;
        hSprite.scaleY = pixelScale;
        var v04: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite.alpha = cast(v04, Float);
        for (i in pr.Game.ME.user.itemMeta.getAllUnlockedSkills()) {
            dataItem = Data.item;
            byId2 = dataItem.byId;
            get2 = dataItem.byId.get(i);
            fromItem2 = tool.InventItem.fromItem(i, null);
            flow3 = new h2d.Flow(this.fContent);
            flow3.set_paddingLeft(Std.int(this.get_pixelScale() * 2.0));
            flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow3.set_verticalAlign(h2d.FlowAlign.Top);
            skill = new Skill(null, flow3, false);
            skill.disableAmmo = true;
            skill.useItem(fromItem2);
            flow4 = new h2d.Flow(flow3);
            flow4.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow4.set_isVertical(true);
            var213 = (cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight;
            var216 = Skill.ICONBG_SIZE + (skill.mainBg == null ? 0 : 2);
            pixelScale2 = skill.get_pixelScale;
            var220 = var213 - Std.int(skill.get_pixelScale() * var216);
            horizontalSpacing2 = flow3.horizontalSpacing;
            var57 = var220 - flow3.horizontalSpacing;
            var223 = Std.int(var57);
            makeText4 = Assets.makeText(fromItem2.getOnlyName(), null, true, flow4);
            makeText4.maxWidthWanted = var223;
            makeText4.onResize();
            makeText5 = Assets.makeText(fromItem2.getGameplayDesc(null), null, false, flow4);
            makeText5.maxWidthWanted = var223;
            makeText5.onResize();
            if (get2.ambiantDesc != null) {
                makeText6 = Assets.makeText(Lang.t.get(get2.ambiantDesc, null), Text.COLORS.get("ST"), false, flow4);
                makeText6.maxWidthWanted = var223;
                makeText6.onResize();
            }
        }
    }

    public function showPerks(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var fromItem2: tool.InventItem;
        var flow3: h2d.Flow;
        var skill: Skill;
        var flow4: h2d.Flow;
        var var218: Int;
        var var219: Int;
        var var54: Int;
        var var57: Float;
        var var228: Int;
        var makeText4: Text;
        var makeText5: Text;
        var makeText6: Text;
        var var60: String = GetText.inlineL113(Lang.t, "Schémas de mutations rapportés au Collecteur", null);
        var userStatsPerksBlueprintBring: Dynamic = pr.Game.ME.user.userStats.perksBlueprintBring;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        var var6: Int = this.fContent.children.length;
        if (var6 > 1) {
            var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -var6;
        }
        var makeText2: Text = Assets.makeText(var60, null, true, flow);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText2);
        var var73: Null<Int> = var6;
        properties.minWidth = var73;
        makeText2.maxWidthWanted = cast(var73, Int);
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsPerksBlueprintBring) + "@PE}"), null, true, flow);
        var var90: String = GetText.inlineL113(Lang.t, "Mutations disponibles", null);
        var perksUnlocked: Dynamic = pr.Game.ME.user.userStats.get_perksUnlocked();
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        var6 = this.fContent.children.length;
        if (var6 > 1) {
            var v03: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow2).paddingTop = -var6;
        }
        var makeText3: Text = Assets.makeText(var90, null, true, flow2);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties2: h2d.Flow.FlowProperties = flow2.getProperties(makeText3);
        var var126: Null<Int> = var6;
        properties2.minWidth = var126;
        makeText3.maxWidthWanted = cast(var126, Int);
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(perksUnlocked) + "@PE}"), null, true, flow2);
        var fContent2: h2d.Flow = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth10: Null<Bool> = null;
        if (zzSmooth10 != null) {
            hSprite.smooth = zzSmooth10;
        }
        hSprite.posChanged = true;
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.posChanged = true;
        hSprite.scaleY = pixelScale;
        var v04: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite.alpha = cast(v04, Float);
        for (i in pr.Game.ME.user.itemMeta.getAllUnlockedPerks()) {
            dataItem = Data.item;
            byId2 = dataItem.byId;
            if ((cast dataItem.byId.get(i) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).droppable) {
                get2 = Data.item.byId.get(i);
                fromItem2 = tool.InventItem.fromItem(i, null);
                flow3 = new h2d.Flow(this.fContent);
                flow3.set_paddingLeft(Std.int(this.get_pixelScale() * 2.0));
                flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
                flow3.set_verticalAlign(h2d.FlowAlign.Top);
                skill = new Skill(null, flow3, false);
                skill.disableAmmo = true;
                skill.useItem(fromItem2);
                flow4 = new h2d.Flow(flow3);
                flow4.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
                flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
                flow4.set_isVertical(true);
                var218 = (cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight;
                var219 = Skill.ICONBG_SIZE;
                var54 = (skill.mainBg == null ? 0 : 2);
                var57 = var218 - Std.int(skill.get_pixelScale() * (var219 + var54)) - flow3.horizontalSpacing;
                var228 = Std.int(var57);
                makeText4 = Assets.makeText(fromItem2.getOnlyName(), null, true, flow4);
                makeText4.maxWidthWanted = var228;
                makeText4.onResize();
                makeText5 = Assets.makeText(fromItem2.getGameplayDesc(null), null, false, flow4);
                makeText5.maxWidthWanted = var228;
                makeText5.onResize();
                if (get2.ambiantDesc != null) {
                    makeText6 = Assets.makeText(Lang.t.get(get2.ambiantDesc, null), Text.COLORS.get("ST"), false, flow4);
                    makeText6.maxWidthWanted = var228;
                    makeText6.onResize();
                }
            }
        }
    }

    public function showGeneral(): Void {
        var var82: Float;
        var n: Float;
        var var33: Int;
        var var48: String = GetText.inlineL113(Lang.t, "Nombre total de parties", null);
        var userStatsRuns: Dynamic = pr.Game.ME.user.userStats.runs;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        var childrenLength: Int = this.fContent.children.length;
        var var14: Int = 1;
        if (var14 < childrenLength) {
            var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var54: Int = Std.int(this.get_pixelScale() * cast(v02, Float));
            var properties: h2d.Flow.FlowProperties = this.fContent.getProperties(flow);
            var14 = -var54;
            properties.paddingTop = var14;
        }
        var makeText2: Text = Assets.makeText(var48, null, true, flow);
        var var62: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties2: h2d.Flow.FlowProperties = flow.getProperties(makeText2);
        var var64: Null<Int> = var62;
        properties2.minWidth = var64;
        var14 = cast(var64, Int);
        var var65: Float = var14;
        makeText2.maxWidthWanted = var65;
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsRuns) + "@PE}"), null, true, flow);
        var userStatsRuns2: Int = pr.Game.ME.user.userStats.runs;
        var14 = 0;
        if (userStatsRuns2 == var14) {
            var82 = 0.0;
        } else {
            var82 = pr.Game.ME.user.userStats.runsCompleted / pr.Game.ME.user.userStats.runs;
        }
        var var96: Float = var82 * 100.0;
        if (0 >= 2) {
            var14 = Std.int((var96 > 0.0 ? var96 + 0.5 : (var96 < 0.0 ? var96 - 0.5 : 0.0)));
            var var101: Float = var14;
            n = var101;
        } else {
            var var104: Float = Math.pow(10.0, cast 2);
            var var105: Float = var96 * var104;
            var14 = Std.int((var96 * var104 > 0.0 ? var105 + 0.5 : (var105 < 0.0 ? var105 - 0.5 : 0.0)));
            var var109: Float = var14;
            n = var109 / var104;
        }
        var var115: String = GetText.inlineL113(Lang.t, "Nombre total de parties terminées", null);
        var14 = pr.Game.ME.user.userStats.runsCompleted;
        var var37: hl.Ref<Int> = new hl.Ref(var14);
        var var38: hl.Bytes = Native.n6267_itos(var14, var37);
        var var122: String = (@:privateAccess String.__alloc__(var38, var14)) + " (";
        var var123: hl.Ref<Int> = new hl.Ref(var14);
        var var126: String = var122 + (@:privateAccess String.__alloc__(Native.n19131_ftos(n, var123), var14));
        var var129: Dynamic = var126 + "%)";
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        var14 = this.fContent.children.length;
        if (var14 > 1) {
            var v03: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var14 = Std.int(this.get_pixelScale() * cast(v03, Float));
            var properties3: h2d.Flow.FlowProperties = this.fContent.getProperties(flow2);
            var33 = -var14;
            properties3.paddingTop = var33;
        }
        var makeText3: Text = Assets.makeText(var115, null, true, flow2);
        var14 = cast(this.fContent.minWidth, Int);
        var var155: Float = var14;
        var14 = Std.int(var155 * 0.75);
        var properties4: h2d.Flow.FlowProperties = flow2.getProperties(makeText3);
        var var159: Null<Int> = var14;
        properties4.minWidth = var159;
        makeText3.maxWidthWanted = cast(var159, Int);
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var129) + "@PE}"), null, true, flow2);
        var fContent2: h2d.Flow = this.fContent;
        var assetsUi: SpriteLib = Assets.ui;
        var14 = 0;
        var hSprite: HSprite = new HSprite(assetsUi, "walterWhite", var14, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth11: Null<Bool> = null;
        if (zzSmooth11 != null) {
            hSprite.smooth = zzSmooth11;
        }
        hSprite.posChanged = true;
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.posChanged = true;
        hSprite.scaleY = pixelScale;
        var v04: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite.alpha = cast(v04, Float);
        var var203: String = GetText.inlineL113(Lang.t, "Plus grande quantité d'Or obtenue en même temps", null);
        var userStatsGreaterQuantityGold: Dynamic = pr.Game.ME.user.userStats.greaterQuantityGold;
        var flow3: h2d.Flow = new h2d.Flow(this.fContent);
        var33 = this.fContent.children.length;
        if (var33 > 1) {
            var v05: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var33 = Std.int(this.get_pixelScale() * cast(v05, Float));
            this.fContent.getProperties(flow3).paddingTop = -var33;
        }
        var makeText4: Text = Assets.makeText(var203, null, true, flow3);
        var33 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties5: h2d.Flow.FlowProperties = flow3.getProperties(makeText4);
        var var238: Null<Int> = var33;
        properties5.minWidth = var238;
        makeText4.maxWidthWanted = cast(var238, Int);
        makeText4.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGreaterQuantityGold) + "@PE}"), null, true, flow3);
        var var256: String = GetText.inlineL113(Lang.t, "Or total gagné", null);
        var userStatsGoldEarned: Dynamic = pr.Game.ME.user.userStats.goldEarned;
        var flow4: h2d.Flow = new h2d.Flow(this.fContent);
        var33 = this.fContent.children.length;
        if (var33 > 1) {
            var v06: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var33 = Std.int(this.get_pixelScale() * cast(v06, Float));
            this.fContent.getProperties(flow4).paddingTop = -var33;
        }
        var makeText5: Text = Assets.makeText(var256, null, true, flow4);
        var33 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties6: h2d.Flow.FlowProperties = flow4.getProperties(makeText5);
        var var291: Null<Int> = var33;
        properties6.minWidth = var291;
        makeText5.maxWidthWanted = cast(var291, Int);
        makeText5.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGoldEarned) + "@PE}"), null, true, flow4);
        var var309: String = GetText.inlineL113(Lang.t, "Or total dépensé", null);
        var userStatsGoldSpent: Dynamic = pr.Game.ME.user.userStats.goldSpent;
        var flow5: h2d.Flow = new h2d.Flow(this.fContent);
        var33 = this.fContent.children.length;
        if (var33 > 1) {
            var v07: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v07 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var33 = Std.int(this.get_pixelScale() * cast(v07, Float));
            this.fContent.getProperties(flow5).paddingTop = -var33;
        }
        var makeText6: Text = Assets.makeText(var309, null, true, flow5);
        var33 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties7: h2d.Flow.FlowProperties = flow5.getProperties(makeText6);
        var var344: Null<Int> = var33;
        properties7.minWidth = var344;
        makeText6.maxWidthWanted = cast(var344, Int);
        makeText6.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGoldSpent) + "@PE}"), null, true, flow5);
        var fContent3: h2d.Flow = this.fContent;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent3 != null) {
            fContent3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth12: Null<Bool> = null;
        if (zzSmooth12 != null) {
            hSprite2.smooth = zzSmooth12;
        }
        hSprite2.posChanged = true;
        hSprite2.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale2: Float = this.get_pixelScale();
        hSprite2.posChanged = true;
        hSprite2.scaleY = pixelScale2;
        var v08: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v08 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite2.alpha = cast(v08, Float);
        var var395: String = GetText.inlineL113(Lang.t, "Plus grande quantité de Cellules obtenue en même temps", null);
        var userStatsGreaterQuantityCell: Dynamic = pr.Game.ME.user.userStats.greaterQuantityCell;
        var flow6: h2d.Flow = new h2d.Flow(this.fContent);
        var var44: Int = this.fContent.children.length;
        if (var44 > 1) {
            var v09: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v09 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var44 = Std.int(this.get_pixelScale() * cast(v09, Float));
            this.fContent.getProperties(flow6).paddingTop = -var44;
        }
        var makeText7: Text = Assets.makeText(var395, null, true, flow6);
        var44 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties8: h2d.Flow.FlowProperties = flow6.getProperties(makeText7);
        var var432: Null<Int> = var44;
        properties8.minWidth = var432;
        makeText7.maxWidthWanted = cast(var432, Int);
        makeText7.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGreaterQuantityCell) + "@PE}"), null, true, flow6);
        var var451: String = GetText.inlineL113(Lang.t, "Cellules gagnées", null);
        var userStatsCellsEarned: Dynamic = pr.Game.ME.user.userStats.cellsEarned;
        var flow7: h2d.Flow = new h2d.Flow(this.fContent);
        var44 = this.fContent.children.length;
        if (var44 > 1) {
            var v010: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v010 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var44 = Std.int(this.get_pixelScale() * cast(v010, Float));
            this.fContent.getProperties(flow7).paddingTop = -var44;
        }
        var makeText8: Text = Assets.makeText(var451, null, true, flow7);
        var44 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties9: h2d.Flow.FlowProperties = flow7.getProperties(makeText8);
        var var488: Null<Int> = var44;
        properties9.minWidth = var488;
        makeText8.maxWidthWanted = cast(var488, Int);
        makeText8.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCellsEarned) + "@PE}"), null, true, flow7);
        var var507: String = GetText.inlineL113(Lang.t, "Cellules dépensées", null);
        var userStatsCellsSpent: Dynamic = pr.Game.ME.user.userStats.cellsSpent;
        var flow8: h2d.Flow = new h2d.Flow(this.fContent);
        var44 = this.fContent.children.length;
        if (var44 > 1) {
            var v011: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v011 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var44 = Std.int(this.get_pixelScale() * cast(v011, Float));
            this.fContent.getProperties(flow8).paddingTop = -var44;
        }
        var makeText9: Text = Assets.makeText(var507, null, true, flow8);
        var44 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties10: h2d.Flow.FlowProperties = flow8.getProperties(makeText9);
        var var544: Null<Int> = var44;
        properties10.minWidth = var544;
        makeText9.maxWidthWanted = cast(var544, Int);
        makeText9.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCellsSpent) + "@PE}"), null, true, flow8);
        var fContent4: h2d.Flow = this.fContent;
        var hSprite3: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent4 != null) {
            fContent4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth13: Null<Bool> = null;
        if (zzSmooth13 != null) {
            hSprite3.smooth = zzSmooth13;
        }
        hSprite3.posChanged = true;
        hSprite3.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale3: Float = this.get_pixelScale();
        hSprite3.posChanged = true;
        hSprite3.scaleY = pixelScale3;
        var v012: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v012 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite3.alpha = cast(v012, Float);
        var var598: String = GetText.inlineL113(Lang.t, "Téléportations utilisés", null);
        var userStatsTeleportation: Dynamic = pr.Game.ME.user.userStats.teleportation;
        var flow9: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            var v013: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v013 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var624: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
            this.fContent.getProperties(flow9).paddingTop = -var624;
        }
        var makeText10: Text = Assets.makeText(var598, null, true, flow9);
        var var638: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties11: h2d.Flow.FlowProperties = flow9.getProperties(makeText10);
        var var640: Null<Int> = var638;
        properties11.minWidth = var640;
        makeText10.maxWidthWanted = cast(var640, Int);
        makeText10.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsTeleportation) + "@PE}"), null, true, flow9);
        var var659: String = GetText.inlineL113(Lang.t, "Soins utilisés", null);
        var userStatsHealUsed: Dynamic = pr.Game.ME.user.userStats.healUsed;
        var flow10: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            var v014: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v014 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var685: Int = Std.int(this.get_pixelScale() * cast(v014, Float));
            this.fContent.getProperties(flow10).paddingTop = -var685;
        }
        var makeText11: Text = Assets.makeText(var659, null, true, flow10);
        var var699: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties12: h2d.Flow.FlowProperties = flow10.getProperties(makeText11);
        var var701: Null<Int> = var699;
        properties12.minWidth = var701;
        makeText11.maxWidthWanted = cast(var701, Int);
        makeText11.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsHealUsed) + "@PE}"), null, true, flow10);
        var var720: String = GetText.inlineL113(Lang.t, "Malédictions survécues", null);
        var userStatsCurseSurvived: Dynamic = pr.Game.ME.user.userStats.curseSurvived;
        var flow11: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            var v015: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v015 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var746: Int = Std.int(this.get_pixelScale() * cast(v015, Float));
            this.fContent.getProperties(flow11).paddingTop = -var746;
        }
        var makeText12: Text = Assets.makeText(var720, null, true, flow11);
        var var760: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties13: h2d.Flow.FlowProperties = flow11.getProperties(makeText12);
        var var762: Null<Int> = var760;
        properties13.minWidth = var762;
        makeText12.maxWidthWanted = cast(var762, Int);
        makeText12.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCurseSurvived) + "@PE}"), null, true, flow11);
    }

    public function showExploration(): Void {
        var n: Float;
        var var41: Null<Int>;
        var var42: Int;
        var var251: Float;
        var var252: Float;
        var var253: Float;
        var var338: Null<Int>;
        var var347: Float;
        var var348: Float;
        var var349: Float;
        var npkS: Float;
        var var478: Null<Int>;
        var var49: Int;
        var var487: Float;
        var var488: Float;
        var var489: Float;
        var npkF: Float;
        var var509: Null<Int>;
        var var518: Float;
        var var519: Float;
        var var520: Float;
        var var716: Null<Int>;
        var var725: Float;
        var var726: Float;
        var var727: Float;
        var var747: Null<Int>;
        var var757: Float;
        var var758: Float;
        var var759: Float;
        var var56: String = GetText.inlineL113(Lang.t, "Coffres normaux ouverts", null);
        var userStatsNormalChestOpened: Dynamic = pr.Game.ME.user.userStats.normalChestOpened;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        var var6: Int = this.fContent.children.length;
        if (var6 > 1) {
            var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -var6;
        }
        var makeText2: Text = Assets.makeText(var56, null, true, flow);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText2);
        var var69: Null<Int> = var6;
        properties.minWidth = var69;
        makeText2.maxWidthWanted = cast(var69, Int);
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsNormalChestOpened) + "@PE}"), null, true, flow);
        var var87: String = GetText.inlineL113(Lang.t, "Coffres maudits ouverts", null);
        var userStatsCursedChestOpened: Dynamic = pr.Game.ME.user.userStats.cursedChestOpened;
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        var6 = this.fContent.children.length;
        if (var6 > 1) {
            var v03: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var6 = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow2).paddingTop = -var6;
        }
        var makeText3: Text = Assets.makeText(var87, null, true, flow2);
        var6 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties2: h2d.Flow.FlowProperties = flow2.getProperties(makeText3);
        var var124: Null<Int> = var6;
        properties2.minWidth = var124;
        makeText3.maxWidthWanted = cast(var124, Int);
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCursedChestOpened) + "@PE}"), null, true, flow2);
        var fContent2: h2d.Flow = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth14: Null<Bool> = null;
        if (zzSmooth14 != null) {
            hSprite.smooth = zzSmooth14;
        }
        hSprite.posChanged = true;
        var fContentMinWidth: Int = cast(this.fContent.minWidth, Int);
        var var39: Int = this.fContent.paddingLeft;
        var39 *= 2;
        var var151: Int = fContentMinWidth - var39;
        hSprite.scaleX = var151;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.posChanged = true;
        hSprite.scaleY = pixelScale;
        var v04: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite.alpha = cast(v04, Float);
        var var170: String = GetText.inlineL113(Lang.t, "Portails secrets ouverts", null);
        var userStatsSecretPortalOpened: Dynamic = pr.Game.ME.user.userStats.secretPortalOpened;
        var flow3: h2d.Flow = new h2d.Flow(this.fContent);
        var childrenLength: Int = this.fContent.children.length;
        var39 = 1;
        if (var39 < childrenLength) {
            var v05: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var195: Int = Std.int(this.get_pixelScale() * cast(v05, Float));
            var properties3: h2d.Flow.FlowProperties = this.fContent.getProperties(flow3);
            var39 = -var195;
            properties3.paddingTop = var39;
        }
        var makeText4: Text = Assets.makeText(var170, null, true, flow3);
        var var208: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties4: h2d.Flow.FlowProperties = flow3.getProperties(makeText4);
        var var210: Null<Int> = var208;
        properties4.minWidth = var210;
        var39 = cast(var210, Int);
        var var211: Float = var39;
        makeText4.maxWidthWanted = var211;
        makeText4.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsSecretPortalOpened) + "@PE}"), null, true, flow3);
        var userStatsChallengeSucceded: Int = pr.Game.ME.user.userStats.challengeSucceded;
        var39 = pr.Game.ME.user.userStats.challengeFailed;
        var challengeDone: Int = userStatsChallengeSucceded + var39;
        if (challengeDone == 0) {
            n = 0.0;
        } else {
            var39 = pr.Game.ME.user.userStats.challengeSucceded;
            var var239: Float = var39;
            var var242: Float = var239 / challengeDone * 100.0;
            var39 = 1;
            var var243: Null<Int> = var39;
            if (var243 == null) {
                var39 = 2;
                var41 = var39;
                var243 = var41;
            }
            var39 = cast(var243, Int);
            var42 = 0;
            if (var42 >= var39) {
                n = Std.int((var242 > 0.0 ? var242 + 0.5 : (var242 < 0.0 ? var242 - 0.5 : 0.0)));
            } else {
                var251 = var39;
                var252 = Math.pow(10.0, var251);
                var253 = var242 * var252;
                n = Std.int((var242 * var252 > 0.0 ? var253 + 0.5 : (var253 < 0.0 ? var253 - 0.5 : 0.0))) / var252;
            }
        }
        var var264: String = GetText.inlineL113(Lang.t, "Défis de portail secret réussis", null);
        var39 = pr.Game.ME.user.userStats.challengeSucceded;
        var var269: hl.Ref<Int> = new hl.Ref(var39);
        var var46: hl.Bytes = Native.n6267_itos(var39, var269);
        var var272: String = (@:privateAccess String.__alloc__(var46, var39)) + " (";
        var var273: hl.Ref<Int> = new hl.Ref(var39);
        var var276: String = var272 + (@:privateAccess String.__alloc__(Native.n19131_ftos(n, var273), var39));
        var var279: Dynamic = var276 + "%)";
        var flow4: h2d.Flow = new h2d.Flow(this.fContent);
        var39 = this.fContent.children.length;
        if (var39 > 1) {
            var v06: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var39 = Std.int(this.get_pixelScale() * cast(v06, Float));
            var properties5: h2d.Flow.FlowProperties = this.fContent.getProperties(flow4);
            var var300: Int = -var39;
            properties5.paddingTop = var300;
        }
        var makeText5: Text = Assets.makeText(var264, null, true, flow4);
        var39 = cast(this.fContent.minWidth, Int);
        var var307: Float = var39;
        var39 = Std.int(var307 * 0.75);
        var properties6: h2d.Flow.FlowProperties = flow4.getProperties(makeText5);
        var var311: Null<Int> = var39;
        properties6.minWidth = var311;
        makeText5.maxWidthWanted = cast(var311, Int);
        makeText5.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var279) + "@PE}"), null, true, flow4);
        if (challengeDone == 0) {
            n = 0.0;
        } else {
            var39 = pr.Game.ME.user.userStats.challengeFailed;
            var var332: Float = var39;
            var var336: Float = var332 / challengeDone * 100.0;
            var39 = 1;
            var var337: Null<Int> = var39;
            if (var337 == null) {
                var39 = 2;
                var338 = var39;
                var337 = var338;
            }
            var39 = cast(var337, Int);
            var42 = 0;
            if (var42 >= var39) {
                n = Std.int((var336 > 0.0 ? var336 + 0.5 : (var336 < 0.0 ? var336 - 0.5 : 0.0)));
            } else {
                var347 = var39;
                var348 = Math.pow(10.0, var347);
                var349 = var336 * var348;
                n = Std.int((var336 * var348 > 0.0 ? var349 + 0.5 : (var349 < 0.0 ? var349 - 0.5 : 0.0))) / var348;
            }
        }
        var var361: String = GetText.inlineL113(Lang.t, "Défis de portail secret ratés", null);
        var39 = pr.Game.ME.user.userStats.challengeFailed;
        var var366: hl.Ref<Int> = new hl.Ref(var39);
        var var367: hl.Bytes = Native.n6267_itos(var39, var366);
        var var370: String = (@:privateAccess String.__alloc__(var367, var39)) + " (";
        var var371: hl.Ref<Int> = new hl.Ref(var39);
        var var374: String = var370 + (@:privateAccess String.__alloc__(Native.n19131_ftos(n, var371), var39));
        var var377: Dynamic = var374 + "%)";
        var flow5: h2d.Flow = new h2d.Flow(this.fContent);
        var39 = this.fContent.children.length;
        if (var39 > 1) {
            var v07: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v07 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var39 = Std.int(this.get_pixelScale() * cast(v07, Float));
            var properties7: h2d.Flow.FlowProperties = this.fContent.getProperties(flow5);
            var var398: Int = -var39;
            properties7.paddingTop = var398;
        }
        var makeText6: Text = Assets.makeText(var361, null, true, flow5);
        var39 = cast(this.fContent.minWidth, Int);
        var var405: Float = var39;
        var39 = Std.int(var405 * 0.75);
        var properties8: h2d.Flow.FlowProperties = flow5.getProperties(makeText6);
        var var409: Null<Int> = var39;
        properties8.minWidth = var409;
        makeText6.maxWidthWanted = cast(var409, Int);
        makeText6.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var377) + "@PE}"), null, true, flow5);
        var fContent3: h2d.Flow = this.fContent;
        var assetsUi: SpriteLib = Assets.ui;
        var39 = 0;
        var hSprite2: HSprite = new HSprite(assetsUi, "walterWhite", var39, null);
        if (fContent3 != null) {
            fContent3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth15: Null<Bool> = null;
        if (zzSmooth15 != null) {
            hSprite2.smooth = zzSmooth15;
        }
        hSprite2.posChanged = true;
        var fContentMinWidth2: Int = cast(this.fContent.minWidth, Int);
        var42 = this.fContent.paddingLeft;
        var42 *= 2;
        var var442: Int = fContentMinWidth2 - var42;
        hSprite2.scaleX = var442;
        var pixelScale2: Float = this.get_pixelScale();
        hSprite2.posChanged = true;
        hSprite2.scaleY = pixelScale2;
        var v08: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v08 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite2.alpha = cast(v08, Float);
        var userStatsTimedDoorChallSucceeded: Int = pr.Game.ME.user.userStats.timedDoorChallSucceeded;
        var42 = pr.Game.ME.user.userStats.timedDoorChallFailed;
        var npk: Int = userStatsTimedDoorChallSucceeded + var42;
        if (npk == 0) {
            npkS = 0.0;
        } else {
            var42 = pr.Game.ME.user.userStats.timedDoorChallSucceeded;
            var var472: Float = var42;
            var var476: Float = var472 / npk * 100.0;
            var42 = 1;
            var var477: Null<Int> = var42;
            if (var477 == null) {
                var42 = 2;
                var478 = var42;
                var477 = var478;
            }
            var42 = cast(var477, Int);
            var49 = 0;
            if (var49 >= var42) {
                npkS = Std.int((var476 > 0.0 ? var476 + 0.5 : (var476 < 0.0 ? var476 - 0.5 : 0.0)));
            } else {
                var487 = var42;
                var488 = Math.pow(10.0, var487);
                var489 = var476 * var488;
                npkS = Std.int((var476 * var488 > 0.0 ? var489 + 0.5 : (var489 < 0.0 ? var489 - 0.5 : 0.0))) / var488;
            }
        }
        if (npk == 0) {
            npkF = 0.0;
        } else {
            var42 = pr.Game.ME.user.userStats.timedDoorChallFailed;
            var var503: Float = var42;
            var var507: Float = var503 / npk * 100.0;
            var42 = 1;
            var var508: Null<Int> = var42;
            if (var508 == null) {
                var42 = 2;
                var509 = var42;
                var508 = var509;
            }
            var42 = cast(var508, Int);
            var49 = 0;
            if (var49 >= var42) {
                npkF = Std.int((var507 > 0.0 ? var507 + 0.5 : (var507 < 0.0 ? var507 - 0.5 : 0.0)));
            } else {
                var518 = var42;
                var519 = Math.pow(10.0, var518);
                var520 = var507 * var519;
                npkF = Std.int((var507 * var519 > 0.0 ? var520 + 0.5 : (var520 < 0.0 ? var520 - 0.5 : 0.0))) / var519;
            }
        }
        var var532: String = GetText.inlineL113(Lang.t, "Défis de porte chronométré réussis", null);
        var42 = pr.Game.ME.user.userStats.timedDoorChallSucceeded;
        var var537: hl.Ref<Int> = new hl.Ref(var42);
        var var538: hl.Bytes = Native.n6267_itos(var42, var537);
        var var541: String = (@:privateAccess String.__alloc__(var538, var42)) + " (";
        var var542: hl.Ref<Int> = new hl.Ref(var42);
        var var545: String = var541 + (@:privateAccess String.__alloc__(Native.n19131_ftos(npkS, var542), var42));
        var var548: Dynamic = var545 + "%)";
        var flow6: h2d.Flow = new h2d.Flow(this.fContent);
        var42 = this.fContent.children.length;
        if (var42 > 1) {
            var v09: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v09 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var42 = Std.int(this.get_pixelScale() * cast(v09, Float));
            var properties9: h2d.Flow.FlowProperties = this.fContent.getProperties(flow6);
            var var569: Int = -var42;
            properties9.paddingTop = var569;
        }
        var makeText7: Text = Assets.makeText(var532, null, true, flow6);
        var42 = cast(this.fContent.minWidth, Int);
        var var576: Float = var42;
        var42 = Std.int(var576 * 0.75);
        var properties10: h2d.Flow.FlowProperties = flow6.getProperties(makeText7);
        var var580: Null<Int> = var42;
        properties10.minWidth = var580;
        makeText7.maxWidthWanted = cast(var580, Int);
        makeText7.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var548) + "@PE}"), null, true, flow6);
        var var599: String = GetText.inlineL113(Lang.t, "Défis de porte chronométré ratés", null);
        var42 = pr.Game.ME.user.userStats.timedDoorChallFailed;
        var var604: hl.Ref<Int> = new hl.Ref(var42);
        var var605: hl.Bytes = Native.n6267_itos(var42, var604);
        var var608: String = (@:privateAccess String.__alloc__(var605, var42)) + " (";
        var var609: hl.Ref<Int> = new hl.Ref(var42);
        var var612: String = var608 + (@:privateAccess String.__alloc__(Native.n19131_ftos(npkF, var609), var42));
        var var615: Dynamic = var612 + "%)";
        var flow7: h2d.Flow = new h2d.Flow(this.fContent);
        var42 = this.fContent.children.length;
        if (var42 > 1) {
            var v010: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v010 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var42 = Std.int(this.get_pixelScale() * cast(v010, Float));
            var properties11: h2d.Flow.FlowProperties = this.fContent.getProperties(flow7);
            var var636: Int = -var42;
            properties11.paddingTop = var636;
        }
        var makeText8: Text = Assets.makeText(var599, null, true, flow7);
        var42 = cast(this.fContent.minWidth, Int);
        var var643: Float = var42;
        var42 = Std.int(var643 * 0.75);
        var properties12: h2d.Flow.FlowProperties = flow7.getProperties(makeText8);
        var var647: Null<Int> = var42;
        properties12.minWidth = var647;
        makeText8.maxWidthWanted = cast(var647, Int);
        makeText8.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var615) + "@PE}"), null, true, flow7);
        var fContent4: h2d.Flow = this.fContent;
        var assetsUi2: SpriteLib = Assets.ui;
        var42 = 0;
        var hSprite3: HSprite = new HSprite(assetsUi2, "walterWhite", var42, null);
        if (fContent4 != null) {
            fContent4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth16: Null<Bool> = null;
        if (zzSmooth16 != null) {
            hSprite3.smooth = zzSmooth16;
        }
        hSprite3.posChanged = true;
        var fContentMinWidth3: Int = cast(this.fContent.minWidth, Int);
        var49 = this.fContent.paddingLeft;
        var49 *= 2;
        var var680: Int = fContentMinWidth3 - var49;
        hSprite3.scaleX = var680;
        var pixelScale3: Float = this.get_pixelScale();
        hSprite3.posChanged = true;
        hSprite3.scaleY = pixelScale3;
        var v011: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v011 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite3.alpha = cast(v011, Float);
        var userStatsPerfectKillsChallSucceeded: Int = pr.Game.ME.user.userStats.perfectKillsChallSucceeded;
        var49 = pr.Game.ME.user.userStats.perfectKillsChallFailed;
        npk = userStatsPerfectKillsChallSucceeded + var49;
        if (npk == 0) {
            npkS = 0.0;
        } else {
            var49 = pr.Game.ME.user.userStats.perfectKillsChallSucceeded;
            var var710: Float = var49;
            var var714: Float = var710 / npk * 100.0;
            var49 = 1;
            var var715: Null<Int> = var49;
            if (var715 == null) {
                var49 = 2;
                var716 = var49;
                var715 = var716;
            }
            var49 = cast(var715, Int);
            if (var49 <= 0) {
                npkS = Std.int((var714 > 0.0 ? var714 + 0.5 : (var714 < 0.0 ? var714 - 0.5 : 0.0)));
            } else {
                var725 = var49;
                var726 = Math.pow(10.0, var725);
                var727 = var714 * var726;
                npkS = Std.int((var714 * var726 > 0.0 ? var727 + 0.5 : (var727 < 0.0 ? var727 - 0.5 : 0.0))) / var726;
            }
        }
        if (npk == 0) {
            npkF = 0.0;
        } else {
            var49 = pr.Game.ME.user.userStats.perfectKillsChallFailed;
            var var741: Float = var49;
            var var745: Float = var741 / npk * 100.0;
            var49 = 1;
            var var746: Null<Int> = var49;
            if (var746 == null) {
                var49 = 2;
                var747 = var49;
                var746 = var747;
            }
            var49 = cast(var746, Int);
            if (var49 <= 0) {
                npkF = Std.int((var745 > 0.0 ? var745 + 0.5 : (var745 < 0.0 ? var745 - 0.5 : 0.0)));
            } else {
                var757 = var49;
                var758 = Math.pow(10.0, var757);
                var759 = var745 * var758;
                npkF = Std.int((var745 * var758 > 0.0 ? var759 + 0.5 : (var759 < 0.0 ? var759 - 0.5 : 0.0))) / var758;
            }
        }
        var var771: String = GetText.inlineL113(Lang.t, "Défis de porte de perfection réussis", null);
        var49 = pr.Game.ME.user.userStats.perfectKillsChallSucceeded;
        var var776: hl.Ref<Int> = new hl.Ref(var49);
        var var777: hl.Bytes = Native.n6267_itos(var49, var776);
        var var780: String = (@:privateAccess String.__alloc__(var777, var49)) + " (";
        var var781: hl.Ref<Int> = new hl.Ref(var49);
        var var784: String = var780 + (@:privateAccess String.__alloc__(Native.n19131_ftos(npkS, var781), var49));
        var var787: Dynamic = var784 + "%)";
        var flow8: h2d.Flow = new h2d.Flow(this.fContent);
        var49 = this.fContent.children.length;
        if (var49 > 1) {
            var v012: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v012 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var49 = Std.int(this.get_pixelScale() * cast(v012, Float));
            var properties13: h2d.Flow.FlowProperties = this.fContent.getProperties(flow8);
            var var808: Int = -var49;
            properties13.paddingTop = var808;
        }
        var makeText9: Text = Assets.makeText(var771, null, true, flow8);
        var49 = cast(this.fContent.minWidth, Int);
        var var815: Float = var49;
        var49 = Std.int(var815 * 0.75);
        var properties14: h2d.Flow.FlowProperties = flow8.getProperties(makeText9);
        var var819: Null<Int> = var49;
        properties14.minWidth = var819;
        makeText9.maxWidthWanted = cast(var819, Int);
        makeText9.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var787) + "@PE}"), null, true, flow8);
        var var838: String = GetText.inlineL113(Lang.t, "Défis de porte de perfection ratés", null);
        var49 = pr.Game.ME.user.userStats.perfectKillsChallFailed;
        var var843: hl.Ref<Int> = new hl.Ref(var49);
        var var844: hl.Bytes = Native.n6267_itos(var49, var843);
        var var847: String = (@:privateAccess String.__alloc__(var844, var49)) + " (";
        var var848: hl.Ref<Int> = new hl.Ref(var49);
        var var851: String = var847 + (@:privateAccess String.__alloc__(Native.n19131_ftos(npkF, var848), var49));
        var var854: Dynamic = var851 + "%)";
        var flow9: h2d.Flow = new h2d.Flow(this.fContent);
        var49 = this.fContent.children.length;
        if (var49 > 1) {
            var v013: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v013 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var49 = Std.int(this.get_pixelScale() * cast(v013, Float));
            var properties15: h2d.Flow.FlowProperties = this.fContent.getProperties(flow9);
            var var875: Int = -var49;
            properties15.paddingTop = var875;
        }
        var makeText10: Text = Assets.makeText(var838, null, true, flow9);
        var49 = cast(this.fContent.minWidth, Int);
        var var882: Float = var49;
        var49 = Std.int(var882 * 0.75);
        var properties16: h2d.Flow.FlowProperties = flow9.getProperties(makeText10);
        var var886: Null<Int> = var49;
        properties16.minWidth = var886;
        makeText10.maxWidthWanted = cast(var886, Int);
        makeText10.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var854) + "@PE}"), null, true, flow9);
    }

    public function showBiomes(): Void {
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var l: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var langT: GetText;
        var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var name2: String;
        var get3: String;
        var bReached: Dynamic;
        var flow: h2d.Flow;
        var v02: Null<Float>;
        var var59: Int;
        var makeText2: Text;
        var var68: Int;
        var properties: h2d.Flow.FlowProperties;
        var var70: Null<Int>;
        for (b in pr.Game.ME.user.userStats.biomes) {
            dataLevel = Data.level;
            byId2 = dataLevel.byId;
            l = dataLevel.byId.get(b.id);
            if (l == null || l.group != 0) {
                continue;
            }
            langT = Lang.t;
            dataLevel2 = Data.level;
            byId3 = dataLevel2.byId;
            get2 = dataLevel2.byId.get(b.id);
            name2 = get2.name;
            get3 = langT.get(get2.name, null);
            bReached = b.reached;
            flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                v02 = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "st_counterReducing";
                }
                var59 = Std.int(this.get_pixelScale() * cast(v02, Float));
                this.fContent.getProperties(flow).paddingTop = -var59;
            }
            makeText2 = Assets.makeText(get3, null, true, flow);
            var68 = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            properties = flow.getProperties(makeText2);
            var70 = var68;
            properties.minWidth = var70;
            makeText2.maxWidthWanted = cast(var70, Int);
            makeText2.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(bReached) + "@PE}"), null, true, flow);
        }
    }

    public function showMonster(): Void {
        var msId: String;
        var msKilled: Int;
        var msKilledBy: Int;
        var var44: HSprite = cast null;
        var hSprite: HSprite = cast null;
        var pivot2: SpritePivot = cast null;
        var fContent2: h2d.Flow;
        var hSprite2: HSprite;
        var pivot3: SpritePivot;
        var pixelScale: Float;
        var v04: Null<Float>;
        var flow4: h2d.Flow;
        var flow5: h2d.Flow;
        var var238: Float;
        var flow6: h2d.Flow;
        var get2: String;
        var minWidth2: Int;
        var flow2: h2d.Flow;
        var makeText4: Text;
        var var297: Int;
        var properties3: h2d.Flow.FlowProperties;
        var var299: Null<Int>;
        var get3: String;
        var minWidth3: Int;
        var flow7: h2d.Flow;
        var makeText5: Text;
        var var336: Int;
        var properties4: h2d.Flow.FlowProperties;
        var var338: Null<Int>;
        var n: Int = 0;
        for (m1 in pr.Game.ME.user.userStats.monsters) {
            n += m1.killed;
        }
        var langT: GetText = Lang.t;
        var var67: String = GetText.inlineL113(langT, "Total de monstres occis", null);
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var74: Int = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -var74;
        }
        var makeText2: Text = Assets.makeText(var67, null, true, flow);
        var var83: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText2);
        var var85: Null<Int> = var83;
        properties.minWidth = var85;
        makeText2.maxWidthWanted = cast(var85, Int);
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(n) + "@PE}"), null, true, flow);
        var langT2: GetText = Lang.t;
        var var102: String = GetText.inlineL113(langT2, "Total de monstres élites occis", null);
        var var103: Int = 0;
        for (var12 in pr.Game.ME.user.userStats.monsters) {
            var103 += var12.elites;
        }
        var flow3: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            var v03: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var132: Int = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow3).paddingTop = -var132;
        }
        var makeText3: Text = Assets.makeText(var102, null, true, flow3);
        var var146: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties2: h2d.Flow.FlowProperties = flow3.getProperties(makeText3);
        var var148: Null<Int> = var146;
        properties2.minWidth = var148;
        makeText3.maxWidthWanted = cast(var148, Int);
        makeText3.onResize();
        var langT3: GetText = Lang.t;
        var var13: Dynamic = var103;
        Assets.makeText(langT3.untranslated("{" + Std.string(var13) + "@PE}"), null, true, flow3);
        for (m in (cast (cast (Data.mob.all)) : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>)) {
            if (m.active) {
                for (ms in pr.Game.ME.user.userStats.monsters) {
                    if (ms.id == m.id && !cast(m.props.hideInStatPanel, Bool) && !tool.DLC.mobIsPressHidden(m.id)) {
                        msId = ms.id;
                        msKilled = ms.killed;
                        msKilledBy = ms.killedBy;
                        var44 = null;
                        try {
                            hSprite = new HSprite(Assets.lib.get("atlas/monsters.atlas"), msId, 0, null);
                            var zzParent2: h2d.Object<Dynamic> = null;
                            if (zzParent2 != null) {
                                zzParent2.addChild(hSprite);
                            }
                            pivot2 = hSprite.pivot;
                            pivot2.centerFactorX = 0.0;
                            pivot2.centerFactorY = 0.0;
                            pivot2.usingFactor = true;
                            pivot2.isUndefined = false;
                            var zzSmooth17: Null<Bool> = null;
                            if (zzSmooth17 != null) {
                                hSprite.smooth = zzSmooth17;
                            }
                            var44 = hSprite;
                        } catch (var13:Dynamic) {
                        }
                        fContent2 = this.fContent;
                        hSprite2 = new HSprite(Assets.ui, "walterWhite", 0, null);
                        if (fContent2 != null) {
                            fContent2.addChild(hSprite2);
                        }
                        pivot3 = hSprite2.pivot;
                        pivot3.centerFactorX = 0.0;
                        pivot3.centerFactorY = 0.0;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                        var zzSmooth18: Null<Bool> = null;
                        if (zzSmooth18 != null) {
                            hSprite2.smooth = zzSmooth18;
                        }
                        hSprite2.posChanged = true;
                        hSprite2.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
                        pixelScale = this.get_pixelScale();
                        hSprite2.posChanged = true;
                        hSprite2.scaleY = pixelScale;
                        v04 = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v04 == null) {
                            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
                        }
                        hSprite2.alpha = cast(v04, Float);
                        flow4 = new h2d.Flow(this.fContent);
                        flow4.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow5 = new h2d.Flow(flow4);
                        flow5.set_horizontalAlign(h2d.FlowAlign.Middle);
                        flow5.set_verticalAlign(h2d.FlowAlign.Middle);
                        if (var44 != null) {
                            var238 = this.get_pixelScale() * 0.5;
                            var44.posChanged = true;
                            var44.scaleX = var238;
                            var44.posChanged = true;
                            var44.scaleY = var238;
                            flow5.addChild(var44);
                        }
                        flow5.set_minWidth(flow5.set_maxWidth(Std.int(cast(this.fContent.minWidth, Int) * 0.25)));
                        flow5.set_minHeight(Std.int(this.get_pixelScale()));
                        flow5.reflow();
                        flow6 = new h2d.Flow(flow4);
                        flow6.set_isVertical(true);
                        flow6.set_verticalSpacing(Std.int(this.get_pixelScale() * 3.0));
                        Assets.makeText(Lang.t.get((cast Data.mob.byId.get(msId) : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).name, null), Text.COLORS.get("MO"), true, flow6);
                        get2 = Lang.t.get("Que vous avez tué", null);
                        minWidth2 = cast(flow5.minWidth, Int);
                        flow2 = new h2d.Flow((flow6 != null ? flow6 : this.fContent));
                        makeText4 = Assets.makeText(get2, null, true, flow2);
                        var297 = Std.int(cast(this.fContent.minWidth, Int) * 0.75 - minWidth2);
                        properties3 = flow2.getProperties(makeText4);
                        var299 = var297;
                        properties3.minWidth = var299;
                        makeText4.maxWidthWanted = cast(var299, Int);
                        makeText4.onResize();
                        Assets.makeText(Lang.t.untranslated("{" + Std.string(msKilled) + "@PE}"), null, true, flow2);
                        get3 = Lang.t.get("Qui vous ont tué", null);
                        minWidth3 = cast(flow5.minWidth, Int);
                        flow7 = new h2d.Flow((flow6 != null ? flow6 : this.fContent));
                        makeText5 = Assets.makeText(get3, null, true, flow7);
                        var336 = Std.int(cast(this.fContent.minWidth, Int) * 0.75 - minWidth3);
                        properties4 = flow7.getProperties(makeText5);
                        var338 = var336;
                        properties4.minWidth = var338;
                        makeText5.maxWidthWanted = cast(var338, Int);
                        makeText5.onResize();
                        Assets.makeText(Lang.t.untranslated("{" + Std.string(msKilledBy) + "@PE}"), null, true, flow7);
                        flow6.reflow();
                        flow4.reflow();
                    }
                }
            }
        }
    }

    public function showDeath(): Void {
        var var15: Int;
        var killedBy2: Int;
        var var162: Float;
        var var40: Int;
        var var174: MonsterStat;
        var var177: Int;
        var prct: Float;
        var killedBy3: Int;
        var var274: Float;
        var var49: Int;
        var killedBy4: Int;
        var killedBy5: Int;
        var var401: Float;
        var var57: Int;
        var killedBy6: Int;
        var killedBy7: Int;
        var var529: Float;
        var var66: Int;
        var var549: MonsterStat;
        var var552: Int;
        var killedBy8: Int;
        var killedBy9: Int;
        var var772: Float;
        var killedBy10: Int;
        var var797: Int;
        var var89: String = GetText.inlineL113(Lang.t, "Morts", null);
        var userUserStats: UserStats = pr.Game.ME.user.userStats;
        var var98: Int = 0 + userUserStats.deathByTrapCL + userUserStats.deathByTrap + userUserStats.deathByFatalFall + userUserStats.deathByInfection + userUserStats.deathBySuicide;
        var var99: Int = 0;
        var monsters2: Array<MonsterStat> = cast userUserStats.monsters;
        while (true) {
            var15 = monsters2.length;
            if (var99 >= var15) {
                break;
            }
            var var16: MonsterStat = monsters2[var99];
            var99++;
            var15 = var16.killedBy;
            var var101: Int = var98 + var15;
            var98 = var101;
        }
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var109: Int = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -var109;
        }
        var makeText2: Text = Assets.makeText(var89, null, true, flow);
        var var118: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText2);
        var var120: Null<Int> = var118;
        properties.minWidth = var120;
        makeText2.maxWidthWanted = cast(var120, Int);
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var98) + "@PE}"), null, true, flow);
        var n: Int = 0;
        var var135: Int = 0;
        var userStatsMonsters: Array<MonsterStat> = cast pr.Game.ME.user.userStats.monsters;
        while (true) {
            var15 = userStatsMonsters.length;
            if (var135 >= var15) {
                break;
            }
            var m: MonsterStat = userStatsMonsters[var135];
            var135++;
            var15 = m.killedBy;
            var var143: Int = n + var15;
            n = var143;
        }
        var userUserStats3: UserStats = pr.Game.ME.user.userStats;
        var15 = userUserStats3.deathByTrapCL;
        var var149: Int = 0 + var15;
        var15 = userUserStats3.deathByTrap;
        var var150: Int = var149 + var15;
        var15 = userUserStats3.deathByFatalFall;
        var var151: Int = var150 + var15;
        var15 = userUserStats3.deathByInfection;
        var var152: Int = var151 + var15;
        var15 = userUserStats3.deathBySuicide;
        var var153: Int = var152 + var15;
        var var154: Int = var153;
        for (var158 in userUserStats3.monsters) {
            killedBy2 = var158.killedBy;
            var15 = var154 + var158.killedBy;
            var154 = var15;
        }
        var15 = 0;
        if (var154 == var15) {
            var162 = 0.0;
        } else {
            var userUserStats2: UserStats = pr.Game.ME.user.userStats;
            var15 = 0 + userUserStats2.deathByTrapCL;
            var15 += userUserStats2.deathByTrap;
            var15 += userUserStats2.deathByFatalFall;
            var15 += userUserStats2.deathByInfection;
            var15 += userUserStats2.deathBySuicide;
            var var172: Int = var15;
            var15 = 0;
            var monsters3: Array<MonsterStat> = cast userUserStats2.monsters;
            while (true) {
                var40 = monsters3.length;
                if (var15 >= var40) {
                    break;
                }
                var174 = monsters3[var15];
                var15++;
                var40 = var174.killedBy;
                var177 = var172 + var40;
                var172 = var177;
            }
            var162 = n / var172;
        }
        var var180: Float = var162 * 100.0;
        var var182: Null<Int> = 1;
        if (var182 == null) {
            var182 = 2;
        }
        var var184: Int = cast(var182, Int);
        if (var184 <= 0) {
            var15 = Std.int((var180 > 0.0 ? var180 + 0.5 : (var180 < 0.0 ? var180 - 0.5 : 0.0)));
            var var189: Float = var15;
            prct = var189;
        } else {
            var var192: Float = Math.pow(10.0, var184);
            var var193: Float = var180 * var192;
            var15 = Std.int((var180 * var192 > 0.0 ? var193 + 0.5 : (var193 < 0.0 ? var193 - 0.5 : 0.0)));
            var var197: Float = var15;
            prct = var197 / var192;
        }
        var var203: String = GetText.inlineL113(Lang.t, "Morts par un ennemi", null);
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        var15 = this.fContent.children.length;
        if (var15 > 1) {
            var v03: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var15 = Std.int(this.get_pixelScale() * cast(v03, Float));
            var properties2: h2d.Flow.FlowProperties = this.fContent.getProperties(flow2);
            var var224: Int = -var15;
            properties2.paddingTop = var224;
        }
        var makeText3: Text = Assets.makeText(var203, null, true, flow2);
        var15 = cast(this.fContent.minWidth, Int);
        var var231: Float = var15;
        var15 = Std.int(var231 * 0.75);
        var properties3: h2d.Flow.FlowProperties = flow2.getProperties(makeText3);
        var var235: Null<Int> = var15;
        properties3.minWidth = var235;
        makeText3.maxWidthWanted = cast(var235, Int);
        makeText3.onResize();
        var langT: GetText = Lang.t;
        var15 = n;
        var var46: hl.Ref<Int> = new hl.Ref(var15);
        var var47: hl.Bytes = Native.n6267_itos(var15, var46);
        var var242: String = (@:privateAccess String.__alloc__(var47, var15)) + " (";
        var var243: hl.Ref<Int> = new hl.Ref(var15);
        var var246: String = var242 + (@:privateAccess String.__alloc__(Native.n19131_ftos(prct, var243), var15));
        Assets.makeText(langT.untranslated("{" + Std.string(var246 + "%)") + "@PE}"), null, true, flow2);
        var userUserStats4: UserStats = pr.Game.ME.user.userStats;
        var15 = 0;
        var40 = userUserStats4.deathByTrapCL;
        var var262: Int = var15 + var40;
        var40 = userUserStats4.deathByTrap;
        var var263: Int = var262 + var40;
        var40 = userUserStats4.deathByFatalFall;
        var var264: Int = var263 + var40;
        var40 = userUserStats4.deathByInfection;
        var var265: Int = var264 + var40;
        var40 = userUserStats4.deathBySuicide;
        var var266: Int = var265 + var40;
        var15 = var266;
        for (var270 in userUserStats4.monsters) {
            killedBy3 = var270.killedBy;
            var40 = var15 + var270.killedBy;
            var15 = var40;
        }
        var40 = 0;
        if (var15 == var40) {
            var274 = 0.0;
        } else {
            var userStatsDeathByTrap: Int = pr.Game.ME.user.userStats.deathByTrap;
            var userUserStats5: UserStats = pr.Game.ME.user.userStats;
            var40 = 0;
            var49 = userUserStats5.deathByTrapCL;
            var var283: Int = var40 + var49;
            var49 = userUserStats5.deathByTrap;
            var var284: Int = var283 + var49;
            var49 = userUserStats5.deathByFatalFall;
            var var285: Int = var284 + var49;
            var49 = userUserStats5.deathByInfection;
            var var286: Int = var285 + var49;
            var49 = userUserStats5.deathBySuicide;
            var var287: Int = var286 + var49;
            var40 = var287;
            for (var291 in userUserStats5.monsters) {
                killedBy4 = var291.killedBy;
                var49 = var40 + var291.killedBy;
                var40 = var49;
            }
            var var296: Float = var40;
            var274 = userStatsDeathByTrap / var296;
        }
        var var298: Float = var274 * 100.0;
        var var300: Null<Int> = 1;
        if (var300 == null) {
            var300 = 2;
        }
        var var302: Int = cast(var300, Int);
        if (var302 <= 0) {
            var40 = Std.int((var298 > 0.0 ? var298 + 0.5 : (var298 < 0.0 ? var298 - 0.5 : 0.0)));
            var var308: Float = var40;
            prct = var308;
        } else {
            var var311: Float = Math.pow(10.0, var302);
            var var312: Float = var298 * var311;
            var40 = Std.int((var298 * var311 > 0.0 ? var312 + 0.5 : (var312 < 0.0 ? var312 - 0.5 : 0.0)));
            var var316: Float = var40;
            prct = var316 / var311;
        }
        var var322: String = GetText.inlineL113(Lang.t, "Morts par un piège", null);
        var40 = pr.Game.ME.user.userStats.deathByTrap;
        var var327: hl.Ref<Int> = new hl.Ref(var40);
        var var328: hl.Bytes = Native.n6267_itos(var40, var327);
        var var331: String = (@:privateAccess String.__alloc__(var328, var40)) + " (";
        var var332: hl.Ref<Int> = new hl.Ref(var40);
        var var335: String = var331 + (@:privateAccess String.__alloc__(Native.n19131_ftos(prct, var332), var40));
        var var338: Dynamic = var335 + "%)";
        var flow3: h2d.Flow = new h2d.Flow(this.fContent);
        var40 = this.fContent.children.length;
        if (var40 > 1) {
            var v04: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var40 = Std.int(this.get_pixelScale() * cast(v04, Float));
            var properties4: h2d.Flow.FlowProperties = this.fContent.getProperties(flow3);
            var var358: Int = -var40;
            properties4.paddingTop = var358;
        }
        var makeText4: Text = Assets.makeText(var322, null, true, flow3);
        var40 = cast(this.fContent.minWidth, Int);
        var var365: Float = var40;
        var40 = Std.int(var365 * 0.75);
        var properties5: h2d.Flow.FlowProperties = flow3.getProperties(makeText4);
        var var369: Null<Int> = var40;
        properties5.minWidth = var369;
        makeText4.maxWidthWanted = cast(var369, Int);
        makeText4.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var338) + "@PE}"), null, true, flow3);
        var userUserStats6: UserStats = pr.Game.ME.user.userStats;
        var40 = 0;
        var49 = userUserStats6.deathByTrapCL;
        var var388: Int = var40 + var49;
        var49 = userUserStats6.deathByTrap;
        var var389: Int = var388 + var49;
        var49 = userUserStats6.deathByFatalFall;
        var var390: Int = var389 + var49;
        var49 = userUserStats6.deathByInfection;
        var var391: Int = var390 + var49;
        var49 = userUserStats6.deathBySuicide;
        var var392: Int = var391 + var49;
        var40 = var392;
        for (var397 in userUserStats6.monsters) {
            killedBy5 = var397.killedBy;
            var49 = var40 + var397.killedBy;
            var40 = var49;
        }
        var49 = 0;
        if (var40 == var49) {
            var401 = 0.0;
        } else {
            var userStatsDeathByTrapCL: Int = pr.Game.ME.user.userStats.deathByTrapCL;
            var userUserStats7: UserStats = pr.Game.ME.user.userStats;
            var49 = 0;
            var57 = userUserStats7.deathByTrapCL;
            var var410: Int = var49 + var57;
            var57 = userUserStats7.deathByTrap;
            var var411: Int = var410 + var57;
            var57 = userUserStats7.deathByFatalFall;
            var var412: Int = var411 + var57;
            var57 = userUserStats7.deathByInfection;
            var var413: Int = var412 + var57;
            var57 = userUserStats7.deathBySuicide;
            var var414: Int = var413 + var57;
            var49 = var414;
            for (var418 in userUserStats7.monsters) {
                killedBy6 = var418.killedBy;
                var57 = var49 + var418.killedBy;
                var49 = var57;
            }
            var var423: Float = var49;
            var401 = userStatsDeathByTrapCL / var423;
        }
        var var425: Float = var401 * 100.0;
        var var427: Null<Int> = 1;
        if (var427 == null) {
            var427 = 2;
        }
        var var429: Int = cast(var427, Int);
        if (var429 <= 0) {
            var49 = Std.int((var425 > 0.0 ? var425 + 0.5 : (var425 < 0.0 ? var425 - 0.5 : 0.0)));
            var var435: Float = var49;
            prct = var435;
        } else {
            var var438: Float = Math.pow(10.0, var429);
            var var439: Float = var425 * var438;
            var49 = Std.int((var425 * var438 > 0.0 ? var439 + 0.5 : (var439 < 0.0 ? var439 - 0.5 : 0.0)));
            var var443: Float = var49;
            prct = var443 / var438;
        }
        var var449: String = GetText.inlineL113(Lang.t, "Morts dans une salle de Défi", null);
        var49 = pr.Game.ME.user.userStats.deathByTrapCL;
        var var454: hl.Ref<Int> = new hl.Ref(var49);
        var var455: hl.Bytes = Native.n6267_itos(var49, var454);
        var var458: String = (@:privateAccess String.__alloc__(var455, var49)) + " (";
        var var459: hl.Ref<Int> = new hl.Ref(var49);
        var var462: String = var458 + (@:privateAccess String.__alloc__(Native.n19131_ftos(prct, var459), var49));
        var var465: Dynamic = var462 + "%)";
        var flow4: h2d.Flow = new h2d.Flow(this.fContent);
        var49 = this.fContent.children.length;
        if (var49 > 1) {
            var v05: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var49 = Std.int(this.get_pixelScale() * cast(v05, Float));
            var properties6: h2d.Flow.FlowProperties = this.fContent.getProperties(flow4);
            var var486: Int = -var49;
            properties6.paddingTop = var486;
        }
        var makeText5: Text = Assets.makeText(var449, null, true, flow4);
        var49 = cast(this.fContent.minWidth, Int);
        var var493: Float = var49;
        var49 = Std.int(var493 * 0.75);
        var properties7: h2d.Flow.FlowProperties = flow4.getProperties(makeText5);
        var var497: Null<Int> = var49;
        properties7.minWidth = var497;
        makeText5.maxWidthWanted = cast(var497, Int);
        makeText5.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var465) + "@PE}"), null, true, flow4);
        var userUserStats8: UserStats = pr.Game.ME.user.userStats;
        var49 = 0;
        var57 = userUserStats8.deathByTrapCL;
        var var516: Int = var49 + var57;
        var57 = userUserStats8.deathByTrap;
        var var517: Int = var516 + var57;
        var57 = userUserStats8.deathByFatalFall;
        var var518: Int = var517 + var57;
        var57 = userUserStats8.deathByInfection;
        var var519: Int = var518 + var57;
        var57 = userUserStats8.deathBySuicide;
        var var520: Int = var519 + var57;
        var49 = var520;
        for (var525 in userUserStats8.monsters) {
            killedBy7 = var525.killedBy;
            var57 = var49 + var525.killedBy;
            var49 = var57;
        }
        var57 = 0;
        if (var49 == var57) {
            var529 = 0.0;
        } else {
            var userStatsDeathByFatalFall: Int = pr.Game.ME.user.userStats.deathByFatalFall;
            var userUserStats9: UserStats = pr.Game.ME.user.userStats;
            var57 = 0;
            var var538: Int = var57 + userUserStats9.deathByTrapCL;
            var57 = var538 + userUserStats9.deathByTrap + userUserStats9.deathByFatalFall + userUserStats9.deathByInfection + userUserStats9.deathBySuicide;
            var var547: Int = 0;
            var monsters4: Array<MonsterStat> = cast userUserStats9.monsters;
            while (true) {
                var66 = monsters4.length;
                if (var547 >= var66) {
                    break;
                }
                var549 = monsters4[var547];
                var547++;
                var66 = var549.killedBy;
                var552 = var57 + var66;
                var57 = var552;
            }
            var var554: Float = var57;
            var529 = userStatsDeathByFatalFall / var554;
        }
        var var556: Float = var529 * 100.0;
        var var558: Null<Int> = 1;
        if (var558 == null) {
            var558 = 2;
        }
        var var560: Int = cast(var558, Int);
        if (var560 <= 0) {
            var57 = Std.int((var556 > 0.0 ? var556 + 0.5 : (var556 < 0.0 ? var556 - 0.5 : 0.0)));
            var var566: Float = var57;
            prct = var566;
        } else {
            var var569: Float = Math.pow(10.0, var560);
            var var570: Float = var556 * var569;
            var57 = Std.int((var556 * var569 > 0.0 ? var570 + 0.5 : (var570 < 0.0 ? var570 - 0.5 : 0.0)));
            var var574: Float = var57;
            prct = var574 / var569;
        }
        var var580: String = GetText.inlineL113(Lang.t, "Morts par chute mortelle", null);
        var57 = pr.Game.ME.user.userStats.deathByFatalFall;
        var var585: hl.Ref<Int> = new hl.Ref(var57);
        var var586: hl.Bytes = Native.n6267_itos(var57, var585);
        var var589: String = (@:privateAccess String.__alloc__(var586, var57)) + " (";
        var var590: hl.Ref<Int> = new hl.Ref(var57);
        var var593: String = var589 + (@:privateAccess String.__alloc__(Native.n19131_ftos(prct, var590), var57));
        var var596: Dynamic = var593 + "%)";
        var flow5: h2d.Flow = new h2d.Flow(this.fContent);
        var57 = this.fContent.children.length;
        if (var57 > 1) {
            var v06: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var57 = Std.int(this.get_pixelScale() * cast(v06, Float));
            var properties8: h2d.Flow.FlowProperties = this.fContent.getProperties(flow5);
            var var617: Int = -var57;
            properties8.paddingTop = var617;
        }
        var makeText6: Text = Assets.makeText(var580, null, true, flow5);
        var57 = cast(this.fContent.minWidth, Int);
        var var624: Float = var57;
        var57 = Std.int(var624 * 0.75);
        var properties9: h2d.Flow.FlowProperties = flow5.getProperties(makeText6);
        var var628: Null<Int> = var57;
        properties9.minWidth = var628;
        makeText6.maxWidthWanted = cast(var628, Int);
        makeText6.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var596) + "@PE}"), null, true, flow5);
        var57 = pr.Game.ME.user.userStats.deathByInfection;
        var userUserStats10: UserStats = pr.Game.ME.user.userStats;
        var66 = userUserStats10.deathByTrapCL;
        var var652: Int = 0 + var66;
        var66 = userUserStats10.deathByTrap;
        var var653: Int = var652 + var66;
        var66 = userUserStats10.deathByFatalFall;
        var var654: Int = var653 + var66;
        var66 = userUserStats10.deathByInfection;
        var var655: Int = var654 + var66;
        var66 = userUserStats10.deathBySuicide;
        var var656: Int = var655 + var66;
        var var657: Int = var656;
        for (var661 in userUserStats10.monsters) {
            killedBy8 = var661.killedBy;
            var66 = var657 + var661.killedBy;
            var657 = var66;
        }
        var var665: Float = var57;
        var var669: Float = var665 / var657 * 100.0;
        var var671: Null<Int> = 1;
        if (var671 == null) {
            var671 = 2;
        }
        var var673: Int = cast(var671, Int);
        if (var673 <= 0) {
            var66 = Std.int((var669 > 0.0 ? var669 + 0.5 : (var669 < 0.0 ? var669 - 0.5 : 0.0)));
            var var680: Float = var66;
            prct = var680;
        } else {
            var var683: Float = Math.pow(10.0, var673);
            var var684: Float = var669 * var683;
            var66 = Std.int((var669 * var683 > 0.0 ? var684 + 0.5 : (var684 < 0.0 ? var684 - 0.5 : 0.0)));
            var var688: Float = var66;
            prct = var688 / var683;
        }
        var var694: String = GetText.inlineL113(Lang.t, "Morts par infection", null);
        var66 = pr.Game.ME.user.userStats.deathByInfection;
        var var698: hl.Ref<Int> = new hl.Ref(var66);
        var var699: hl.Bytes = Native.n6267_itos(var66, var698);
        var var702: String = (@:privateAccess String.__alloc__(var699, var66)) + " (";
        var var703: hl.Ref<Int> = new hl.Ref(var66);
        var var706: String = var702 + (@:privateAccess String.__alloc__(Native.n19131_ftos(prct, var703), var66));
        var var709: Dynamic = var706 + "%)";
        var flow6: h2d.Flow = new h2d.Flow(this.fContent);
        var66 = this.fContent.children.length;
        if (var66 > 1) {
            var v07: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v07 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var66 = Std.int(this.get_pixelScale() * cast(v07, Float));
            var properties10: h2d.Flow.FlowProperties = this.fContent.getProperties(flow6);
            var var730: Int = -var66;
            properties10.paddingTop = var730;
        }
        var makeText7: Text = Assets.makeText(var694, null, true, flow6);
        var66 = cast(this.fContent.minWidth, Int);
        var var737: Float = var66;
        var66 = Std.int(var737 * 0.75);
        var properties11: h2d.Flow.FlowProperties = flow6.getProperties(makeText7);
        var var741: Null<Int> = var66;
        properties11.minWidth = var741;
        makeText7.maxWidthWanted = cast(var741, Int);
        makeText7.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var709) + "@PE}"), null, true, flow6);
        var userUserStats11: UserStats = pr.Game.ME.user.userStats;
        var66 = 0;
        var var75: Int = userUserStats11.deathByTrapCL;
        var var760: Int = var66 + var75;
        var75 = userUserStats11.deathByTrap;
        var var761: Int = var760 + var75;
        var75 = userUserStats11.deathByFatalFall;
        var var762: Int = var761 + var75;
        var75 = userUserStats11.deathByInfection;
        var var763: Int = var762 + var75;
        var75 = userUserStats11.deathBySuicide;
        var var764: Int = var763 + var75;
        var66 = var764;
        for (var768 in userUserStats11.monsters) {
            killedBy9 = var768.killedBy;
            var75 = var66 + var768.killedBy;
            var66 = var75;
        }
        var75 = 0;
        if (var66 == var75) {
            var772 = 0.0;
        } else {
            var userStatsDeathBySuicide: Int = pr.Game.ME.user.userStats.deathBySuicide;
            var userUserStats12: UserStats = pr.Game.ME.user.userStats;
            var75 = 0;
            var var781: Int = var75 + userUserStats12.deathByTrapCL;
            var75 = var781 + userUserStats12.deathByTrap + userUserStats12.deathByFatalFall + userUserStats12.deathByInfection + userUserStats12.deathBySuicide;
            for (var793 in userUserStats12.monsters) {
                killedBy10 = var793.killedBy;
                var797 = var75 + var793.killedBy;
                var75 = var797;
            }
            var var799: Float = var75;
            var772 = userStatsDeathBySuicide / var799;
        }
        var var801: Float = var772 * 100.0;
        var var803: Null<Int> = 1;
        if (var803 == null) {
            var803 = 2;
        }
        var var805: Int = cast(var803, Int);
        if (var805 <= 0) {
            var75 = Std.int((var801 > 0.0 ? var801 + 0.5 : (var801 < 0.0 ? var801 - 0.5 : 0.0)));
            var var811: Float = var75;
            prct = var811;
        } else {
            var var814: Float = Math.pow(10.0, var805);
            var var815: Float = var801 * var814;
            var75 = Std.int((var801 * var814 > 0.0 ? var815 + 0.5 : (var815 < 0.0 ? var815 - 0.5 : 0.0)));
            var var819: Float = var75;
            prct = var819 / var814;
        }
        var var825: String = GetText.inlineL113(Lang.t, "Morts par suicide", null);
        var75 = pr.Game.ME.user.userStats.deathBySuicide;
        var var830: hl.Ref<Int> = new hl.Ref(var75);
        var var831: hl.Bytes = Native.n6267_itos(var75, var830);
        var var834: String = (@:privateAccess String.__alloc__(var831, var75)) + " (";
        var var835: hl.Ref<Int> = new hl.Ref(var75);
        var var838: String = var834 + (@:privateAccess String.__alloc__(Native.n19131_ftos(prct, var835), var75));
        var var841: Dynamic = var838 + "%)";
        var flow7: h2d.Flow = new h2d.Flow(this.fContent);
        var75 = this.fContent.children.length;
        if (var75 > 1) {
            var v08: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var75 = Std.int(this.get_pixelScale() * cast(v08, Float));
            var properties12: h2d.Flow.FlowProperties = this.fContent.getProperties(flow7);
            var var862: Int = -var75;
            properties12.paddingTop = var862;
        }
        var makeText8: Text = Assets.makeText(var825, null, true, flow7);
        var75 = cast(this.fContent.minWidth, Int);
        var var869: Float = var75;
        var75 = Std.int(var869 * 0.75);
        var properties13: h2d.Flow.FlowProperties = flow7.getProperties(makeText8);
        var var873: Null<Int> = var75;
        properties13.minWidth = var873;
        makeText8.maxWidthWanted = cast(var873, Int);
        makeText8.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(var841) + "@PE}"), null, true, flow7);
        var fContent2: h2d.Flow = this.fContent;
        var assetsUi: SpriteLib = Assets.ui;
        var75 = 0;
        var hSprite: HSprite = new HSprite(assetsUi, "walterWhite", var75, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth19: Null<Bool> = null;
        if (zzSmooth19 != null) {
            hSprite.smooth = zzSmooth19;
        }
        hSprite.posChanged = true;
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.posChanged = true;
        hSprite.scaleY = pixelScale;
        var v09: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v09 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite.alpha = cast(v09, Float);
        var var923: String = GetText.inlineL113(Lang.t, "Cellules perdus", null);
        var userStatsCellsLost: Dynamic = pr.Game.ME.user.userStats.cellsLost;
        var flow8: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            var v010: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v010 == null) {
                throw "Castle - GUI : there is no float value for " + "st_counterReducing";
            }
            var var949: Int = Std.int(this.get_pixelScale() * cast(v010, Float));
            this.fContent.getProperties(flow8).paddingTop = -var949;
        }
        var makeText9: Text = Assets.makeText(var923, null, true, flow8);
        var var963: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        var properties14: h2d.Flow.FlowProperties = flow8.getProperties(makeText9);
        var var965: Null<Int> = var963;
        properties14.minWidth = var965;
        makeText9.maxWidthWanted = cast(var965, Int);
        makeText9.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCellsLost) + "@PE}"), null, true, flow8);
    }

    public function showAchievements(): Void {
        var var11: h2d.Tile;
        var var587: String;
        var var596: String;
        var var624: h2d.Tile;
        var var688: String;
        var var699: String;
        var var729: h2d.Tile;
        var var793: String;
        var var804: String;
        var var834: h2d.Tile;
        var var898: String;
        var var909: String;
        var var939: h2d.Tile;
        var var1003: String;
        var var1014: String;
        var var1044: h2d.Tile;
        var var1108: String;
        var var1119: String;
        var var1149: h2d.Tile;
        var var1213: String;
        var var1224: String;
        var var1254: h2d.Tile;
        var var1318: String;
        var var1329: String;
        var var1359: h2d.Tile;
        var var1423: String;
        var var1434: String;
        var var1464: h2d.Tile;
        var var1528: String;
        var var1539: String;
        var var1569: h2d.Tile;
        var var1633: String;
        var var1644: String;
        var var1674: h2d.Tile;
        var var1738: String;
        var var1749: String;
        var var1779: h2d.Tile;
        var var1843: String;
        var var1854: String;
        var var1884: h2d.Tile;
        var var1948: String;
        var var1959: String;
        var var1989: h2d.Tile;
        var var2053: String;
        var var2064: String;
        var var2094: h2d.Tile;
        var var2158: String;
        var var2169: String;
        var var2199: h2d.Tile;
        var var2263: String;
        var var2274: String;
        var var2304: h2d.Tile;
        var var2368: String;
        var var2379: String;
        var var2409: h2d.Tile;
        var var2473: String;
        var var2484: String;
        var var2514: h2d.Tile;
        var var2578: String;
        var var2589: String;
        var var2619: h2d.Tile;
        var var2683: String;
        var var2694: String;
        var var2724: h2d.Tile;
        var var2788: String;
        var var2799: String;
        var var2829: h2d.Tile;
        var var2893: String;
        var var2904: String;
        var var2934: h2d.Tile;
        var var2998: String;
        var var3009: String;
        var var3039: h2d.Tile;
        var var3103: String;
        var var3114: String;
        var var3144: h2d.Tile;
        var var3208: String;
        var var3219: String;
        var var3249: h2d.Tile;
        var var3312: String;
        var var3322: String;
        var var3352: h2d.Tile;
        var var3415: String;
        var var3425: String;
        var var3455: h2d.Tile;
        var var3519: String;
        var var3530: String;
        var var3560: h2d.Tile;
        var var3624: String;
        var var3635: String;
        var var3665: h2d.Tile;
        var var3729: String;
        var var3740: String;
        var var3770: h2d.Tile;
        var var3834: String;
        var var3845: String;
        var var3875: h2d.Tile;
        var var3939: String;
        var var3950: String;
        var var3980: h2d.Tile;
        var var4043: String;
        var var4053: String;
        var var4083: h2d.Tile;
        var var4147: String;
        var var4158: String;
        var var4188: h2d.Tile;
        var var4252: String;
        var var4263: String;
        var var4293: h2d.Tile;
        var var4357: String;
        var var4368: String;
        var var4398: h2d.Tile;
        var var4462: String;
        var var4473: String;
        var var4503: h2d.Tile;
        var var4566: String;
        var var4576: String;
        var var4606: h2d.Tile;
        var var4669: String;
        var var4679: String;
        var var4709: h2d.Tile;
        var var4772: String;
        var var4782: String;
        var var4812: h2d.Tile;
        var var4875: String;
        var var4885: String;
        var var4915: h2d.Tile;
        var var4978: String;
        var var4988: String;
        var var5018: h2d.Tile;
        var var5081: String;
        var var5091: String;
        var var5121: h2d.Tile;
        var var5185: String;
        var var5196: String;
        var var5226: h2d.Tile;
        var var5289: String;
        var var5299: String;
        var var5329: h2d.Tile;
        var var5393: String;
        var var5404: String;
        var var5458: h2d.Tile;
        var var5522: String;
        var var5533: String;
        var var5563: h2d.Tile;
        var var5627: String;
        var var5638: String;
        var var5668: h2d.Tile;
        var var5732: String;
        var var5743: String;
        var var5773: h2d.Tile;
        var var5837: String;
        var var5848: String;
        var var5878: h2d.Tile;
        var var5942: String;
        var var5953: String;
        var var6014: h2d.Tile;
        var var6078: String;
        var var6089: String;
        var var6119: h2d.Tile;
        var var6182: String;
        var var6192: String;
        var var6222: h2d.Tile;
        var var6285: String;
        var var6295: String;
        var var6325: h2d.Tile;
        var var6388: String;
        var var6398: String;
        var var6428: h2d.Tile;
        var var6492: String;
        var var6503: String;
        var var6533: h2d.Tile;
        var var6597: String;
        var var6608: String;
        var var6638: h2d.Tile;
        var var6701: String;
        var var6711: String;
        var var6741: h2d.Tile;
        var var6805: String;
        var var6816: String;
        var var6846: h2d.Tile;
        var var6909: String;
        var var6919: String;
        var var6949: h2d.Tile;
        var var7013: String;
        var var7024: String;
        var var7054: h2d.Tile;
        var var7117: String;
        var var7127: String;
        var var7157: h2d.Tile;
        var var7221: String;
        var var7232: String;
        var var7262: h2d.Tile;
        var var7325: String;
        var var7335: String;
        var var7365: h2d.Tile;
        var var7429: String;
        var var7440: String;
        var var7470: h2d.Tile;
        var var7533: String;
        var var7543: String;
        var var7573: h2d.Tile;
        var var7636: String;
        var var7646: String;
        var var7676: h2d.Tile;
        var var7739: String;
        var var7749: String;
        var var7779: h2d.Tile;
        var var7843: String;
        var var7854: String;
        var var7884: h2d.Tile;
        var var7947: String;
        var var7957: String;
        var var7987: h2d.Tile;
        var var8050: String;
        var var8060: String;
        var var8090: h2d.Tile;
        var var8153: String;
        var var8163: String;
        var var8193: h2d.Tile;
        var var8256: String;
        var var8266: String;
        var var8296: h2d.Tile;
        var var8360: String;
        var var8371: String;
        var var8401: h2d.Tile;
        var var8464: String;
        var var8474: String;
        var var8504: h2d.Tile;
        var var8568: String;
        var var8579: String;
        var var8640: h2d.Tile;
        var var8704: String;
        var var8715: String;
        var var8745: h2d.Tile;
        var var8809: String;
        var var8820: String;
        var var8850: h2d.Tile;
        var var8913: String;
        var var8923: String;
        var var8953: h2d.Tile;
        var var9016: String;
        var var9026: String;
        var var9056: h2d.Tile;
        var var9120: String;
        var var9131: String;
        var var9161: h2d.Tile;
        var var9225: String;
        var var9236: String;
        var var9266: h2d.Tile;
        var var9330: String;
        var var9341: String;
        var var9371: h2d.Tile;
        var var9434: String;
        var var9444: String;
        var var9474: h2d.Tile;
        var var9537: String;
        var var9547: String;
        var var9577: h2d.Tile;
        var var9640: String;
        var var9650: String;
        var var9680: h2d.Tile;
        var var9743: String;
        var var9753: String;
        var var9783: h2d.Tile;
        var var9846: String;
        var var9856: String;
        var var9917: h2d.Tile;
        var var9980: String;
        var var9990: String;
        var var10020: h2d.Tile;
        var var10083: String;
        var var10093: String;
        var var10123: h2d.Tile;
        var var10186: String;
        var var10196: String;
        var var10226: h2d.Tile;
        var var10289: String;
        var var10299: String;
        var var10360: h2d.Tile;
        var var10424: String;
        var var10435: String;
        var var10465: h2d.Tile;
        var var10528: String;
        var var10538: String;
        var var10568: h2d.Tile;
        var var10632: String;
        var var10643: String;
        var var10673: h2d.Tile;
        var var10736: String;
        var var10746: String;
        var var10776: h2d.Tile;
        var var10839: String;
        var var10849: String;
        var var10879: h2d.Tile;
        var var10942: String;
        var var10952: String;
        var var10982: h2d.Tile;
        var var11046: String;
        var var11057: String;
        var var11087: h2d.Tile;
        var var11151: String;
        var var11162: String;
        var var11192: h2d.Tile;
        var var11255: String;
        var var11265: String;
        var var11295: h2d.Tile;
        var var11358: String;
        var var11368: String;
        var var11398: h2d.Tile;
        var var11462: String;
        var var11473: String;
        var var11503: h2d.Tile;
        var var11566: String;
        var var11576: String;
        var var11606: h2d.Tile;
        var var11670: String;
        var var11681: String;
        var var11711: h2d.Tile;
        var var11775: String;
        var var11786: String;
        var var11816: h2d.Tile;
        var var11880: String;
        var var11891: String;
        var var11921: h2d.Tile;
        var var11984: String;
        var var11994: String;
        var var12024: h2d.Tile;
        var var12088: String;
        var var12099: String;
        var var12129: h2d.Tile;
        var var12193: String;
        var var12204: String;
        var var12234: h2d.Tile;
        var var12298: String;
        var var12309: String;
        var var12339: h2d.Tile;
        var var12402: String;
        var var12412: String;
        var var12442: h2d.Tile;
        var var12506: String;
        var var12517: String;
        var var12547: h2d.Tile;
        var var12611: String;
        var var12622: String;
        var var12652: h2d.Tile;
        var var12716: String;
        var var12727: String;
        var var12757: h2d.Tile;
        var var12821: String;
        var var12832: String;
        var var12862: h2d.Tile;
        var var12926: String;
        var var12937: String;
        var var12967: h2d.Tile;
        var var13031: String;
        var var13042: String;
        var var13072: h2d.Tile;
        var var13136: String;
        var var13147: String;
        var var13177: h2d.Tile;
        var var13252: String;
        var var13263: String;
        var var1: EAchievement = EAchievement.BIOME_REACHED_COURTYARD;
        var hasAchievement2: Bool = Achievements.hasAchievement(var1);
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11 = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement2 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11 = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement2 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11 = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement2 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11 = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement2 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11 = Assets.achievements.getTile(Std.string(var1) + (hasAchievement2 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap: h2d.Bitmap = new h2d.Bitmap(var11, flow);
        var var565: Float = this.get_pixelScale() * 0.5;
        bitmap.posChanged = true;
        bitmap.scaleX = var565;
        bitmap.posChanged = true;
        bitmap.scaleY = var565;
        var flow2: h2d.Flow = new h2d.Flow(flow);
        var var27: Int = Std.int(this.get_pixelScale() * 3.0);
        var27 = -var27;
        flow2.set_paddingTop(var27);
        flow2.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow2.set_isVertical(true);
        var27 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap.tile.width * bitmap.scaleX - flow.horizontalSpacing);
        if (!hasAchievement2 && false) {
            var587 = Lang.t.get("???", null);
        } else {
            var587 = Lang.getAchievementName(var1);
        }
        var makeText2: Text = Assets.makeText(var587, null, true, flow2);
        makeText2.maxWidthWanted = var27;
        makeText2.onResize();
        if (!hasAchievement2 && false) {
            var596 = Lang.t.get("???", null);
        } else {
            var596 = Lang.getAchievementDesc(var1);
        }
        var makeText3: Text = Assets.makeText(var596, Text.COLORS.get("ST"), false, flow2);
        makeText3.maxWidthWanted = var27;
        makeText3.onResize();
        if (!hasAchievement2) {
            flow2.alpha = 0.5;
        }
        var var605: EAchievement = EAchievement.BIOME_REACHED_PRISONROOF;
        var hasAchievement3: Bool = Achievements.hasAchievement(var605);
        var flow3: h2d.Flow = new h2d.Flow(this.fContent);
        flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow3.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var605) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var624 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement3 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var624 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement3 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var624 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement3 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var624 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement3 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var624 = Assets.achievements.getTile(Std.string(var605) + (hasAchievement3 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap2: h2d.Bitmap = new h2d.Bitmap(var624, flow3);
        var var657: Float = this.get_pixelScale() * 0.5;
        bitmap2.posChanged = true;
        bitmap2.scaleX = var657;
        bitmap2.posChanged = true;
        bitmap2.scaleY = var657;
        var flow4: h2d.Flow = new h2d.Flow(flow3);
        var var42: Int = Std.int(this.get_pixelScale() * 3.0);
        var42 = -var42;
        flow4.set_paddingTop(var42);
        flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow4.set_isVertical(true);
        var42 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap2.tile.width * bitmap2.scaleX - flow3.horizontalSpacing);
        if (!hasAchievement3 && false) {
            var688 = Lang.t.get("???", null);
        } else {
            var688 = Lang.getAchievementName(var605);
        }
        var makeText4: Text = Assets.makeText(var688, null, true, flow4);
        makeText4.maxWidthWanted = var42;
        makeText4.onResize();
        if (!hasAchievement3 && false) {
            var699 = Lang.t.get("???", null);
        } else {
            var699 = Lang.getAchievementDesc(var605);
        }
        var makeText5: Text = Assets.makeText(var699, Text.COLORS.get("ST"), false, flow4);
        makeText5.maxWidthWanted = var42;
        makeText5.onResize();
        if (!hasAchievement3) {
            flow4.alpha = 0.5;
        }
        var var710: EAchievement = EAchievement.BIOME_REACHED_BRIDGE;
        var hasAchievement4: Bool = Achievements.hasAchievement(var710);
        var flow5: h2d.Flow = new h2d.Flow(this.fContent);
        flow5.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow5.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var710) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var729 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement4 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var729 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement4 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var729 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement4 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var729 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement4 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var729 = Assets.achievements.getTile(Std.string(var710) + (hasAchievement4 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap3: h2d.Bitmap = new h2d.Bitmap(var729, flow5);
        var var762: Float = this.get_pixelScale() * 0.5;
        bitmap3.posChanged = true;
        bitmap3.scaleX = var762;
        bitmap3.posChanged = true;
        bitmap3.scaleY = var762;
        var flow6: h2d.Flow = new h2d.Flow(flow5);
        var var46: Int = Std.int(this.get_pixelScale() * 3.0);
        var46 = -var46;
        flow6.set_paddingTop(var46);
        flow6.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow6.set_isVertical(true);
        var46 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap3.tile.width * bitmap3.scaleX - flow5.horizontalSpacing);
        if (!hasAchievement4 && false) {
            var793 = Lang.t.get("???", null);
        } else {
            var793 = Lang.getAchievementName(var710);
        }
        var makeText6: Text = Assets.makeText(var793, null, true, flow6);
        makeText6.maxWidthWanted = var46;
        makeText6.onResize();
        if (!hasAchievement4 && false) {
            var804 = Lang.t.get("???", null);
        } else {
            var804 = Lang.getAchievementDesc(var710);
        }
        var makeText7: Text = Assets.makeText(var804, Text.COLORS.get("ST"), false, flow6);
        makeText7.maxWidthWanted = var46;
        makeText7.onResize();
        if (!hasAchievement4) {
            flow6.alpha = 0.5;
        }
        var var815: EAchievement = EAchievement.BIOME_REACHED_OSSUARY;
        var hasAchievement5: Bool = Achievements.hasAchievement(var815);
        var flow7: h2d.Flow = new h2d.Flow(this.fContent);
        flow7.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow7.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var815) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var834 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement5 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var834 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement5 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var834 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement5 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var834 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement5 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var834 = Assets.achievements.getTile(Std.string(var815) + (hasAchievement5 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap4: h2d.Bitmap = new h2d.Bitmap(var834, flow7);
        var var867: Float = this.get_pixelScale() * 0.5;
        bitmap4.posChanged = true;
        bitmap4.scaleX = var867;
        bitmap4.posChanged = true;
        bitmap4.scaleY = var867;
        var flow8: h2d.Flow = new h2d.Flow(flow7);
        var var50: Int = Std.int(this.get_pixelScale() * 3.0);
        var50 = -var50;
        flow8.set_paddingTop(var50);
        flow8.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow8.set_isVertical(true);
        var50 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap4.tile.width * bitmap4.scaleX - flow7.horizontalSpacing);
        if (!hasAchievement5 && false) {
            var898 = Lang.t.get("???", null);
        } else {
            var898 = Lang.getAchievementName(var815);
        }
        var makeText8: Text = Assets.makeText(var898, null, true, flow8);
        makeText8.maxWidthWanted = var50;
        makeText8.onResize();
        if (!hasAchievement5 && false) {
            var909 = Lang.t.get("???", null);
        } else {
            var909 = Lang.getAchievementDesc(var815);
        }
        var makeText9: Text = Assets.makeText(var909, Text.COLORS.get("ST"), false, flow8);
        makeText9.maxWidthWanted = var50;
        makeText9.onResize();
        if (!hasAchievement5) {
            flow8.alpha = 0.5;
        }
        var var920: EAchievement = EAchievement.BIOME_REACHED_SEWERS;
        var hasAchievement6: Bool = Achievements.hasAchievement(var920);
        var flow9: h2d.Flow = new h2d.Flow(this.fContent);
        flow9.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow9.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var920) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var939 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement6 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var939 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement6 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var939 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement6 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var939 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement6 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var939 = Assets.achievements.getTile(Std.string(var920) + (hasAchievement6 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap5: h2d.Bitmap = new h2d.Bitmap(var939, flow9);
        var var972: Float = this.get_pixelScale() * 0.5;
        bitmap5.posChanged = true;
        bitmap5.scaleX = var972;
        bitmap5.posChanged = true;
        bitmap5.scaleY = var972;
        var flow10: h2d.Flow = new h2d.Flow(flow9);
        var var54: Int = Std.int(this.get_pixelScale() * 3.0);
        var54 = -var54;
        flow10.set_paddingTop(var54);
        flow10.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow10.set_isVertical(true);
        var54 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap5.tile.width * bitmap5.scaleX - flow9.horizontalSpacing);
        if (!hasAchievement6 && false) {
            var1003 = Lang.t.get("???", null);
        } else {
            var1003 = Lang.getAchievementName(var920);
        }
        var makeText10: Text = Assets.makeText(var1003, null, true, flow10);
        makeText10.maxWidthWanted = var54;
        makeText10.onResize();
        if (!hasAchievement6 && false) {
            var1014 = Lang.t.get("???", null);
        } else {
            var1014 = Lang.getAchievementDesc(var920);
        }
        var makeText11: Text = Assets.makeText(var1014, Text.COLORS.get("ST"), false, flow10);
        makeText11.maxWidthWanted = var54;
        makeText11.onResize();
        if (!hasAchievement6) {
            flow10.alpha = 0.5;
        }
        var var1025: EAchievement = EAchievement.BIOME_REACHED_SEWERSDEPTH;
        var hasAchievement7: Bool = Achievements.hasAchievement(var1025);
        var flow11: h2d.Flow = new h2d.Flow(this.fContent);
        flow11.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow11.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1025) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1044 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement7 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1044 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement7 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1044 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement7 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1044 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement7 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1044 = Assets.achievements.getTile(Std.string(var1025) + (hasAchievement7 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap6: h2d.Bitmap = new h2d.Bitmap(var1044, flow11);
        var var1077: Float = this.get_pixelScale() * 0.5;
        bitmap6.posChanged = true;
        bitmap6.scaleX = var1077;
        bitmap6.posChanged = true;
        bitmap6.scaleY = var1077;
        var flow12: h2d.Flow = new h2d.Flow(flow11);
        var var58: Int = Std.int(this.get_pixelScale() * 3.0);
        var58 = -var58;
        flow12.set_paddingTop(var58);
        flow12.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow12.set_isVertical(true);
        var58 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap6.tile.width * bitmap6.scaleX - flow11.horizontalSpacing);
        if (!hasAchievement7 && false) {
            var1108 = Lang.t.get("???", null);
        } else {
            var1108 = Lang.getAchievementName(var1025);
        }
        var makeText12: Text = Assets.makeText(var1108, null, true, flow12);
        makeText12.maxWidthWanted = var58;
        makeText12.onResize();
        if (!hasAchievement7 && false) {
            var1119 = Lang.t.get("???", null);
        } else {
            var1119 = Lang.getAchievementDesc(var1025);
        }
        var makeText13: Text = Assets.makeText(var1119, Text.COLORS.get("ST"), false, flow12);
        makeText13.maxWidthWanted = var58;
        makeText13.onResize();
        if (!hasAchievement7) {
            flow12.alpha = 0.5;
        }
        var var1130: EAchievement = EAchievement.BIOME_REACHED_BEHOLDERPIT;
        var hasAchievement8: Bool = Achievements.hasAchievement(var1130);
        var flow13: h2d.Flow = new h2d.Flow(this.fContent);
        flow13.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow13.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1130) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1149 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement8 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1149 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement8 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1149 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement8 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1149 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement8 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1149 = Assets.achievements.getTile(Std.string(var1130) + (hasAchievement8 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap7: h2d.Bitmap = new h2d.Bitmap(var1149, flow13);
        var var1182: Float = this.get_pixelScale() * 0.5;
        bitmap7.posChanged = true;
        bitmap7.scaleX = var1182;
        bitmap7.posChanged = true;
        bitmap7.scaleY = var1182;
        var flow14: h2d.Flow = new h2d.Flow(flow13);
        var var62: Int = Std.int(this.get_pixelScale() * 3.0);
        var62 = -var62;
        flow14.set_paddingTop(var62);
        flow14.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow14.set_isVertical(true);
        var62 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap7.tile.width * bitmap7.scaleX - flow13.horizontalSpacing);
        if (!hasAchievement8 && false) {
            var1213 = Lang.t.get("???", null);
        } else {
            var1213 = Lang.getAchievementName(var1130);
        }
        var makeText14: Text = Assets.makeText(var1213, null, true, flow14);
        makeText14.maxWidthWanted = var62;
        makeText14.onResize();
        if (!hasAchievement8 && false) {
            var1224 = Lang.t.get("???", null);
        } else {
            var1224 = Lang.getAchievementDesc(var1130);
        }
        var makeText15: Text = Assets.makeText(var1224, Text.COLORS.get("ST"), false, flow14);
        makeText15.maxWidthWanted = var62;
        makeText15.onResize();
        if (!hasAchievement8) {
            flow14.alpha = 0.5;
        }
        var var1235: EAchievement = EAchievement.BIOME_REACHED_GREENHOUSE;
        var hasAchievement9: Bool = Achievements.hasAchievement(var1235);
        var flow15: h2d.Flow = new h2d.Flow(this.fContent);
        flow15.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow15.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1235) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1254 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement9 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1254 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement9 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1254 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement9 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1254 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement9 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1254 = Assets.achievements.getTile(Std.string(var1235) + (hasAchievement9 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap8: h2d.Bitmap = new h2d.Bitmap(var1254, flow15);
        var var1287: Float = this.get_pixelScale() * 0.5;
        bitmap8.posChanged = true;
        bitmap8.scaleX = var1287;
        bitmap8.posChanged = true;
        bitmap8.scaleY = var1287;
        var flow16: h2d.Flow = new h2d.Flow(flow15);
        var var66: Int = Std.int(this.get_pixelScale() * 3.0);
        var66 = -var66;
        flow16.set_paddingTop(var66);
        flow16.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow16.set_isVertical(true);
        var66 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap8.tile.width * bitmap8.scaleX - flow15.horizontalSpacing);
        if (!hasAchievement9 && false) {
            var1318 = Lang.t.get("???", null);
        } else {
            var1318 = Lang.getAchievementName(var1235);
        }
        var makeText16: Text = Assets.makeText(var1318, null, true, flow16);
        makeText16.maxWidthWanted = var66;
        makeText16.onResize();
        if (!hasAchievement9 && false) {
            var1329 = Lang.t.get("???", null);
        } else {
            var1329 = Lang.getAchievementDesc(var1235);
        }
        var makeText17: Text = Assets.makeText(var1329, Text.COLORS.get("ST"), false, flow16);
        makeText17.maxWidthWanted = var66;
        makeText17.onResize();
        if (!hasAchievement9) {
            flow16.alpha = 0.5;
        }
        var var1340: EAchievement = EAchievement.BIOME_REACHED_SWAMP;
        var hasAchievement10: Bool = Achievements.hasAchievement(var1340);
        var flow17: h2d.Flow = new h2d.Flow(this.fContent);
        flow17.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow17.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1340) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1359 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement10 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1359 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement10 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1359 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement10 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1359 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement10 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1359 = Assets.achievements.getTile(Std.string(var1340) + (hasAchievement10 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap9: h2d.Bitmap = new h2d.Bitmap(var1359, flow17);
        var var1392: Float = this.get_pixelScale() * 0.5;
        bitmap9.posChanged = true;
        bitmap9.scaleX = var1392;
        bitmap9.posChanged = true;
        bitmap9.scaleY = var1392;
        var flow18: h2d.Flow = new h2d.Flow(flow17);
        var var70: Int = Std.int(this.get_pixelScale() * 3.0);
        var70 = -var70;
        flow18.set_paddingTop(var70);
        flow18.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow18.set_isVertical(true);
        var70 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap9.tile.width * bitmap9.scaleX - flow17.horizontalSpacing);
        if (!hasAchievement10 && false) {
            var1423 = Lang.t.get("???", null);
        } else {
            var1423 = Lang.getAchievementName(var1340);
        }
        var makeText18: Text = Assets.makeText(var1423, null, true, flow18);
        makeText18.maxWidthWanted = var70;
        makeText18.onResize();
        if (!hasAchievement10 && false) {
            var1434 = Lang.t.get("???", null);
        } else {
            var1434 = Lang.getAchievementDesc(var1340);
        }
        var makeText19: Text = Assets.makeText(var1434, Text.COLORS.get("ST"), false, flow18);
        makeText19.maxWidthWanted = var70;
        makeText19.onResize();
        if (!hasAchievement10) {
            flow18.alpha = 0.5;
        }
        var var1445: EAchievement = EAchievement.BIOME_REACHED_SWAMPHEART;
        var hasAchievement11: Bool = Achievements.hasAchievement(var1445);
        var flow19: h2d.Flow = new h2d.Flow(this.fContent);
        flow19.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow19.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1445) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1464 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement11 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1464 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement11 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1464 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement11 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1464 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement11 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1464 = Assets.achievements.getTile(Std.string(var1445) + (hasAchievement11 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap10: h2d.Bitmap = new h2d.Bitmap(var1464, flow19);
        var var1497: Float = this.get_pixelScale() * 0.5;
        bitmap10.posChanged = true;
        bitmap10.scaleX = var1497;
        bitmap10.posChanged = true;
        bitmap10.scaleY = var1497;
        var flow20: h2d.Flow = new h2d.Flow(flow19);
        var var74: Int = Std.int(this.get_pixelScale() * 3.0);
        var74 = -var74;
        flow20.set_paddingTop(var74);
        flow20.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow20.set_isVertical(true);
        var74 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap10.tile.width * bitmap10.scaleX - flow19.horizontalSpacing);
        if (!hasAchievement11 && false) {
            var1528 = Lang.t.get("???", null);
        } else {
            var1528 = Lang.getAchievementName(var1445);
        }
        var makeText20: Text = Assets.makeText(var1528, null, true, flow20);
        makeText20.maxWidthWanted = var74;
        makeText20.onResize();
        if (!hasAchievement11 && false) {
            var1539 = Lang.t.get("???", null);
        } else {
            var1539 = Lang.getAchievementDesc(var1445);
        }
        var makeText21: Text = Assets.makeText(var1539, Text.COLORS.get("ST"), false, flow20);
        makeText21.maxWidthWanted = var74;
        makeText21.onResize();
        if (!hasAchievement11) {
            flow20.alpha = 0.5;
        }
        var var1550: EAchievement = EAchievement.BIOME_REACHED_TUMULUS;
        var hasAchievement12: Bool = Achievements.hasAchievement(var1550);
        var flow21: h2d.Flow = new h2d.Flow(this.fContent);
        flow21.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow21.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1550) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1569 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement12 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1569 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement12 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1569 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement12 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1569 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement12 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1569 = Assets.achievements.getTile(Std.string(var1550) + (hasAchievement12 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap11: h2d.Bitmap = new h2d.Bitmap(var1569, flow21);
        var var1602: Float = this.get_pixelScale() * 0.5;
        bitmap11.posChanged = true;
        bitmap11.scaleX = var1602;
        bitmap11.posChanged = true;
        bitmap11.scaleY = var1602;
        var flow22: h2d.Flow = new h2d.Flow(flow21);
        var var78: Int = Std.int(this.get_pixelScale() * 3.0);
        var78 = -var78;
        flow22.set_paddingTop(var78);
        flow22.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow22.set_isVertical(true);
        var78 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap11.tile.width * bitmap11.scaleX - flow21.horizontalSpacing);
        if (!hasAchievement12 && false) {
            var1633 = Lang.t.get("???", null);
        } else {
            var1633 = Lang.getAchievementName(var1550);
        }
        var makeText22: Text = Assets.makeText(var1633, null, true, flow22);
        makeText22.maxWidthWanted = var78;
        makeText22.onResize();
        if (!hasAchievement12 && false) {
            var1644 = Lang.t.get("???", null);
        } else {
            var1644 = Lang.getAchievementDesc(var1550);
        }
        var makeText23: Text = Assets.makeText(var1644, Text.COLORS.get("ST"), false, flow22);
        makeText23.maxWidthWanted = var78;
        makeText23.onResize();
        if (!hasAchievement12) {
            flow22.alpha = 0.5;
        }
        var var1655: EAchievement = EAchievement.BIOME_REACHED_CLIFF;
        var hasAchievement13: Bool = Achievements.hasAchievement(var1655);
        var flow23: h2d.Flow = new h2d.Flow(this.fContent);
        flow23.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow23.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1655) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1674 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement13 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1674 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement13 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1674 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement13 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1674 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement13 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1674 = Assets.achievements.getTile(Std.string(var1655) + (hasAchievement13 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap12: h2d.Bitmap = new h2d.Bitmap(var1674, flow23);
        var var1707: Float = this.get_pixelScale() * 0.5;
        bitmap12.posChanged = true;
        bitmap12.scaleX = var1707;
        bitmap12.posChanged = true;
        bitmap12.scaleY = var1707;
        var flow24: h2d.Flow = new h2d.Flow(flow23);
        var var82: Int = Std.int(this.get_pixelScale() * 3.0);
        var82 = -var82;
        flow24.set_paddingTop(var82);
        flow24.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow24.set_isVertical(true);
        var82 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap12.tile.width * bitmap12.scaleX - flow23.horizontalSpacing);
        if (!hasAchievement13 && false) {
            var1738 = Lang.t.get("???", null);
        } else {
            var1738 = Lang.getAchievementName(var1655);
        }
        var makeText24: Text = Assets.makeText(var1738, null, true, flow24);
        makeText24.maxWidthWanted = var82;
        makeText24.onResize();
        if (!hasAchievement13 && false) {
            var1749 = Lang.t.get("???", null);
        } else {
            var1749 = Lang.getAchievementDesc(var1655);
        }
        var makeText25: Text = Assets.makeText(var1749, Text.COLORS.get("ST"), false, flow24);
        makeText25.maxWidthWanted = var82;
        makeText25.onResize();
        if (!hasAchievement13) {
            flow24.alpha = 0.5;
        }
        var var1760: EAchievement = EAchievement.BIOME_REACHED_GARDENER;
        var hasAchievement14: Bool = Achievements.hasAchievement(var1760);
        var flow25: h2d.Flow = new h2d.Flow(this.fContent);
        flow25.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow25.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1760) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1779 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement14 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1779 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement14 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1779 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement14 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1779 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement14 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1779 = Assets.achievements.getTile(Std.string(var1760) + (hasAchievement14 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap13: h2d.Bitmap = new h2d.Bitmap(var1779, flow25);
        var var1812: Float = this.get_pixelScale() * 0.5;
        bitmap13.posChanged = true;
        bitmap13.scaleX = var1812;
        bitmap13.posChanged = true;
        bitmap13.scaleY = var1812;
        var flow26: h2d.Flow = new h2d.Flow(flow25);
        var var86: Int = Std.int(this.get_pixelScale() * 3.0);
        var86 = -var86;
        flow26.set_paddingTop(var86);
        flow26.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow26.set_isVertical(true);
        var86 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap13.tile.width * bitmap13.scaleX - flow25.horizontalSpacing);
        if (!hasAchievement14 && false) {
            var1843 = Lang.t.get("???", null);
        } else {
            var1843 = Lang.getAchievementName(var1760);
        }
        var makeText26: Text = Assets.makeText(var1843, null, true, flow26);
        makeText26.maxWidthWanted = var86;
        makeText26.onResize();
        if (!hasAchievement14 && false) {
            var1854 = Lang.t.get("???", null);
        } else {
            var1854 = Lang.getAchievementDesc(var1760);
        }
        var makeText27: Text = Assets.makeText(var1854, Text.COLORS.get("ST"), false, flow26);
        makeText27.maxWidthWanted = var86;
        makeText27.onResize();
        if (!hasAchievement14) {
            flow26.alpha = 0.5;
        }
        var var1865: EAchievement = EAchievement.BIOME_REACHED_STILTVILLAGE;
        var hasAchievement15: Bool = Achievements.hasAchievement(var1865);
        var flow27: h2d.Flow = new h2d.Flow(this.fContent);
        flow27.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow27.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1865) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1884 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement15 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1884 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement15 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1884 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement15 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1884 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement15 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1884 = Assets.achievements.getTile(Std.string(var1865) + (hasAchievement15 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap14: h2d.Bitmap = new h2d.Bitmap(var1884, flow27);
        var var1917: Float = this.get_pixelScale() * 0.5;
        bitmap14.posChanged = true;
        bitmap14.scaleX = var1917;
        bitmap14.posChanged = true;
        bitmap14.scaleY = var1917;
        var flow28: h2d.Flow = new h2d.Flow(flow27);
        var var90: Int = Std.int(this.get_pixelScale() * 3.0);
        var90 = -var90;
        flow28.set_paddingTop(var90);
        flow28.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow28.set_isVertical(true);
        var90 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap14.tile.width * bitmap14.scaleX - flow27.horizontalSpacing);
        if (!hasAchievement15 && false) {
            var1948 = Lang.t.get("???", null);
        } else {
            var1948 = Lang.getAchievementName(var1865);
        }
        var makeText28: Text = Assets.makeText(var1948, null, true, flow28);
        makeText28.maxWidthWanted = var90;
        makeText28.onResize();
        if (!hasAchievement15 && false) {
            var1959 = Lang.t.get("???", null);
        } else {
            var1959 = Lang.getAchievementDesc(var1865);
        }
        var makeText29: Text = Assets.makeText(var1959, Text.COLORS.get("ST"), false, flow28);
        makeText29.maxWidthWanted = var90;
        makeText29.onResize();
        if (!hasAchievement15) {
            flow28.alpha = 0.5;
        }
        var var1970: EAchievement = EAchievement.BIOME_REACHED_CEMETERY;
        var hasAchievement16: Bool = Achievements.hasAchievement(var1970);
        var flow29: h2d.Flow = new h2d.Flow(this.fContent);
        flow29.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow29.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var1970) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var1989 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement16 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var1989 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement16 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var1989 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement16 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var1989 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement16 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var1989 = Assets.achievements.getTile(Std.string(var1970) + (hasAchievement16 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap15: h2d.Bitmap = new h2d.Bitmap(var1989, flow29);
        var var2022: Float = this.get_pixelScale() * 0.5;
        bitmap15.posChanged = true;
        bitmap15.scaleX = var2022;
        bitmap15.posChanged = true;
        bitmap15.scaleY = var2022;
        var flow30: h2d.Flow = new h2d.Flow(flow29);
        var var94: Int = Std.int(this.get_pixelScale() * 3.0);
        var94 = -var94;
        flow30.set_paddingTop(var94);
        flow30.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow30.set_isVertical(true);
        var94 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap15.tile.width * bitmap15.scaleX - flow29.horizontalSpacing);
        if (!hasAchievement16 && false) {
            var2053 = Lang.t.get("???", null);
        } else {
            var2053 = Lang.getAchievementName(var1970);
        }
        var makeText30: Text = Assets.makeText(var2053, null, true, flow30);
        makeText30.maxWidthWanted = var94;
        makeText30.onResize();
        if (!hasAchievement16 && false) {
            var2064 = Lang.t.get("???", null);
        } else {
            var2064 = Lang.getAchievementDesc(var1970);
        }
        var makeText31: Text = Assets.makeText(var2064, Text.COLORS.get("ST"), false, flow30);
        makeText31.maxWidthWanted = var94;
        makeText31.onResize();
        if (!hasAchievement16) {
            flow30.alpha = 0.5;
        }
        var var2075: EAchievement = EAchievement.BIOME_REACHED_ANCIENTTEMPLE;
        var hasAchievement17: Bool = Achievements.hasAchievement(var2075);
        var flow31: h2d.Flow = new h2d.Flow(this.fContent);
        flow31.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow31.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2075) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2094 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement17 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2094 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement17 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2094 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement17 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2094 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement17 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2094 = Assets.achievements.getTile(Std.string(var2075) + (hasAchievement17 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap16: h2d.Bitmap = new h2d.Bitmap(var2094, flow31);
        var var2127: Float = this.get_pixelScale() * 0.5;
        bitmap16.posChanged = true;
        bitmap16.scaleX = var2127;
        bitmap16.posChanged = true;
        bitmap16.scaleY = var2127;
        var flow32: h2d.Flow = new h2d.Flow(flow31);
        var var98: Int = Std.int(this.get_pixelScale() * 3.0);
        var98 = -var98;
        flow32.set_paddingTop(var98);
        flow32.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow32.set_isVertical(true);
        var98 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap16.tile.width * bitmap16.scaleX - flow31.horizontalSpacing);
        if (!hasAchievement17 && false) {
            var2158 = Lang.t.get("???", null);
        } else {
            var2158 = Lang.getAchievementName(var2075);
        }
        var makeText32: Text = Assets.makeText(var2158, null, true, flow32);
        makeText32.maxWidthWanted = var98;
        makeText32.onResize();
        if (!hasAchievement17 && false) {
            var2169 = Lang.t.get("???", null);
        } else {
            var2169 = Lang.getAchievementDesc(var2075);
        }
        var makeText33: Text = Assets.makeText(var2169, Text.COLORS.get("ST"), false, flow32);
        makeText33.maxWidthWanted = var98;
        makeText33.onResize();
        if (!hasAchievement17) {
            flow32.alpha = 0.5;
        }
        var var2180: EAchievement = EAchievement.BIOME_REACHED_CRYPT;
        var hasAchievement18: Bool = Achievements.hasAchievement(var2180);
        var flow33: h2d.Flow = new h2d.Flow(this.fContent);
        flow33.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow33.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2180) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2199 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement18 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2199 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement18 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2199 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement18 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2199 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement18 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2199 = Assets.achievements.getTile(Std.string(var2180) + (hasAchievement18 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap17: h2d.Bitmap = new h2d.Bitmap(var2199, flow33);
        var var2232: Float = this.get_pixelScale() * 0.5;
        bitmap17.posChanged = true;
        bitmap17.scaleX = var2232;
        bitmap17.posChanged = true;
        bitmap17.scaleY = var2232;
        var flow34: h2d.Flow = new h2d.Flow(flow33);
        var var102: Int = Std.int(this.get_pixelScale() * 3.0);
        var102 = -var102;
        flow34.set_paddingTop(var102);
        flow34.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow34.set_isVertical(true);
        var102 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap17.tile.width * bitmap17.scaleX - flow33.horizontalSpacing);
        if (!hasAchievement18 && false) {
            var2263 = Lang.t.get("???", null);
        } else {
            var2263 = Lang.getAchievementName(var2180);
        }
        var makeText34: Text = Assets.makeText(var2263, null, true, flow34);
        makeText34.maxWidthWanted = var102;
        makeText34.onResize();
        if (!hasAchievement18 && false) {
            var2274 = Lang.t.get("???", null);
        } else {
            var2274 = Lang.getAchievementDesc(var2180);
        }
        var makeText35: Text = Assets.makeText(var2274, Text.COLORS.get("ST"), false, flow34);
        makeText35.maxWidthWanted = var102;
        makeText35.onResize();
        if (!hasAchievement18) {
            flow34.alpha = 0.5;
        }
        var var2285: EAchievement = EAchievement.BIOME_REACHED_PRISONDEPTH;
        var hasAchievement19: Bool = Achievements.hasAchievement(var2285);
        var flow35: h2d.Flow = new h2d.Flow(this.fContent);
        flow35.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow35.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2285) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2304 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement19 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2304 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement19 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2304 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement19 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2304 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement19 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2304 = Assets.achievements.getTile(Std.string(var2285) + (hasAchievement19 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap18: h2d.Bitmap = new h2d.Bitmap(var2304, flow35);
        var var2337: Float = this.get_pixelScale() * 0.5;
        bitmap18.posChanged = true;
        bitmap18.scaleX = var2337;
        bitmap18.posChanged = true;
        bitmap18.scaleY = var2337;
        var flow36: h2d.Flow = new h2d.Flow(flow35);
        var var106: Int = Std.int(this.get_pixelScale() * 3.0);
        var106 = -var106;
        flow36.set_paddingTop(var106);
        flow36.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow36.set_isVertical(true);
        var106 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap18.tile.width * bitmap18.scaleX - flow35.horizontalSpacing);
        if (!hasAchievement19 && false) {
            var2368 = Lang.t.get("???", null);
        } else {
            var2368 = Lang.getAchievementName(var2285);
        }
        var makeText36: Text = Assets.makeText(var2368, null, true, flow36);
        makeText36.maxWidthWanted = var106;
        makeText36.onResize();
        if (!hasAchievement19 && false) {
            var2379 = Lang.t.get("???", null);
        } else {
            var2379 = Lang.getAchievementDesc(var2285);
        }
        var makeText37: Text = Assets.makeText(var2379, Text.COLORS.get("ST"), false, flow36);
        makeText37.maxWidthWanted = var106;
        makeText37.onResize();
        if (!hasAchievement19) {
            flow36.alpha = 0.5;
        }
        var var2390: EAchievement = EAchievement.BIOME_REACHED_PRISONCORRUPT;
        var hasAchievement20: Bool = Achievements.hasAchievement(var2390);
        var flow37: h2d.Flow = new h2d.Flow(this.fContent);
        flow37.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow37.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2390) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2409 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement20 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2409 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement20 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2409 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement20 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2409 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement20 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2409 = Assets.achievements.getTile(Std.string(var2390) + (hasAchievement20 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap19: h2d.Bitmap = new h2d.Bitmap(var2409, flow37);
        var var2442: Float = this.get_pixelScale() * 0.5;
        bitmap19.posChanged = true;
        bitmap19.scaleX = var2442;
        bitmap19.posChanged = true;
        bitmap19.scaleY = var2442;
        var flow38: h2d.Flow = new h2d.Flow(flow37);
        var var110: Int = Std.int(this.get_pixelScale() * 3.0);
        var110 = -var110;
        flow38.set_paddingTop(var110);
        flow38.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow38.set_isVertical(true);
        var110 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap19.tile.width * bitmap19.scaleX - flow37.horizontalSpacing);
        if (!hasAchievement20 && false) {
            var2473 = Lang.t.get("???", null);
        } else {
            var2473 = Lang.getAchievementName(var2390);
        }
        var makeText38: Text = Assets.makeText(var2473, null, true, flow38);
        makeText38.maxWidthWanted = var110;
        makeText38.onResize();
        if (!hasAchievement20 && false) {
            var2484 = Lang.t.get("???", null);
        } else {
            var2484 = Lang.getAchievementDesc(var2390);
        }
        var makeText39: Text = Assets.makeText(var2484, Text.COLORS.get("ST"), false, flow38);
        makeText39.maxWidthWanted = var110;
        makeText39.onResize();
        if (!hasAchievement20) {
            flow38.alpha = 0.5;
        }
        var var2495: EAchievement = EAchievement.BIOME_REACHED_CLOCKTOWER;
        var hasAchievement21: Bool = Achievements.hasAchievement(var2495);
        var flow39: h2d.Flow = new h2d.Flow(this.fContent);
        flow39.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow39.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2495) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2514 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement21 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2514 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement21 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2514 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement21 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2514 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement21 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2514 = Assets.achievements.getTile(Std.string(var2495) + (hasAchievement21 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap20: h2d.Bitmap = new h2d.Bitmap(var2514, flow39);
        var var2547: Float = this.get_pixelScale() * 0.5;
        bitmap20.posChanged = true;
        bitmap20.scaleX = var2547;
        bitmap20.posChanged = true;
        bitmap20.scaleY = var2547;
        var flow40: h2d.Flow = new h2d.Flow(flow39);
        var var114: Int = Std.int(this.get_pixelScale() * 3.0);
        var114 = -var114;
        flow40.set_paddingTop(var114);
        flow40.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow40.set_isVertical(true);
        var114 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap20.tile.width * bitmap20.scaleX - flow39.horizontalSpacing);
        if (!hasAchievement21 && false) {
            var2578 = Lang.t.get("???", null);
        } else {
            var2578 = Lang.getAchievementName(var2495);
        }
        var makeText40: Text = Assets.makeText(var2578, null, true, flow40);
        makeText40.maxWidthWanted = var114;
        makeText40.onResize();
        if (!hasAchievement21 && false) {
            var2589 = Lang.t.get("???", null);
        } else {
            var2589 = Lang.getAchievementDesc(var2495);
        }
        var makeText41: Text = Assets.makeText(var2589, Text.COLORS.get("ST"), false, flow40);
        makeText41.maxWidthWanted = var114;
        makeText41.onResize();
        if (!hasAchievement21) {
            flow40.alpha = 0.5;
        }
        var var2600: EAchievement = EAchievement.BIOME_REACHED_TOPCLOCKTOWER;
        var hasAchievement22: Bool = Achievements.hasAchievement(var2600);
        var flow41: h2d.Flow = new h2d.Flow(this.fContent);
        flow41.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow41.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2600) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2619 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement22 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2619 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement22 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2619 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement22 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2619 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement22 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2619 = Assets.achievements.getTile(Std.string(var2600) + (hasAchievement22 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap21: h2d.Bitmap = new h2d.Bitmap(var2619, flow41);
        var var2652: Float = this.get_pixelScale() * 0.5;
        bitmap21.posChanged = true;
        bitmap21.scaleX = var2652;
        bitmap21.posChanged = true;
        bitmap21.scaleY = var2652;
        var flow42: h2d.Flow = new h2d.Flow(flow41);
        var var118: Int = Std.int(this.get_pixelScale() * 3.0);
        var118 = -var118;
        flow42.set_paddingTop(var118);
        flow42.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow42.set_isVertical(true);
        var118 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap21.tile.width * bitmap21.scaleX - flow41.horizontalSpacing);
        if (!hasAchievement22 && false) {
            var2683 = Lang.t.get("???", null);
        } else {
            var2683 = Lang.getAchievementName(var2600);
        }
        var makeText42: Text = Assets.makeText(var2683, null, true, flow42);
        makeText42.maxWidthWanted = var118;
        makeText42.onResize();
        if (!hasAchievement22 && false) {
            var2694 = Lang.t.get("???", null);
        } else {
            var2694 = Lang.getAchievementDesc(var2600);
        }
        var makeText43: Text = Assets.makeText(var2694, Text.COLORS.get("ST"), false, flow42);
        makeText43.maxWidthWanted = var118;
        makeText43.onResize();
        if (!hasAchievement22) {
            flow42.alpha = 0.5;
        }
        var var2705: EAchievement = EAchievement.BIOME_REACHED_CAVERN;
        var hasAchievement23: Bool = Achievements.hasAchievement(var2705);
        var flow43: h2d.Flow = new h2d.Flow(this.fContent);
        flow43.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow43.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2705) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2724 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement23 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2724 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement23 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2724 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement23 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2724 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement23 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2724 = Assets.achievements.getTile(Std.string(var2705) + (hasAchievement23 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap22: h2d.Bitmap = new h2d.Bitmap(var2724, flow43);
        var var2757: Float = this.get_pixelScale() * 0.5;
        bitmap22.posChanged = true;
        bitmap22.scaleX = var2757;
        bitmap22.posChanged = true;
        bitmap22.scaleY = var2757;
        var flow44: h2d.Flow = new h2d.Flow(flow43);
        var var122: Int = Std.int(this.get_pixelScale() * 3.0);
        var122 = -var122;
        flow44.set_paddingTop(var122);
        flow44.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow44.set_isVertical(true);
        var122 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap22.tile.width * bitmap22.scaleX - flow43.horizontalSpacing);
        if (!hasAchievement23 && false) {
            var2788 = Lang.t.get("???", null);
        } else {
            var2788 = Lang.getAchievementName(var2705);
        }
        var makeText44: Text = Assets.makeText(var2788, null, true, flow44);
        makeText44.maxWidthWanted = var122;
        makeText44.onResize();
        if (!hasAchievement23 && false) {
            var2799 = Lang.t.get("???", null);
        } else {
            var2799 = Lang.getAchievementDesc(var2705);
        }
        var makeText45: Text = Assets.makeText(var2799, Text.COLORS.get("ST"), false, flow44);
        makeText45.maxWidthWanted = var122;
        makeText45.onResize();
        if (!hasAchievement23) {
            flow44.alpha = 0.5;
        }
        var var2810: EAchievement = EAchievement.BIOME_REACHED_GIANT;
        var hasAchievement24: Bool = Achievements.hasAchievement(var2810);
        var flow45: h2d.Flow = new h2d.Flow(this.fContent);
        flow45.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow45.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2810) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2829 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement24 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2829 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement24 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2829 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement24 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2829 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement24 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2829 = Assets.achievements.getTile(Std.string(var2810) + (hasAchievement24 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap23: h2d.Bitmap = new h2d.Bitmap(var2829, flow45);
        var var2862: Float = this.get_pixelScale() * 0.5;
        bitmap23.posChanged = true;
        bitmap23.scaleX = var2862;
        bitmap23.posChanged = true;
        bitmap23.scaleY = var2862;
        var flow46: h2d.Flow = new h2d.Flow(flow45);
        var var126: Int = Std.int(this.get_pixelScale() * 3.0);
        var126 = -var126;
        flow46.set_paddingTop(var126);
        flow46.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow46.set_isVertical(true);
        var126 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap23.tile.width * bitmap23.scaleX - flow45.horizontalSpacing);
        if (!hasAchievement24 && false) {
            var2893 = Lang.t.get("???", null);
        } else {
            var2893 = Lang.getAchievementName(var2810);
        }
        var makeText46: Text = Assets.makeText(var2893, null, true, flow46);
        makeText46.maxWidthWanted = var126;
        makeText46.onResize();
        if (!hasAchievement24 && false) {
            var2904 = Lang.t.get("???", null);
        } else {
            var2904 = Lang.getAchievementDesc(var2810);
        }
        var makeText47: Text = Assets.makeText(var2904, Text.COLORS.get("ST"), false, flow46);
        makeText47.maxWidthWanted = var126;
        makeText47.onResize();
        if (!hasAchievement24) {
            flow46.alpha = 0.5;
        }
        var var2915: EAchievement = EAchievement.BIOME_REACHED_DISTILLERY;
        var hasAchievement25: Bool = Achievements.hasAchievement(var2915);
        var flow47: h2d.Flow = new h2d.Flow(this.fContent);
        flow47.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow47.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var2915) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var2934 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement25 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var2934 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement25 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var2934 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement25 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var2934 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement25 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var2934 = Assets.achievements.getTile(Std.string(var2915) + (hasAchievement25 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap24: h2d.Bitmap = new h2d.Bitmap(var2934, flow47);
        var var2967: Float = this.get_pixelScale() * 0.5;
        bitmap24.posChanged = true;
        bitmap24.scaleX = var2967;
        bitmap24.posChanged = true;
        bitmap24.scaleY = var2967;
        var flow48: h2d.Flow = new h2d.Flow(flow47);
        var var130: Int = Std.int(this.get_pixelScale() * 3.0);
        var130 = -var130;
        flow48.set_paddingTop(var130);
        flow48.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow48.set_isVertical(true);
        var130 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap24.tile.width * bitmap24.scaleX - flow47.horizontalSpacing);
        if (!hasAchievement25 && false) {
            var2998 = Lang.t.get("???", null);
        } else {
            var2998 = Lang.getAchievementName(var2915);
        }
        var makeText48: Text = Assets.makeText(var2998, null, true, flow48);
        makeText48.maxWidthWanted = var130;
        makeText48.onResize();
        if (!hasAchievement25 && false) {
            var3009 = Lang.t.get("???", null);
        } else {
            var3009 = Lang.getAchievementDesc(var2915);
        }
        var makeText49: Text = Assets.makeText(var3009, Text.COLORS.get("ST"), false, flow48);
        makeText49.maxWidthWanted = var130;
        makeText49.onResize();
        if (!hasAchievement25) {
            flow48.alpha = 0.5;
        }
        var var3020: EAchievement = EAchievement.BIOME_REACHED_CASTLE;
        var hasAchievement26: Bool = Achievements.hasAchievement(var3020);
        var flow49: h2d.Flow = new h2d.Flow(this.fContent);
        flow49.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow49.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3020) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3039 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement26 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3039 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement26 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3039 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement26 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3039 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement26 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3039 = Assets.achievements.getTile(Std.string(var3020) + (hasAchievement26 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap25: h2d.Bitmap = new h2d.Bitmap(var3039, flow49);
        var var3072: Float = this.get_pixelScale() * 0.5;
        bitmap25.posChanged = true;
        bitmap25.scaleX = var3072;
        bitmap25.posChanged = true;
        bitmap25.scaleY = var3072;
        var flow50: h2d.Flow = new h2d.Flow(flow49);
        var var134: Int = Std.int(this.get_pixelScale() * 3.0);
        var134 = -var134;
        flow50.set_paddingTop(var134);
        flow50.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow50.set_isVertical(true);
        var134 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap25.tile.width * bitmap25.scaleX - flow49.horizontalSpacing);
        if (!hasAchievement26 && false) {
            var3103 = Lang.t.get("???", null);
        } else {
            var3103 = Lang.getAchievementName(var3020);
        }
        var makeText50: Text = Assets.makeText(var3103, null, true, flow50);
        makeText50.maxWidthWanted = var134;
        makeText50.onResize();
        if (!hasAchievement26 && false) {
            var3114 = Lang.t.get("???", null);
        } else {
            var3114 = Lang.getAchievementDesc(var3020);
        }
        var makeText51: Text = Assets.makeText(var3114, Text.COLORS.get("ST"), false, flow50);
        makeText51.maxWidthWanted = var134;
        makeText51.onResize();
        if (!hasAchievement26) {
            flow50.alpha = 0.5;
        }
        var var3125: EAchievement = EAchievement.BIOME_REACHED_THRONE;
        var hasAchievement27: Bool = Achievements.hasAchievement(var3125);
        var flow51: h2d.Flow = new h2d.Flow(this.fContent);
        flow51.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow51.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3125) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3144 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement27 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3144 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement27 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3144 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement27 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3144 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement27 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3144 = Assets.achievements.getTile(Std.string(var3125) + (hasAchievement27 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap26: h2d.Bitmap = new h2d.Bitmap(var3144, flow51);
        var var3177: Float = this.get_pixelScale() * 0.5;
        bitmap26.posChanged = true;
        bitmap26.scaleX = var3177;
        bitmap26.posChanged = true;
        bitmap26.scaleY = var3177;
        var flow52: h2d.Flow = new h2d.Flow(flow51);
        var var138: Int = Std.int(this.get_pixelScale() * 3.0);
        var138 = -var138;
        flow52.set_paddingTop(var138);
        flow52.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow52.set_isVertical(true);
        var138 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap26.tile.width * bitmap26.scaleX - flow51.horizontalSpacing);
        if (!hasAchievement27 && false) {
            var3208 = Lang.t.get("???", null);
        } else {
            var3208 = Lang.getAchievementName(var3125);
        }
        var makeText52: Text = Assets.makeText(var3208, null, true, flow52);
        makeText52.maxWidthWanted = var138;
        makeText52.onResize();
        if (!hasAchievement27 && false) {
            var3219 = Lang.t.get("???", null);
        } else {
            var3219 = Lang.getAchievementDesc(var3125);
        }
        var makeText53: Text = Assets.makeText(var3219, Text.COLORS.get("ST"), false, flow52);
        makeText53.maxWidthWanted = var138;
        makeText53.onResize();
        if (!hasAchievement27) {
            flow52.alpha = 0.5;
        }
        var var3230: EAchievement = EAchievement.BIOME_REACHED_ASTROLAB;
        var hasAchievement28: Bool = Achievements.hasAchievement(var3230);
        var flow53: h2d.Flow = new h2d.Flow(this.fContent);
        flow53.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow53.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3230) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3249 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement28 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3249 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement28 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3249 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement28 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3249 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement28 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3249 = Assets.achievements.getTile(Std.string(var3230) + (hasAchievement28 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap27: h2d.Bitmap = new h2d.Bitmap(var3249, flow53);
        var var3282: Float = this.get_pixelScale() * 0.5;
        bitmap27.posChanged = true;
        bitmap27.scaleX = var3282;
        bitmap27.posChanged = true;
        bitmap27.scaleY = var3282;
        var flow54: h2d.Flow = new h2d.Flow(flow53);
        var var142: Int = Std.int(this.get_pixelScale() * 3.0);
        var142 = -var142;
        flow54.set_paddingTop(var142);
        flow54.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow54.set_isVertical(true);
        var142 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap27.tile.width * bitmap27.scaleX - flow53.horizontalSpacing);
        if (!hasAchievement28) {
            var3312 = Lang.t.get("???", null);
        } else {
            var3312 = Lang.getAchievementName(var3230);
        }
        var makeText54: Text = Assets.makeText(var3312, null, true, flow54);
        makeText54.maxWidthWanted = var142;
        makeText54.onResize();
        if (!hasAchievement28) {
            var3322 = Lang.t.get("???", null);
        } else {
            var3322 = Lang.getAchievementDesc(var3230);
        }
        var makeText55: Text = Assets.makeText(var3322, Text.COLORS.get("ST"), false, flow54);
        makeText55.maxWidthWanted = var142;
        makeText55.onResize();
        if (!hasAchievement28) {
            flow54.alpha = 0.5;
        }
        var var3333: EAchievement = EAchievement.BIOME_REACHED_OBSERVATORY;
        var hasAchievement29: Bool = Achievements.hasAchievement(var3333);
        var flow55: h2d.Flow = new h2d.Flow(this.fContent);
        flow55.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow55.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3333) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3352 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement29 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3352 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement29 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3352 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement29 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3352 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement29 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3352 = Assets.achievements.getTile(Std.string(var3333) + (hasAchievement29 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap28: h2d.Bitmap = new h2d.Bitmap(var3352, flow55);
        var var3385: Float = this.get_pixelScale() * 0.5;
        bitmap28.posChanged = true;
        bitmap28.scaleX = var3385;
        bitmap28.posChanged = true;
        bitmap28.scaleY = var3385;
        var flow56: h2d.Flow = new h2d.Flow(flow55);
        var var146: Int = Std.int(this.get_pixelScale() * 3.0);
        var146 = -var146;
        flow56.set_paddingTop(var146);
        flow56.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow56.set_isVertical(true);
        var146 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap28.tile.width * bitmap28.scaleX - flow55.horizontalSpacing);
        if (!hasAchievement29) {
            var3415 = Lang.t.get("???", null);
        } else {
            var3415 = Lang.getAchievementName(var3333);
        }
        var makeText56: Text = Assets.makeText(var3415, null, true, flow56);
        makeText56.maxWidthWanted = var146;
        makeText56.onResize();
        if (!hasAchievement29) {
            var3425 = Lang.t.get("???", null);
        } else {
            var3425 = Lang.getAchievementDesc(var3333);
        }
        var makeText57: Text = Assets.makeText(var3425, Text.COLORS.get("ST"), false, flow56);
        makeText57.maxWidthWanted = var146;
        makeText57.onResize();
        if (!hasAchievement29) {
            flow56.alpha = 0.5;
        }
        var var3436: EAchievement = EAchievement.BIOME_REACHED_SHIPWRECK;
        var hasAchievement30: Bool = Achievements.hasAchievement(var3436);
        var flow57: h2d.Flow = new h2d.Flow(this.fContent);
        flow57.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow57.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3436) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3455 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement30 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3455 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement30 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3455 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement30 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3455 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement30 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3455 = Assets.achievements.getTile(Std.string(var3436) + (hasAchievement30 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap29: h2d.Bitmap = new h2d.Bitmap(var3455, flow57);
        var var3488: Float = this.get_pixelScale() * 0.5;
        bitmap29.posChanged = true;
        bitmap29.scaleX = var3488;
        bitmap29.posChanged = true;
        bitmap29.scaleY = var3488;
        var flow58: h2d.Flow = new h2d.Flow(flow57);
        var var150: Int = Std.int(this.get_pixelScale() * 3.0);
        var150 = -var150;
        flow58.set_paddingTop(var150);
        flow58.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow58.set_isVertical(true);
        var150 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap29.tile.width * bitmap29.scaleX - flow57.horizontalSpacing);
        if (!hasAchievement30 && false) {
            var3519 = Lang.t.get("???", null);
        } else {
            var3519 = Lang.getAchievementName(var3436);
        }
        var makeText58: Text = Assets.makeText(var3519, null, true, flow58);
        makeText58.maxWidthWanted = var150;
        makeText58.onResize();
        if (!hasAchievement30 && false) {
            var3530 = Lang.t.get("???", null);
        } else {
            var3530 = Lang.getAchievementDesc(var3436);
        }
        var makeText59: Text = Assets.makeText(var3530, Text.COLORS.get("ST"), false, flow58);
        makeText59.maxWidthWanted = var150;
        makeText59.onResize();
        if (!hasAchievement30) {
            flow58.alpha = 0.5;
        }
        var var3541: EAchievement = EAchievement.BIOME_REACHED_LIGHTHOUSE;
        var hasAchievement31: Bool = Achievements.hasAchievement(var3541);
        var flow59: h2d.Flow = new h2d.Flow(this.fContent);
        flow59.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow59.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3541) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3560 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement31 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3560 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement31 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3560 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement31 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3560 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement31 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3560 = Assets.achievements.getTile(Std.string(var3541) + (hasAchievement31 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap30: h2d.Bitmap = new h2d.Bitmap(var3560, flow59);
        var var3593: Float = this.get_pixelScale() * 0.5;
        bitmap30.posChanged = true;
        bitmap30.scaleX = var3593;
        bitmap30.posChanged = true;
        bitmap30.scaleY = var3593;
        var flow60: h2d.Flow = new h2d.Flow(flow59);
        var var154: Int = Std.int(this.get_pixelScale() * 3.0);
        var154 = -var154;
        flow60.set_paddingTop(var154);
        flow60.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow60.set_isVertical(true);
        var154 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap30.tile.width * bitmap30.scaleX - flow59.horizontalSpacing);
        if (!hasAchievement31 && false) {
            var3624 = Lang.t.get("???", null);
        } else {
            var3624 = Lang.getAchievementName(var3541);
        }
        var makeText60: Text = Assets.makeText(var3624, null, true, flow60);
        makeText60.maxWidthWanted = var154;
        makeText60.onResize();
        if (!hasAchievement31 && false) {
            var3635 = Lang.t.get("???", null);
        } else {
            var3635 = Lang.getAchievementDesc(var3541);
        }
        var makeText61: Text = Assets.makeText(var3635, Text.COLORS.get("ST"), false, flow60);
        makeText61.maxWidthWanted = var154;
        makeText61.onResize();
        if (!hasAchievement31) {
            flow60.alpha = 0.5;
        }
        var var3646: EAchievement = EAchievement.BIOME_REACHED_QUEENARENA;
        var hasAchievement32: Bool = Achievements.hasAchievement(var3646);
        var flow61: h2d.Flow = new h2d.Flow(this.fContent);
        flow61.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow61.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3646) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3665 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement32 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3665 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement32 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3665 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement32 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3665 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement32 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3665 = Assets.achievements.getTile(Std.string(var3646) + (hasAchievement32 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap31: h2d.Bitmap = new h2d.Bitmap(var3665, flow61);
        var var3698: Float = this.get_pixelScale() * 0.5;
        bitmap31.posChanged = true;
        bitmap31.scaleX = var3698;
        bitmap31.posChanged = true;
        bitmap31.scaleY = var3698;
        var flow62: h2d.Flow = new h2d.Flow(flow61);
        var var158: Int = Std.int(this.get_pixelScale() * 3.0);
        var158 = -var158;
        flow62.set_paddingTop(var158);
        flow62.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow62.set_isVertical(true);
        var158 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap31.tile.width * bitmap31.scaleX - flow61.horizontalSpacing);
        if (!hasAchievement32 && false) {
            var3729 = Lang.t.get("???", null);
        } else {
            var3729 = Lang.getAchievementName(var3646);
        }
        var makeText62: Text = Assets.makeText(var3729, null, true, flow62);
        makeText62.maxWidthWanted = var158;
        makeText62.onResize();
        if (!hasAchievement32 && false) {
            var3740 = Lang.t.get("???", null);
        } else {
            var3740 = Lang.getAchievementDesc(var3646);
        }
        var makeText63: Text = Assets.makeText(var3740, Text.COLORS.get("ST"), false, flow62);
        makeText63.maxWidthWanted = var158;
        makeText63.onResize();
        if (!hasAchievement32) {
            flow62.alpha = 0.5;
        }
        var var3751: EAchievement = EAchievement.BIOME_REACHED_BANK;
        var hasAchievement33: Bool = Achievements.hasAchievement(var3751);
        var flow63: h2d.Flow = new h2d.Flow(this.fContent);
        flow63.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow63.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3751) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3770 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement33 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3770 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement33 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3770 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement33 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3770 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement33 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3770 = Assets.achievements.getTile(Std.string(var3751) + (hasAchievement33 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap32: h2d.Bitmap = new h2d.Bitmap(var3770, flow63);
        var var3803: Float = this.get_pixelScale() * 0.5;
        bitmap32.posChanged = true;
        bitmap32.scaleX = var3803;
        bitmap32.posChanged = true;
        bitmap32.scaleY = var3803;
        var flow64: h2d.Flow = new h2d.Flow(flow63);
        var var162: Int = Std.int(this.get_pixelScale() * 3.0);
        var162 = -var162;
        flow64.set_paddingTop(var162);
        flow64.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow64.set_isVertical(true);
        var162 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap32.tile.width * bitmap32.scaleX - flow63.horizontalSpacing);
        if (!hasAchievement33 && false) {
            var3834 = Lang.t.get("???", null);
        } else {
            var3834 = Lang.getAchievementName(var3751);
        }
        var makeText64: Text = Assets.makeText(var3834, null, true, flow64);
        makeText64.maxWidthWanted = var162;
        makeText64.onResize();
        if (!hasAchievement33 && false) {
            var3845 = Lang.t.get("???", null);
        } else {
            var3845 = Lang.getAchievementDesc(var3751);
        }
        var makeText65: Text = Assets.makeText(var3845, Text.COLORS.get("ST"), false, flow64);
        makeText65.maxWidthWanted = var162;
        makeText65.onResize();
        if (!hasAchievement33) {
            flow64.alpha = 0.5;
        }
        var var3856: EAchievement = EAchievement.FEAT_DEBT;
        var hasAchievement34: Bool = Achievements.hasAchievement(var3856);
        var flow65: h2d.Flow = new h2d.Flow(this.fContent);
        flow65.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow65.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3856) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3875 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement34 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3875 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement34 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3875 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement34 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3875 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement34 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3875 = Assets.achievements.getTile(Std.string(var3856) + (hasAchievement34 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap33: h2d.Bitmap = new h2d.Bitmap(var3875, flow65);
        var var3908: Float = this.get_pixelScale() * 0.5;
        bitmap33.posChanged = true;
        bitmap33.scaleX = var3908;
        bitmap33.posChanged = true;
        bitmap33.scaleY = var3908;
        var flow66: h2d.Flow = new h2d.Flow(flow65);
        var var166: Int = Std.int(this.get_pixelScale() * 3.0);
        var166 = -var166;
        flow66.set_paddingTop(var166);
        flow66.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow66.set_isVertical(true);
        var166 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap33.tile.width * bitmap33.scaleX - flow65.horizontalSpacing);
        if (!hasAchievement34 && false) {
            var3939 = Lang.t.get("???", null);
        } else {
            var3939 = Lang.getAchievementName(var3856);
        }
        var makeText66: Text = Assets.makeText(var3939, null, true, flow66);
        makeText66.maxWidthWanted = var166;
        makeText66.onResize();
        if (!hasAchievement34 && false) {
            var3950 = Lang.t.get("???", null);
        } else {
            var3950 = Lang.getAchievementDesc(var3856);
        }
        var makeText67: Text = Assets.makeText(var3950, Text.COLORS.get("ST"), false, flow66);
        makeText67.maxWidthWanted = var166;
        makeText67.onResize();
        if (!hasAchievement34) {
            flow66.alpha = 0.5;
        }
        var var3961: EAchievement = EAchievement.FIGHT_BEAT_MIMIC;
        var hasAchievement35: Bool = Achievements.hasAchievement(var3961);
        var flow67: h2d.Flow = new h2d.Flow(this.fContent);
        flow67.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow67.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var3961) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var3980 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement35 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var3980 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement35 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var3980 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement35 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var3980 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement35 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var3980 = Assets.achievements.getTile(Std.string(var3961) + (hasAchievement35 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap34: h2d.Bitmap = new h2d.Bitmap(var3980, flow67);
        var var4013: Float = this.get_pixelScale() * 0.5;
        bitmap34.posChanged = true;
        bitmap34.scaleX = var4013;
        bitmap34.posChanged = true;
        bitmap34.scaleY = var4013;
        var flow68: h2d.Flow = new h2d.Flow(flow67);
        var var170: Int = Std.int(this.get_pixelScale() * 3.0);
        var170 = -var170;
        flow68.set_paddingTop(var170);
        flow68.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow68.set_isVertical(true);
        var170 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap34.tile.width * bitmap34.scaleX - flow67.horizontalSpacing);
        if (!hasAchievement35) {
            var4043 = Lang.t.get("???", null);
        } else {
            var4043 = Lang.getAchievementName(var3961);
        }
        var makeText68: Text = Assets.makeText(var4043, null, true, flow68);
        makeText68.maxWidthWanted = var170;
        makeText68.onResize();
        if (!hasAchievement35) {
            var4053 = Lang.t.get("???", null);
        } else {
            var4053 = Lang.getAchievementDesc(var3961);
        }
        var makeText69: Text = Assets.makeText(var4053, Text.COLORS.get("ST"), false, flow68);
        makeText69.maxWidthWanted = var170;
        makeText69.onResize();
        if (!hasAchievement35) {
            flow68.alpha = 0.5;
        }
        var var4064: EAchievement = EAchievement.BIOME_REACHED_PGARDEN;
        var hasAchievement36: Bool = Achievements.hasAchievement(var4064);
        var flow69: h2d.Flow = new h2d.Flow(this.fContent);
        flow69.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow69.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4064) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4083 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement36 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4083 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement36 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4083 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement36 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4083 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement36 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4083 = Assets.achievements.getTile(Std.string(var4064) + (hasAchievement36 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap35: h2d.Bitmap = new h2d.Bitmap(var4083, flow69);
        var var4116: Float = this.get_pixelScale() * 0.5;
        bitmap35.posChanged = true;
        bitmap35.scaleX = var4116;
        bitmap35.posChanged = true;
        bitmap35.scaleY = var4116;
        var flow70: h2d.Flow = new h2d.Flow(flow69);
        var var174: Int = Std.int(this.get_pixelScale() * 3.0);
        var174 = -var174;
        flow70.set_paddingTop(var174);
        flow70.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow70.set_isVertical(true);
        var174 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap35.tile.width * bitmap35.scaleX - flow69.horizontalSpacing);
        if (!hasAchievement36 && false) {
            var4147 = Lang.t.get("???", null);
        } else {
            var4147 = Lang.getAchievementName(var4064);
        }
        var makeText70: Text = Assets.makeText(var4147, null, true, flow70);
        makeText70.maxWidthWanted = var174;
        makeText70.onResize();
        if (!hasAchievement36 && false) {
            var4158 = Lang.t.get("???", null);
        } else {
            var4158 = Lang.getAchievementDesc(var4064);
        }
        var makeText71: Text = Assets.makeText(var4158, Text.COLORS.get("ST"), false, flow70);
        makeText71.maxWidthWanted = var174;
        makeText71.onResize();
        if (!hasAchievement36) {
            flow70.alpha = 0.5;
        }
        var var4169: EAchievement = EAchievement.BIOME_REACHED_PCASTLE;
        var hasAchievement37: Bool = Achievements.hasAchievement(var4169);
        var flow71: h2d.Flow = new h2d.Flow(this.fContent);
        flow71.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow71.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4169) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4188 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement37 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4188 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement37 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4188 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement37 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4188 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement37 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4188 = Assets.achievements.getTile(Std.string(var4169) + (hasAchievement37 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap36: h2d.Bitmap = new h2d.Bitmap(var4188, flow71);
        var var4221: Float = this.get_pixelScale() * 0.5;
        bitmap36.posChanged = true;
        bitmap36.scaleX = var4221;
        bitmap36.posChanged = true;
        bitmap36.scaleY = var4221;
        var flow72: h2d.Flow = new h2d.Flow(flow71);
        var var178: Int = Std.int(this.get_pixelScale() * 3.0);
        var178 = -var178;
        flow72.set_paddingTop(var178);
        flow72.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow72.set_isVertical(true);
        var178 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap36.tile.width * bitmap36.scaleX - flow71.horizontalSpacing);
        if (!hasAchievement37 && false) {
            var4252 = Lang.t.get("???", null);
        } else {
            var4252 = Lang.getAchievementName(var4169);
        }
        var makeText72: Text = Assets.makeText(var4252, null, true, flow72);
        makeText72.maxWidthWanted = var178;
        makeText72.onResize();
        if (!hasAchievement37 && false) {
            var4263 = Lang.t.get("???", null);
        } else {
            var4263 = Lang.getAchievementDesc(var4169);
        }
        var makeText73: Text = Assets.makeText(var4263, Text.COLORS.get("ST"), false, flow72);
        makeText73.maxWidthWanted = var178;
        makeText73.onResize();
        if (!hasAchievement37) {
            flow72.alpha = 0.5;
        }
        var var4274: EAchievement = EAchievement.BIOME_REACHED_DEATH;
        var hasAchievement38: Bool = Achievements.hasAchievement(var4274);
        var flow73: h2d.Flow = new h2d.Flow(this.fContent);
        flow73.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow73.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4274) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4293 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement38 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4293 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement38 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4293 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement38 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4293 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement38 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4293 = Assets.achievements.getTile(Std.string(var4274) + (hasAchievement38 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap37: h2d.Bitmap = new h2d.Bitmap(var4293, flow73);
        var var4326: Float = this.get_pixelScale() * 0.5;
        bitmap37.posChanged = true;
        bitmap37.scaleX = var4326;
        bitmap37.posChanged = true;
        bitmap37.scaleY = var4326;
        var flow74: h2d.Flow = new h2d.Flow(flow73);
        var var182: Int = Std.int(this.get_pixelScale() * 3.0);
        var182 = -var182;
        flow74.set_paddingTop(var182);
        flow74.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow74.set_isVertical(true);
        var182 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap37.tile.width * bitmap37.scaleX - flow73.horizontalSpacing);
        if (!hasAchievement38 && false) {
            var4357 = Lang.t.get("???", null);
        } else {
            var4357 = Lang.getAchievementName(var4274);
        }
        var makeText74: Text = Assets.makeText(var4357, null, true, flow74);
        makeText74.maxWidthWanted = var182;
        makeText74.onResize();
        if (!hasAchievement38 && false) {
            var4368 = Lang.t.get("???", null);
        } else {
            var4368 = Lang.getAchievementDesc(var4274);
        }
        var makeText75: Text = Assets.makeText(var4368, Text.COLORS.get("ST"), false, flow74);
        makeText75.maxWidthWanted = var182;
        makeText75.onResize();
        if (!hasAchievement38) {
            flow74.alpha = 0.5;
        }
        var var4379: EAchievement = EAchievement.BIOME_REACHED_DOOKU;
        var hasAchievement39: Bool = Achievements.hasAchievement(var4379);
        var flow75: h2d.Flow = new h2d.Flow(this.fContent);
        flow75.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow75.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4379) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4398 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement39 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4398 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement39 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4398 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement39 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4398 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement39 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4398 = Assets.achievements.getTile(Std.string(var4379) + (hasAchievement39 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap38: h2d.Bitmap = new h2d.Bitmap(var4398, flow75);
        var var4431: Float = this.get_pixelScale() * 0.5;
        bitmap38.posChanged = true;
        bitmap38.scaleX = var4431;
        bitmap38.posChanged = true;
        bitmap38.scaleY = var4431;
        var flow76: h2d.Flow = new h2d.Flow(flow75);
        var var186: Int = Std.int(this.get_pixelScale() * 3.0);
        var186 = -var186;
        flow76.set_paddingTop(var186);
        flow76.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow76.set_isVertical(true);
        var186 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap38.tile.width * bitmap38.scaleX - flow75.horizontalSpacing);
        if (!hasAchievement39 && false) {
            var4462 = Lang.t.get("???", null);
        } else {
            var4462 = Lang.getAchievementName(var4379);
        }
        var makeText76: Text = Assets.makeText(var4462, null, true, flow76);
        makeText76.maxWidthWanted = var186;
        makeText76.onResize();
        if (!hasAchievement39 && false) {
            var4473 = Lang.t.get("???", null);
        } else {
            var4473 = Lang.getAchievementDesc(var4379);
        }
        var makeText77: Text = Assets.makeText(var4473, Text.COLORS.get("ST"), false, flow76);
        makeText77.maxWidthWanted = var186;
        makeText77.onResize();
        if (!hasAchievement39) {
            flow76.alpha = 0.5;
        }
        var var4484: EAchievement = EAchievement.FIGHT_BEAT_DEATH;
        var hasAchievement40: Bool = Achievements.hasAchievement(var4484);
        var flow77: h2d.Flow = new h2d.Flow(this.fContent);
        flow77.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow77.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4484) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4503 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement40 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4503 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement40 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4503 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement40 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4503 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement40 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4503 = Assets.achievements.getTile(Std.string(var4484) + (hasAchievement40 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap39: h2d.Bitmap = new h2d.Bitmap(var4503, flow77);
        var var4536: Float = this.get_pixelScale() * 0.5;
        bitmap39.posChanged = true;
        bitmap39.scaleX = var4536;
        bitmap39.posChanged = true;
        bitmap39.scaleY = var4536;
        var flow78: h2d.Flow = new h2d.Flow(flow77);
        var var190: Int = Std.int(this.get_pixelScale() * 3.0);
        var190 = -var190;
        flow78.set_paddingTop(var190);
        flow78.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow78.set_isVertical(true);
        var190 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap39.tile.width * bitmap39.scaleX - flow77.horizontalSpacing);
        if (!hasAchievement40) {
            var4566 = Lang.t.get("???", null);
        } else {
            var4566 = Lang.getAchievementName(var4484);
        }
        var makeText78: Text = Assets.makeText(var4566, null, true, flow78);
        makeText78.maxWidthWanted = var190;
        makeText78.onResize();
        if (!hasAchievement40) {
            var4576 = Lang.t.get("???", null);
        } else {
            var4576 = Lang.getAchievementDesc(var4484);
        }
        var makeText79: Text = Assets.makeText(var4576, Text.COLORS.get("ST"), false, flow78);
        makeText79.maxWidthWanted = var190;
        makeText79.onResize();
        if (!hasAchievement40) {
            flow78.alpha = 0.5;
        }
        var var4587: EAchievement = EAchievement.FIGHT_BEAT_DEATH_NODAMAGE;
        var hasAchievement41: Bool = Achievements.hasAchievement(var4587);
        var flow79: h2d.Flow = new h2d.Flow(this.fContent);
        flow79.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow79.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4587) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4606 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement41 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4606 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement41 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4606 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement41 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4606 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement41 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4606 = Assets.achievements.getTile(Std.string(var4587) + (hasAchievement41 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap40: h2d.Bitmap = new h2d.Bitmap(var4606, flow79);
        var var4639: Float = this.get_pixelScale() * 0.5;
        bitmap40.posChanged = true;
        bitmap40.scaleX = var4639;
        bitmap40.posChanged = true;
        bitmap40.scaleY = var4639;
        var flow80: h2d.Flow = new h2d.Flow(flow79);
        var var194: Int = Std.int(this.get_pixelScale() * 3.0);
        var194 = -var194;
        flow80.set_paddingTop(var194);
        flow80.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow80.set_isVertical(true);
        var194 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap40.tile.width * bitmap40.scaleX - flow79.horizontalSpacing);
        if (!hasAchievement41) {
            var4669 = Lang.t.get("???", null);
        } else {
            var4669 = Lang.getAchievementName(var4587);
        }
        var makeText80: Text = Assets.makeText(var4669, null, true, flow80);
        makeText80.maxWidthWanted = var194;
        makeText80.onResize();
        if (!hasAchievement41) {
            var4679 = Lang.t.get("???", null);
        } else {
            var4679 = Lang.getAchievementDesc(var4587);
        }
        var makeText81: Text = Assets.makeText(var4679, Text.COLORS.get("ST"), false, flow80);
        makeText81.maxWidthWanted = var194;
        makeText81.onResize();
        if (!hasAchievement41) {
            flow80.alpha = 0.5;
        }
        var var4690: EAchievement = EAchievement.FIGHT_BEAT_DOOKU;
        var hasAchievement42: Bool = Achievements.hasAchievement(var4690);
        var flow81: h2d.Flow = new h2d.Flow(this.fContent);
        flow81.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow81.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4690) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4709 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement42 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4709 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement42 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4709 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement42 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4709 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement42 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4709 = Assets.achievements.getTile(Std.string(var4690) + (hasAchievement42 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap41: h2d.Bitmap = new h2d.Bitmap(var4709, flow81);
        var var4742: Float = this.get_pixelScale() * 0.5;
        bitmap41.posChanged = true;
        bitmap41.scaleX = var4742;
        bitmap41.posChanged = true;
        bitmap41.scaleY = var4742;
        var flow82: h2d.Flow = new h2d.Flow(flow81);
        var var198: Int = Std.int(this.get_pixelScale() * 3.0);
        var198 = -var198;
        flow82.set_paddingTop(var198);
        flow82.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow82.set_isVertical(true);
        var198 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap41.tile.width * bitmap41.scaleX - flow81.horizontalSpacing);
        if (!hasAchievement42) {
            var4772 = Lang.t.get("???", null);
        } else {
            var4772 = Lang.getAchievementName(var4690);
        }
        var makeText82: Text = Assets.makeText(var4772, null, true, flow82);
        makeText82.maxWidthWanted = var198;
        makeText82.onResize();
        if (!hasAchievement42) {
            var4782 = Lang.t.get("???", null);
        } else {
            var4782 = Lang.getAchievementDesc(var4690);
        }
        var makeText83: Text = Assets.makeText(var4782, Text.COLORS.get("ST"), false, flow82);
        makeText83.maxWidthWanted = var198;
        makeText83.onResize();
        if (!hasAchievement42) {
            flow82.alpha = 0.5;
        }
        var var4793: EAchievement = EAchievement.FIGHT_BEAT_DOOKU_BEAST;
        var hasAchievement43: Bool = Achievements.hasAchievement(var4793);
        var flow83: h2d.Flow = new h2d.Flow(this.fContent);
        flow83.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow83.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4793) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4812 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement43 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4812 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement43 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4812 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement43 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4812 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement43 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4812 = Assets.achievements.getTile(Std.string(var4793) + (hasAchievement43 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap42: h2d.Bitmap = new h2d.Bitmap(var4812, flow83);
        var var4845: Float = this.get_pixelScale() * 0.5;
        bitmap42.posChanged = true;
        bitmap42.scaleX = var4845;
        bitmap42.posChanged = true;
        bitmap42.scaleY = var4845;
        var flow84: h2d.Flow = new h2d.Flow(flow83);
        var var202: Int = Std.int(this.get_pixelScale() * 3.0);
        var202 = -var202;
        flow84.set_paddingTop(var202);
        flow84.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow84.set_isVertical(true);
        var202 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap42.tile.width * bitmap42.scaleX - flow83.horizontalSpacing);
        if (!hasAchievement43) {
            var4875 = Lang.t.get("???", null);
        } else {
            var4875 = Lang.getAchievementName(var4793);
        }
        var makeText84: Text = Assets.makeText(var4875, null, true, flow84);
        makeText84.maxWidthWanted = var202;
        makeText84.onResize();
        if (!hasAchievement43) {
            var4885 = Lang.t.get("???", null);
        } else {
            var4885 = Lang.getAchievementDesc(var4793);
        }
        var makeText85: Text = Assets.makeText(var4885, Text.COLORS.get("ST"), false, flow84);
        makeText85.maxWidthWanted = var202;
        makeText85.onResize();
        if (!hasAchievement43) {
            flow84.alpha = 0.5;
        }
        var var4896: EAchievement = EAchievement.FIGHT_BEAT_DOOKU_NODAMAGE;
        var hasAchievement44: Bool = Achievements.hasAchievement(var4896);
        var flow85: h2d.Flow = new h2d.Flow(this.fContent);
        flow85.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow85.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4896) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var4915 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement44 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var4915 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement44 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var4915 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement44 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var4915 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement44 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var4915 = Assets.achievements.getTile(Std.string(var4896) + (hasAchievement44 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap43: h2d.Bitmap = new h2d.Bitmap(var4915, flow85);
        var var4948: Float = this.get_pixelScale() * 0.5;
        bitmap43.posChanged = true;
        bitmap43.scaleX = var4948;
        bitmap43.posChanged = true;
        bitmap43.scaleY = var4948;
        var flow86: h2d.Flow = new h2d.Flow(flow85);
        var var206: Int = Std.int(this.get_pixelScale() * 3.0);
        var206 = -var206;
        flow86.set_paddingTop(var206);
        flow86.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow86.set_isVertical(true);
        var206 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap43.tile.width * bitmap43.scaleX - flow85.horizontalSpacing);
        if (!hasAchievement44) {
            var4978 = Lang.t.get("???", null);
        } else {
            var4978 = Lang.getAchievementName(var4896);
        }
        var makeText86: Text = Assets.makeText(var4978, null, true, flow86);
        makeText86.maxWidthWanted = var206;
        makeText86.onResize();
        if (!hasAchievement44) {
            var4988 = Lang.t.get("???", null);
        } else {
            var4988 = Lang.getAchievementDesc(var4896);
        }
        var makeText87: Text = Assets.makeText(var4988, Text.COLORS.get("ST"), false, flow86);
        makeText87.maxWidthWanted = var206;
        makeText87.onResize();
        if (!hasAchievement44) {
            flow86.alpha = 0.5;
        }
        var var4999: EAchievement = EAchievement.FEAT_CAT_KILL_DEATH;
        var hasAchievement45: Bool = Achievements.hasAchievement(var4999);
        var flow87: h2d.Flow = new h2d.Flow(this.fContent);
        flow87.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow87.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var4999) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5018 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement45 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5018 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement45 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5018 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement45 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5018 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement45 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5018 = Assets.achievements.getTile(Std.string(var4999) + (hasAchievement45 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap44: h2d.Bitmap = new h2d.Bitmap(var5018, flow87);
        var var5051: Float = this.get_pixelScale() * 0.5;
        bitmap44.posChanged = true;
        bitmap44.scaleX = var5051;
        bitmap44.posChanged = true;
        bitmap44.scaleY = var5051;
        var flow88: h2d.Flow = new h2d.Flow(flow87);
        var var210: Int = Std.int(this.get_pixelScale() * 3.0);
        var210 = -var210;
        flow88.set_paddingTop(var210);
        flow88.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow88.set_isVertical(true);
        var210 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap44.tile.width * bitmap44.scaleX - flow87.horizontalSpacing);
        if (!hasAchievement45) {
            var5081 = Lang.t.get("???", null);
        } else {
            var5081 = Lang.getAchievementName(var4999);
        }
        var makeText88: Text = Assets.makeText(var5081, null, true, flow88);
        makeText88.maxWidthWanted = var210;
        makeText88.onResize();
        if (!hasAchievement45) {
            var5091 = Lang.t.get("???", null);
        } else {
            var5091 = Lang.getAchievementDesc(var4999);
        }
        var makeText89: Text = Assets.makeText(var5091, Text.COLORS.get("ST"), false, flow88);
        makeText89.maxWidthWanted = var210;
        makeText89.onResize();
        if (!hasAchievement45) {
            flow88.alpha = 0.5;
        }
        var var5102: EAchievement = EAchievement.FEAT_AXE_KILL_WWOLF;
        var hasAchievement46: Bool = Achievements.hasAchievement(var5102);
        var flow89: h2d.Flow = new h2d.Flow(this.fContent);
        flow89.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow89.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5102) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5121 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement46 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5121 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement46 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5121 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement46 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5121 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement46 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5121 = Assets.achievements.getTile(Std.string(var5102) + (hasAchievement46 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap45: h2d.Bitmap = new h2d.Bitmap(var5121, flow89);
        var var5154: Float = this.get_pixelScale() * 0.5;
        bitmap45.posChanged = true;
        bitmap45.scaleX = var5154;
        bitmap45.posChanged = true;
        bitmap45.scaleY = var5154;
        var flow90: h2d.Flow = new h2d.Flow(flow89);
        var var214: Int = Std.int(this.get_pixelScale() * 3.0);
        var214 = -var214;
        flow90.set_paddingTop(var214);
        flow90.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow90.set_isVertical(true);
        var214 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap45.tile.width * bitmap45.scaleX - flow89.horizontalSpacing);
        if (!hasAchievement46 && false) {
            var5185 = Lang.t.get("???", null);
        } else {
            var5185 = Lang.getAchievementName(var5102);
        }
        var makeText90: Text = Assets.makeText(var5185, null, true, flow90);
        makeText90.maxWidthWanted = var214;
        makeText90.onResize();
        if (!hasAchievement46 && false) {
            var5196 = Lang.t.get("???", null);
        } else {
            var5196 = Lang.getAchievementDesc(var5102);
        }
        var makeText91: Text = Assets.makeText(var5196, Text.COLORS.get("ST"), false, flow90);
        makeText91.maxWidthWanted = var214;
        makeText91.onResize();
        if (!hasAchievement46) {
            flow90.alpha = 0.5;
        }
        var var5207: EAchievement = EAchievement.FEAT_VKILLER_KILL_DOOKU;
        var hasAchievement47: Bool = Achievements.hasAchievement(var5207);
        var flow91: h2d.Flow = new h2d.Flow(this.fContent);
        flow91.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow91.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5207) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5226 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement47 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5226 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement47 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5226 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement47 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5226 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement47 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5226 = Assets.achievements.getTile(Std.string(var5207) + (hasAchievement47 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap46: h2d.Bitmap = new h2d.Bitmap(var5226, flow91);
        var var5259: Float = this.get_pixelScale() * 0.5;
        bitmap46.posChanged = true;
        bitmap46.scaleX = var5259;
        bitmap46.posChanged = true;
        bitmap46.scaleY = var5259;
        var flow92: h2d.Flow = new h2d.Flow(flow91);
        var var218: Int = Std.int(this.get_pixelScale() * 3.0);
        var218 = -var218;
        flow92.set_paddingTop(var218);
        flow92.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow92.set_isVertical(true);
        var218 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap46.tile.width * bitmap46.scaleX - flow91.horizontalSpacing);
        if (!hasAchievement47) {
            var5289 = Lang.t.get("???", null);
        } else {
            var5289 = Lang.getAchievementName(var5207);
        }
        var makeText92: Text = Assets.makeText(var5289, null, true, flow92);
        makeText92.maxWidthWanted = var218;
        makeText92.onResize();
        if (!hasAchievement47) {
            var5299 = Lang.t.get("???", null);
        } else {
            var5299 = Lang.getAchievementDesc(var5207);
        }
        var makeText93: Text = Assets.makeText(var5299, Text.COLORS.get("ST"), false, flow92);
        makeText93.maxWidthWanted = var218;
        makeText93.onResize();
        if (!hasAchievement47) {
            flow92.alpha = 0.5;
        }
        var var5310: EAchievement = EAchievement.FEAT_BIBLE_MULTI_HIT;
        var hasAchievement48: Bool = Achievements.hasAchievement(var5310);
        var flow93: h2d.Flow = new h2d.Flow(this.fContent);
        flow93.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow93.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5310) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5329 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement48 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5329 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement48 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5329 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement48 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5329 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement48 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5329 = Assets.achievements.getTile(Std.string(var5310) + (hasAchievement48 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap47: h2d.Bitmap = new h2d.Bitmap(var5329, flow93);
        var var5362: Float = this.get_pixelScale() * 0.5;
        bitmap47.posChanged = true;
        bitmap47.scaleX = var5362;
        bitmap47.posChanged = true;
        bitmap47.scaleY = var5362;
        var flow94: h2d.Flow = new h2d.Flow(flow93);
        var var222: Int = Std.int(this.get_pixelScale() * 3.0);
        var222 = -var222;
        flow94.set_paddingTop(var222);
        flow94.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow94.set_isVertical(true);
        var222 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap47.tile.width * bitmap47.scaleX - flow93.horizontalSpacing);
        if (!hasAchievement48 && false) {
            var5393 = Lang.t.get("???", null);
        } else {
            var5393 = Lang.getAchievementName(var5310);
        }
        var makeText94: Text = Assets.makeText(var5393, null, true, flow94);
        makeText94.maxWidthWanted = var222;
        makeText94.onResize();
        if (!hasAchievement48 && false) {
            var5404 = Lang.t.get("???", null);
        } else {
            var5404 = Lang.getAchievementDesc(var5310);
        }
        var makeText95: Text = Assets.makeText(var5404, Text.COLORS.get("ST"), false, flow94);
        makeText95.maxWidthWanted = var222;
        makeText95.onResize();
        if (!hasAchievement48) {
            flow94.alpha = 0.5;
        }
        var fContent2: h2d.Flow = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth20: Null<Bool> = null;
        if (zzSmooth20 != null) {
            hSprite.smooth = zzSmooth20;
        }
        hSprite.posChanged = true;
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.posChanged = true;
        hSprite.scaleY = pixelScale;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite.alpha = cast(v02, Float);
        var var5439: EAchievement = EAchievement.EXPLO_GETRUNE_VINE;
        var hasAchievement49: Bool = Achievements.hasAchievement(var5439);
        var flow95: h2d.Flow = new h2d.Flow(this.fContent);
        flow95.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow95.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5439) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5458 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement49 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5458 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement49 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5458 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement49 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5458 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement49 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5458 = Assets.achievements.getTile(Std.string(var5439) + (hasAchievement49 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap48: h2d.Bitmap = new h2d.Bitmap(var5458, flow95);
        var var5491: Float = this.get_pixelScale() * 0.5;
        bitmap48.posChanged = true;
        bitmap48.scaleX = var5491;
        bitmap48.posChanged = true;
        bitmap48.scaleY = var5491;
        var flow96: h2d.Flow = new h2d.Flow(flow95);
        var var234: Int = Std.int(this.get_pixelScale() * 3.0);
        var234 = -var234;
        flow96.set_paddingTop(var234);
        flow96.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow96.set_isVertical(true);
        var234 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap48.tile.width * bitmap48.scaleX - flow95.horizontalSpacing);
        if (!hasAchievement49 && false) {
            var5522 = Lang.t.get("???", null);
        } else {
            var5522 = Lang.getAchievementName(var5439);
        }
        var makeText96: Text = Assets.makeText(var5522, null, true, flow96);
        makeText96.maxWidthWanted = var234;
        makeText96.onResize();
        if (!hasAchievement49 && false) {
            var5533 = Lang.t.get("???", null);
        } else {
            var5533 = Lang.getAchievementDesc(var5439);
        }
        var makeText97: Text = Assets.makeText(var5533, Text.COLORS.get("ST"), false, flow96);
        makeText97.maxWidthWanted = var234;
        makeText97.onResize();
        if (!hasAchievement49) {
            flow96.alpha = 0.5;
        }
        var var5544: EAchievement = EAchievement.EXPLO_GETRUNE_TELEPORT;
        var hasAchievement50: Bool = Achievements.hasAchievement(var5544);
        var flow97: h2d.Flow = new h2d.Flow(this.fContent);
        flow97.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow97.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5544) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5563 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement50 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5563 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement50 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5563 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement50 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5563 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement50 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5563 = Assets.achievements.getTile(Std.string(var5544) + (hasAchievement50 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap49: h2d.Bitmap = new h2d.Bitmap(var5563, flow97);
        var var5596: Float = this.get_pixelScale() * 0.5;
        bitmap49.posChanged = true;
        bitmap49.scaleX = var5596;
        bitmap49.posChanged = true;
        bitmap49.scaleY = var5596;
        var flow98: h2d.Flow = new h2d.Flow(flow97);
        var var238: Int = Std.int(this.get_pixelScale() * 3.0);
        var238 = -var238;
        flow98.set_paddingTop(var238);
        flow98.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow98.set_isVertical(true);
        var238 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap49.tile.width * bitmap49.scaleX - flow97.horizontalSpacing);
        if (!hasAchievement50 && false) {
            var5627 = Lang.t.get("???", null);
        } else {
            var5627 = Lang.getAchievementName(var5544);
        }
        var makeText98: Text = Assets.makeText(var5627, null, true, flow98);
        makeText98.maxWidthWanted = var238;
        makeText98.onResize();
        if (!hasAchievement50 && false) {
            var5638 = Lang.t.get("???", null);
        } else {
            var5638 = Lang.getAchievementDesc(var5544);
        }
        var makeText99: Text = Assets.makeText(var5638, Text.COLORS.get("ST"), false, flow98);
        makeText99.maxWidthWanted = var238;
        makeText99.onResize();
        if (!hasAchievement50) {
            flow98.alpha = 0.5;
        }
        var var5649: EAchievement = EAchievement.EXPLO_GETRUNE_SCORING;
        var hasAchievement51: Bool = Achievements.hasAchievement(var5649);
        var flow99: h2d.Flow = new h2d.Flow(this.fContent);
        flow99.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow99.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5649) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5668 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement51 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5668 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement51 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5668 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement51 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5668 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement51 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5668 = Assets.achievements.getTile(Std.string(var5649) + (hasAchievement51 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap50: h2d.Bitmap = new h2d.Bitmap(var5668, flow99);
        var var5701: Float = this.get_pixelScale() * 0.5;
        bitmap50.posChanged = true;
        bitmap50.scaleX = var5701;
        bitmap50.posChanged = true;
        bitmap50.scaleY = var5701;
        var flow100: h2d.Flow = new h2d.Flow(flow99);
        var var242: Int = Std.int(this.get_pixelScale() * 3.0);
        var242 = -var242;
        flow100.set_paddingTop(var242);
        flow100.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow100.set_isVertical(true);
        var242 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap50.tile.width * bitmap50.scaleX - flow99.horizontalSpacing);
        if (!hasAchievement51 && false) {
            var5732 = Lang.t.get("???", null);
        } else {
            var5732 = Lang.getAchievementName(var5649);
        }
        var makeText100: Text = Assets.makeText(var5732, null, true, flow100);
        makeText100.maxWidthWanted = var242;
        makeText100.onResize();
        if (!hasAchievement51 && false) {
            var5743 = Lang.t.get("???", null);
        } else {
            var5743 = Lang.getAchievementDesc(var5649);
        }
        var makeText101: Text = Assets.makeText(var5743, Text.COLORS.get("ST"), false, flow100);
        makeText101.maxWidthWanted = var242;
        makeText101.onResize();
        if (!hasAchievement51) {
            flow100.alpha = 0.5;
        }
        var var5754: EAchievement = EAchievement.EXPLO_GETRUNE_WALLGRAB;
        var hasAchievement52: Bool = Achievements.hasAchievement(var5754);
        var flow101: h2d.Flow = new h2d.Flow(this.fContent);
        flow101.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow101.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5754) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5773 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement52 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5773 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement52 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5773 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement52 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5773 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement52 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5773 = Assets.achievements.getTile(Std.string(var5754) + (hasAchievement52 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap51: h2d.Bitmap = new h2d.Bitmap(var5773, flow101);
        var var5806: Float = this.get_pixelScale() * 0.5;
        bitmap51.posChanged = true;
        bitmap51.scaleX = var5806;
        bitmap51.posChanged = true;
        bitmap51.scaleY = var5806;
        var flow102: h2d.Flow = new h2d.Flow(flow101);
        var var246: Int = Std.int(this.get_pixelScale() * 3.0);
        var246 = -var246;
        flow102.set_paddingTop(var246);
        flow102.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow102.set_isVertical(true);
        var246 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap51.tile.width * bitmap51.scaleX - flow101.horizontalSpacing);
        if (!hasAchievement52 && false) {
            var5837 = Lang.t.get("???", null);
        } else {
            var5837 = Lang.getAchievementName(var5754);
        }
        var makeText102: Text = Assets.makeText(var5837, null, true, flow102);
        makeText102.maxWidthWanted = var246;
        makeText102.onResize();
        if (!hasAchievement52 && false) {
            var5848 = Lang.t.get("???", null);
        } else {
            var5848 = Lang.getAchievementDesc(var5754);
        }
        var makeText103: Text = Assets.makeText(var5848, Text.COLORS.get("ST"), false, flow102);
        makeText103.maxWidthWanted = var246;
        makeText103.onResize();
        if (!hasAchievement52) {
            flow102.alpha = 0.5;
        }
        var var5859: EAchievement = EAchievement.EXPLO_GETRUNE_BREAKGROUND;
        var hasAchievement53: Bool = Achievements.hasAchievement(var5859);
        var flow103: h2d.Flow = new h2d.Flow(this.fContent);
        flow103.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow103.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5859) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var5878 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement53 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var5878 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement53 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var5878 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement53 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var5878 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement53 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var5878 = Assets.achievements.getTile(Std.string(var5859) + (hasAchievement53 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap52: h2d.Bitmap = new h2d.Bitmap(var5878, flow103);
        var var5911: Float = this.get_pixelScale() * 0.5;
        bitmap52.posChanged = true;
        bitmap52.scaleX = var5911;
        bitmap52.posChanged = true;
        bitmap52.scaleY = var5911;
        var flow104: h2d.Flow = new h2d.Flow(flow103);
        var var250: Int = Std.int(this.get_pixelScale() * 3.0);
        var250 = -var250;
        flow104.set_paddingTop(var250);
        flow104.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow104.set_isVertical(true);
        var250 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap52.tile.width * bitmap52.scaleX - flow103.horizontalSpacing);
        if (!hasAchievement53 && false) {
            var5942 = Lang.t.get("???", null);
        } else {
            var5942 = Lang.getAchievementName(var5859);
        }
        var makeText104: Text = Assets.makeText(var5942, null, true, flow104);
        makeText104.maxWidthWanted = var250;
        makeText104.onResize();
        if (!hasAchievement53 && false) {
            var5953 = Lang.t.get("???", null);
        } else {
            var5953 = Lang.getAchievementDesc(var5859);
        }
        var makeText105: Text = Assets.makeText(var5953, Text.COLORS.get("ST"), false, flow104);
        makeText105.maxWidthWanted = var250;
        makeText105.onResize();
        if (!hasAchievement53) {
            flow104.alpha = 0.5;
        }
        var fContent3: h2d.Flow = this.fContent;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent3 != null) {
            fContent3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth21: Null<Bool> = null;
        if (zzSmooth21 != null) {
            hSprite2.smooth = zzSmooth21;
        }
        hSprite2.posChanged = true;
        hSprite2.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale2: Float = this.get_pixelScale();
        hSprite2.posChanged = true;
        hSprite2.scaleY = pixelScale2;
        var v03: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite2.alpha = cast(v03, Float);
        var var5995: EAchievement = EAchievement.FIGHT_BEAT_BEHEMOTH;
        var hasAchievement54: Bool = Achievements.hasAchievement(var5995);
        var flow105: h2d.Flow = new h2d.Flow(this.fContent);
        flow105.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow105.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var5995) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6014 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement54 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6014 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement54 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6014 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement54 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6014 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement54 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6014 = Assets.achievements.getTile(Std.string(var5995) + (hasAchievement54 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap53: h2d.Bitmap = new h2d.Bitmap(var6014, flow105);
        var var6047: Float = this.get_pixelScale() * 0.5;
        bitmap53.posChanged = true;
        bitmap53.scaleX = var6047;
        bitmap53.posChanged = true;
        bitmap53.scaleY = var6047;
        var flow106: h2d.Flow = new h2d.Flow(flow105);
        var var255: Int = Std.int(this.get_pixelScale() * 3.0);
        var255 = -var255;
        flow106.set_paddingTop(var255);
        flow106.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow106.set_isVertical(true);
        var255 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap53.tile.width * bitmap53.scaleX - flow105.horizontalSpacing);
        if (!hasAchievement54 && false) {
            var6078 = Lang.t.get("???", null);
        } else {
            var6078 = Lang.getAchievementName(var5995);
        }
        var makeText106: Text = Assets.makeText(var6078, null, true, flow106);
        makeText106.maxWidthWanted = var255;
        makeText106.onResize();
        if (!hasAchievement54 && false) {
            var6089 = Lang.t.get("???", null);
        } else {
            var6089 = Lang.getAchievementDesc(var5995);
        }
        var makeText107: Text = Assets.makeText(var6089, Text.COLORS.get("ST"), false, flow106);
        makeText107.maxWidthWanted = var255;
        makeText107.onResize();
        if (!hasAchievement54) {
            flow106.alpha = 0.5;
        }
        var var6100: EAchievement = EAchievement.FIGHT_BEAT_BEHEMOTH_NODAMAGE;
        var hasAchievement55: Bool = Achievements.hasAchievement(var6100);
        var flow107: h2d.Flow = new h2d.Flow(this.fContent);
        flow107.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow107.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6100) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6119 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement55 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6119 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement55 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6119 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement55 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6119 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement55 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6119 = Assets.achievements.getTile(Std.string(var6100) + (hasAchievement55 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap54: h2d.Bitmap = new h2d.Bitmap(var6119, flow107);
        var var6152: Float = this.get_pixelScale() * 0.5;
        bitmap54.posChanged = true;
        bitmap54.scaleX = var6152;
        bitmap54.posChanged = true;
        bitmap54.scaleY = var6152;
        var flow108: h2d.Flow = new h2d.Flow(flow107);
        var var259: Int = Std.int(this.get_pixelScale() * 3.0);
        var259 = -var259;
        flow108.set_paddingTop(var259);
        flow108.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow108.set_isVertical(true);
        var259 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap54.tile.width * bitmap54.scaleX - flow107.horizontalSpacing);
        if (!hasAchievement55) {
            var6182 = Lang.t.get("???", null);
        } else {
            var6182 = Lang.getAchievementName(var6100);
        }
        var makeText108: Text = Assets.makeText(var6182, null, true, flow108);
        makeText108.maxWidthWanted = var259;
        makeText108.onResize();
        if (!hasAchievement55) {
            var6192 = Lang.t.get("???", null);
        } else {
            var6192 = Lang.getAchievementDesc(var6100);
        }
        var makeText109: Text = Assets.makeText(var6192, Text.COLORS.get("ST"), false, flow108);
        makeText109.maxWidthWanted = var259;
        makeText109.onResize();
        if (!hasAchievement55) {
            flow108.alpha = 0.5;
        }
        var var6203: EAchievement = EAchievement.FIGHT_BEAT_MAMATICK;
        var hasAchievement56: Bool = Achievements.hasAchievement(var6203);
        var flow109: h2d.Flow = new h2d.Flow(this.fContent);
        flow109.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow109.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6203) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6222 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement56 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6222 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement56 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6222 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement56 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6222 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement56 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6222 = Assets.achievements.getTile(Std.string(var6203) + (hasAchievement56 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap55: h2d.Bitmap = new h2d.Bitmap(var6222, flow109);
        var var6255: Float = this.get_pixelScale() * 0.5;
        bitmap55.posChanged = true;
        bitmap55.scaleX = var6255;
        bitmap55.posChanged = true;
        bitmap55.scaleY = var6255;
        var flow110: h2d.Flow = new h2d.Flow(flow109);
        var var263: Int = Std.int(this.get_pixelScale() * 3.0);
        var263 = -var263;
        flow110.set_paddingTop(var263);
        flow110.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow110.set_isVertical(true);
        var263 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap55.tile.width * bitmap55.scaleX - flow109.horizontalSpacing);
        if (!hasAchievement56) {
            var6285 = Lang.t.get("???", null);
        } else {
            var6285 = Lang.getAchievementName(var6203);
        }
        var makeText110: Text = Assets.makeText(var6285, null, true, flow110);
        makeText110.maxWidthWanted = var263;
        makeText110.onResize();
        if (!hasAchievement56) {
            var6295 = Lang.t.get("???", null);
        } else {
            var6295 = Lang.getAchievementDesc(var6203);
        }
        var makeText111: Text = Assets.makeText(var6295, Text.COLORS.get("ST"), false, flow110);
        makeText111.maxWidthWanted = var263;
        makeText111.onResize();
        if (!hasAchievement56) {
            flow110.alpha = 0.5;
        }
        var var6306: EAchievement = EAchievement.FIGHT_BEAT_MAMATICK_NODAMAGE;
        var hasAchievement57: Bool = Achievements.hasAchievement(var6306);
        var flow111: h2d.Flow = new h2d.Flow(this.fContent);
        flow111.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow111.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6306) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6325 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement57 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6325 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement57 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6325 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement57 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6325 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement57 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6325 = Assets.achievements.getTile(Std.string(var6306) + (hasAchievement57 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap56: h2d.Bitmap = new h2d.Bitmap(var6325, flow111);
        var var6358: Float = this.get_pixelScale() * 0.5;
        bitmap56.posChanged = true;
        bitmap56.scaleX = var6358;
        bitmap56.posChanged = true;
        bitmap56.scaleY = var6358;
        var flow112: h2d.Flow = new h2d.Flow(flow111);
        var var267: Int = Std.int(this.get_pixelScale() * 3.0);
        var267 = -var267;
        flow112.set_paddingTop(var267);
        flow112.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow112.set_isVertical(true);
        var267 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap56.tile.width * bitmap56.scaleX - flow111.horizontalSpacing);
        if (!hasAchievement57) {
            var6388 = Lang.t.get("???", null);
        } else {
            var6388 = Lang.getAchievementName(var6306);
        }
        var makeText112: Text = Assets.makeText(var6388, null, true, flow112);
        makeText112.maxWidthWanted = var267;
        makeText112.onResize();
        if (!hasAchievement57) {
            var6398 = Lang.t.get("???", null);
        } else {
            var6398 = Lang.getAchievementDesc(var6306);
        }
        var makeText113: Text = Assets.makeText(var6398, Text.COLORS.get("ST"), false, flow112);
        makeText113.maxWidthWanted = var267;
        makeText113.onResize();
        if (!hasAchievement57) {
            flow112.alpha = 0.5;
        }
        var var6409: EAchievement = EAchievement.FIGHT_BEAT_GARDENER;
        var hasAchievement58: Bool = Achievements.hasAchievement(var6409);
        var flow113: h2d.Flow = new h2d.Flow(this.fContent);
        flow113.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow113.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6409) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6428 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement58 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6428 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement58 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6428 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement58 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6428 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement58 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6428 = Assets.achievements.getTile(Std.string(var6409) + (hasAchievement58 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap57: h2d.Bitmap = new h2d.Bitmap(var6428, flow113);
        var var6461: Float = this.get_pixelScale() * 0.5;
        bitmap57.posChanged = true;
        bitmap57.scaleX = var6461;
        bitmap57.posChanged = true;
        bitmap57.scaleY = var6461;
        var flow114: h2d.Flow = new h2d.Flow(flow113);
        var var271: Int = Std.int(this.get_pixelScale() * 3.0);
        var271 = -var271;
        flow114.set_paddingTop(var271);
        flow114.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow114.set_isVertical(true);
        var271 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap57.tile.width * bitmap57.scaleX - flow113.horizontalSpacing);
        if (!hasAchievement58 && false) {
            var6492 = Lang.t.get("???", null);
        } else {
            var6492 = Lang.getAchievementName(var6409);
        }
        var makeText114: Text = Assets.makeText(var6492, null, true, flow114);
        makeText114.maxWidthWanted = var271;
        makeText114.onResize();
        if (!hasAchievement58 && false) {
            var6503 = Lang.t.get("???", null);
        } else {
            var6503 = Lang.getAchievementDesc(var6409);
        }
        var makeText115: Text = Assets.makeText(var6503, Text.COLORS.get("ST"), false, flow114);
        makeText115.maxWidthWanted = var271;
        makeText115.onResize();
        if (!hasAchievement58) {
            flow114.alpha = 0.5;
        }
        var var6514: EAchievement = EAchievement.FIGHT_BEAT_GARDENER_NODAMAGE;
        var hasAchievement59: Bool = Achievements.hasAchievement(var6514);
        var flow115: h2d.Flow = new h2d.Flow(this.fContent);
        flow115.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow115.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6514) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6533 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement59 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6533 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement59 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6533 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement59 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6533 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement59 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6533 = Assets.achievements.getTile(Std.string(var6514) + (hasAchievement59 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap58: h2d.Bitmap = new h2d.Bitmap(var6533, flow115);
        var var6566: Float = this.get_pixelScale() * 0.5;
        bitmap58.posChanged = true;
        bitmap58.scaleX = var6566;
        bitmap58.posChanged = true;
        bitmap58.scaleY = var6566;
        var flow116: h2d.Flow = new h2d.Flow(flow115);
        var var275: Int = Std.int(this.get_pixelScale() * 3.0);
        var275 = -var275;
        flow116.set_paddingTop(var275);
        flow116.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow116.set_isVertical(true);
        var275 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap58.tile.width * bitmap58.scaleX - flow115.horizontalSpacing);
        if (!hasAchievement59 && false) {
            var6597 = Lang.t.get("???", null);
        } else {
            var6597 = Lang.getAchievementName(var6514);
        }
        var makeText116: Text = Assets.makeText(var6597, null, true, flow116);
        makeText116.maxWidthWanted = var275;
        makeText116.onResize();
        if (!hasAchievement59 && false) {
            var6608 = Lang.t.get("???", null);
        } else {
            var6608 = Lang.getAchievementDesc(var6514);
        }
        var makeText117: Text = Assets.makeText(var6608, Text.COLORS.get("ST"), false, flow116);
        makeText117.maxWidthWanted = var275;
        makeText117.onResize();
        if (!hasAchievement59) {
            flow116.alpha = 0.5;
        }
        var var6619: EAchievement = EAchievement.FIGHT_BEAT_GARDENER_NOBOUNCE;
        var hasAchievement60: Bool = Achievements.hasAchievement(var6619);
        var flow117: h2d.Flow = new h2d.Flow(this.fContent);
        flow117.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow117.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6619) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6638 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement60 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6638 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement60 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6638 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement60 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6638 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement60 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6638 = Assets.achievements.getTile(Std.string(var6619) + (hasAchievement60 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap59: h2d.Bitmap = new h2d.Bitmap(var6638, flow117);
        var var6671: Float = this.get_pixelScale() * 0.5;
        bitmap59.posChanged = true;
        bitmap59.scaleX = var6671;
        bitmap59.posChanged = true;
        bitmap59.scaleY = var6671;
        var flow118: h2d.Flow = new h2d.Flow(flow117);
        var var279: Int = Std.int(this.get_pixelScale() * 3.0);
        var279 = -var279;
        flow118.set_paddingTop(var279);
        flow118.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow118.set_isVertical(true);
        var279 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap59.tile.width * bitmap59.scaleX - flow117.horizontalSpacing);
        if (!hasAchievement60) {
            var6701 = Lang.t.get("???", null);
        } else {
            var6701 = Lang.getAchievementName(var6619);
        }
        var makeText118: Text = Assets.makeText(var6701, null, true, flow118);
        makeText118.maxWidthWanted = var279;
        makeText118.onResize();
        if (!hasAchievement60) {
            var6711 = Lang.t.get("???", null);
        } else {
            var6711 = Lang.getAchievementDesc(var6619);
        }
        var makeText119: Text = Assets.makeText(var6711, Text.COLORS.get("ST"), false, flow118);
        makeText119.maxWidthWanted = var279;
        makeText119.onResize();
        if (!hasAchievement60) {
            flow118.alpha = 0.5;
        }
        var var6722: EAchievement = EAchievement.FIGHT_BEAT_BEHOLDER;
        var hasAchievement61: Bool = Achievements.hasAchievement(var6722);
        var flow119: h2d.Flow = new h2d.Flow(this.fContent);
        flow119.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow119.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6722) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6741 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement61 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6741 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement61 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6741 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement61 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6741 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement61 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6741 = Assets.achievements.getTile(Std.string(var6722) + (hasAchievement61 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap60: h2d.Bitmap = new h2d.Bitmap(var6741, flow119);
        var var6774: Float = this.get_pixelScale() * 0.5;
        bitmap60.posChanged = true;
        bitmap60.scaleX = var6774;
        bitmap60.posChanged = true;
        bitmap60.scaleY = var6774;
        var flow120: h2d.Flow = new h2d.Flow(flow119);
        var var283: Int = Std.int(this.get_pixelScale() * 3.0);
        var283 = -var283;
        flow120.set_paddingTop(var283);
        flow120.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow120.set_isVertical(true);
        var283 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap60.tile.width * bitmap60.scaleX - flow119.horizontalSpacing);
        if (!hasAchievement61 && false) {
            var6805 = Lang.t.get("???", null);
        } else {
            var6805 = Lang.getAchievementName(var6722);
        }
        var makeText120: Text = Assets.makeText(var6805, null, true, flow120);
        makeText120.maxWidthWanted = var283;
        makeText120.onResize();
        if (!hasAchievement61 && false) {
            var6816 = Lang.t.get("???", null);
        } else {
            var6816 = Lang.getAchievementDesc(var6722);
        }
        var makeText121: Text = Assets.makeText(var6816, Text.COLORS.get("ST"), false, flow120);
        makeText121.maxWidthWanted = var283;
        makeText121.onResize();
        if (!hasAchievement61) {
            flow120.alpha = 0.5;
        }
        var var6827: EAchievement = EAchievement.FIGHT_BEAT_BEHOLDER_NODAMAGE;
        var hasAchievement62: Bool = Achievements.hasAchievement(var6827);
        var flow121: h2d.Flow = new h2d.Flow(this.fContent);
        flow121.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow121.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6827) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6846 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement62 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6846 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement62 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6846 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement62 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6846 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement62 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6846 = Assets.achievements.getTile(Std.string(var6827) + (hasAchievement62 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap61: h2d.Bitmap = new h2d.Bitmap(var6846, flow121);
        var var6879: Float = this.get_pixelScale() * 0.5;
        bitmap61.posChanged = true;
        bitmap61.scaleX = var6879;
        bitmap61.posChanged = true;
        bitmap61.scaleY = var6879;
        var flow122: h2d.Flow = new h2d.Flow(flow121);
        var var287: Int = Std.int(this.get_pixelScale() * 3.0);
        var287 = -var287;
        flow122.set_paddingTop(var287);
        flow122.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow122.set_isVertical(true);
        var287 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap61.tile.width * bitmap61.scaleX - flow121.horizontalSpacing);
        if (!hasAchievement62) {
            var6909 = Lang.t.get("???", null);
        } else {
            var6909 = Lang.getAchievementName(var6827);
        }
        var makeText122: Text = Assets.makeText(var6909, null, true, flow122);
        makeText122.maxWidthWanted = var287;
        makeText122.onResize();
        if (!hasAchievement62) {
            var6919 = Lang.t.get("???", null);
        } else {
            var6919 = Lang.getAchievementDesc(var6827);
        }
        var makeText123: Text = Assets.makeText(var6919, Text.COLORS.get("ST"), false, flow122);
        makeText123.maxWidthWanted = var287;
        makeText123.onResize();
        if (!hasAchievement62) {
            flow122.alpha = 0.5;
        }
        var var6930: EAchievement = EAchievement.FIGHT_BEAT_BERSERK;
        var hasAchievement63: Bool = Achievements.hasAchievement(var6930);
        var flow123: h2d.Flow = new h2d.Flow(this.fContent);
        flow123.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow123.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var6930) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var6949 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement63 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var6949 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement63 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var6949 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement63 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var6949 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement63 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var6949 = Assets.achievements.getTile(Std.string(var6930) + (hasAchievement63 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap62: h2d.Bitmap = new h2d.Bitmap(var6949, flow123);
        var var6982: Float = this.get_pixelScale() * 0.5;
        bitmap62.posChanged = true;
        bitmap62.scaleX = var6982;
        bitmap62.posChanged = true;
        bitmap62.scaleY = var6982;
        var flow124: h2d.Flow = new h2d.Flow(flow123);
        var var291: Int = Std.int(this.get_pixelScale() * 3.0);
        var291 = -var291;
        flow124.set_paddingTop(var291);
        flow124.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow124.set_isVertical(true);
        var291 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap62.tile.width * bitmap62.scaleX - flow123.horizontalSpacing);
        if (!hasAchievement63 && false) {
            var7013 = Lang.t.get("???", null);
        } else {
            var7013 = Lang.getAchievementName(var6930);
        }
        var makeText124: Text = Assets.makeText(var7013, null, true, flow124);
        makeText124.maxWidthWanted = var291;
        makeText124.onResize();
        if (!hasAchievement63 && false) {
            var7024 = Lang.t.get("???", null);
        } else {
            var7024 = Lang.getAchievementDesc(var6930);
        }
        var makeText125: Text = Assets.makeText(var7024, Text.COLORS.get("ST"), false, flow124);
        makeText125.maxWidthWanted = var291;
        makeText125.onResize();
        if (!hasAchievement63) {
            flow124.alpha = 0.5;
        }
        var var7035: EAchievement = EAchievement.FIGHT_BEAT_BERSERK_NODAMAGE;
        var hasAchievement64: Bool = Achievements.hasAchievement(var7035);
        var flow125: h2d.Flow = new h2d.Flow(this.fContent);
        flow125.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow125.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7035) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7054 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement64 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7054 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement64 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7054 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement64 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7054 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement64 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7054 = Assets.achievements.getTile(Std.string(var7035) + (hasAchievement64 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap63: h2d.Bitmap = new h2d.Bitmap(var7054, flow125);
        var var7087: Float = this.get_pixelScale() * 0.5;
        bitmap63.posChanged = true;
        bitmap63.scaleX = var7087;
        bitmap63.posChanged = true;
        bitmap63.scaleY = var7087;
        var flow126: h2d.Flow = new h2d.Flow(flow125);
        var var295: Int = Std.int(this.get_pixelScale() * 3.0);
        var295 = -var295;
        flow126.set_paddingTop(var295);
        flow126.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow126.set_isVertical(true);
        var295 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap63.tile.width * bitmap63.scaleX - flow125.horizontalSpacing);
        if (!hasAchievement64) {
            var7117 = Lang.t.get("???", null);
        } else {
            var7117 = Lang.getAchievementName(var7035);
        }
        var makeText126: Text = Assets.makeText(var7117, null, true, flow126);
        makeText126.maxWidthWanted = var295;
        makeText126.onResize();
        if (!hasAchievement64) {
            var7127 = Lang.t.get("???", null);
        } else {
            var7127 = Lang.getAchievementDesc(var7035);
        }
        var makeText127: Text = Assets.makeText(var7127, Text.COLORS.get("ST"), false, flow126);
        makeText127.maxWidthWanted = var295;
        makeText127.onResize();
        if (!hasAchievement64) {
            flow126.alpha = 0.5;
        }
        var var7138: EAchievement = EAchievement.FIGHT_BEAT_GIANT;
        var hasAchievement65: Bool = Achievements.hasAchievement(var7138);
        var flow127: h2d.Flow = new h2d.Flow(this.fContent);
        flow127.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow127.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7138) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7157 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement65 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7157 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement65 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7157 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement65 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7157 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement65 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7157 = Assets.achievements.getTile(Std.string(var7138) + (hasAchievement65 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap64: h2d.Bitmap = new h2d.Bitmap(var7157, flow127);
        var var7190: Float = this.get_pixelScale() * 0.5;
        bitmap64.posChanged = true;
        bitmap64.scaleX = var7190;
        bitmap64.posChanged = true;
        bitmap64.scaleY = var7190;
        var flow128: h2d.Flow = new h2d.Flow(flow127);
        var var299: Int = Std.int(this.get_pixelScale() * 3.0);
        var299 = -var299;
        flow128.set_paddingTop(var299);
        flow128.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow128.set_isVertical(true);
        var299 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap64.tile.width * bitmap64.scaleX - flow127.horizontalSpacing);
        if (!hasAchievement65 && false) {
            var7221 = Lang.t.get("???", null);
        } else {
            var7221 = Lang.getAchievementName(var7138);
        }
        var makeText128: Text = Assets.makeText(var7221, null, true, flow128);
        makeText128.maxWidthWanted = var299;
        makeText128.onResize();
        if (!hasAchievement65 && false) {
            var7232 = Lang.t.get("???", null);
        } else {
            var7232 = Lang.getAchievementDesc(var7138);
        }
        var makeText129: Text = Assets.makeText(var7232, Text.COLORS.get("ST"), false, flow128);
        makeText129.maxWidthWanted = var299;
        makeText129.onResize();
        if (!hasAchievement65) {
            flow128.alpha = 0.5;
        }
        var var7243: EAchievement = EAchievement.FIGHT_BEAT_GIANT_NODAMAGE;
        var hasAchievement66: Bool = Achievements.hasAchievement(var7243);
        var flow129: h2d.Flow = new h2d.Flow(this.fContent);
        flow129.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow129.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7243) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7262 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement66 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7262 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement66 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7262 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement66 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7262 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement66 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7262 = Assets.achievements.getTile(Std.string(var7243) + (hasAchievement66 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap65: h2d.Bitmap = new h2d.Bitmap(var7262, flow129);
        var var7295: Float = this.get_pixelScale() * 0.5;
        bitmap65.posChanged = true;
        bitmap65.scaleX = var7295;
        bitmap65.posChanged = true;
        bitmap65.scaleY = var7295;
        var flow130: h2d.Flow = new h2d.Flow(flow129);
        var var303: Int = Std.int(this.get_pixelScale() * 3.0);
        var303 = -var303;
        flow130.set_paddingTop(var303);
        flow130.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow130.set_isVertical(true);
        var303 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap65.tile.width * bitmap65.scaleX - flow129.horizontalSpacing);
        if (!hasAchievement66) {
            var7325 = Lang.t.get("???", null);
        } else {
            var7325 = Lang.getAchievementName(var7243);
        }
        var makeText130: Text = Assets.makeText(var7325, null, true, flow130);
        makeText130.maxWidthWanted = var303;
        makeText130.onResize();
        if (!hasAchievement66) {
            var7335 = Lang.t.get("???", null);
        } else {
            var7335 = Lang.getAchievementDesc(var7243);
        }
        var makeText131: Text = Assets.makeText(var7335, Text.COLORS.get("ST"), false, flow130);
        makeText131.maxWidthWanted = var303;
        makeText131.onResize();
        if (!hasAchievement66) {
            flow130.alpha = 0.5;
        }
        var var7346: EAchievement = EAchievement.FIGHT_BEAT_KINGSHAND;
        var hasAchievement67: Bool = Achievements.hasAchievement(var7346);
        var flow131: h2d.Flow = new h2d.Flow(this.fContent);
        flow131.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow131.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7346) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7365 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement67 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7365 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement67 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7365 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement67 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7365 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement67 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7365 = Assets.achievements.getTile(Std.string(var7346) + (hasAchievement67 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap66: h2d.Bitmap = new h2d.Bitmap(var7365, flow131);
        var var7398: Float = this.get_pixelScale() * 0.5;
        bitmap66.posChanged = true;
        bitmap66.scaleX = var7398;
        bitmap66.posChanged = true;
        bitmap66.scaleY = var7398;
        var flow132: h2d.Flow = new h2d.Flow(flow131);
        var var307: Int = Std.int(this.get_pixelScale() * 3.0);
        var307 = -var307;
        flow132.set_paddingTop(var307);
        flow132.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow132.set_isVertical(true);
        var307 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap66.tile.width * bitmap66.scaleX - flow131.horizontalSpacing);
        if (!hasAchievement67 && false) {
            var7429 = Lang.t.get("???", null);
        } else {
            var7429 = Lang.getAchievementName(var7346);
        }
        var makeText132: Text = Assets.makeText(var7429, null, true, flow132);
        makeText132.maxWidthWanted = var307;
        makeText132.onResize();
        if (!hasAchievement67 && false) {
            var7440 = Lang.t.get("???", null);
        } else {
            var7440 = Lang.getAchievementDesc(var7346);
        }
        var makeText133: Text = Assets.makeText(var7440, Text.COLORS.get("ST"), false, flow132);
        makeText133.maxWidthWanted = var307;
        makeText133.onResize();
        if (!hasAchievement67) {
            flow132.alpha = 0.5;
        }
        var var7451: EAchievement = EAchievement.FIGHT_BEAT_KINGSHAND_NODAMAGE;
        var hasAchievement68: Bool = Achievements.hasAchievement(var7451);
        var flow133: h2d.Flow = new h2d.Flow(this.fContent);
        flow133.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow133.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7451) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7470 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement68 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7470 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement68 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7470 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement68 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7470 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement68 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7470 = Assets.achievements.getTile(Std.string(var7451) + (hasAchievement68 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap67: h2d.Bitmap = new h2d.Bitmap(var7470, flow133);
        var var7503: Float = this.get_pixelScale() * 0.5;
        bitmap67.posChanged = true;
        bitmap67.scaleX = var7503;
        bitmap67.posChanged = true;
        bitmap67.scaleY = var7503;
        var flow134: h2d.Flow = new h2d.Flow(flow133);
        var var311: Int = Std.int(this.get_pixelScale() * 3.0);
        var311 = -var311;
        flow134.set_paddingTop(var311);
        flow134.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow134.set_isVertical(true);
        var311 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap67.tile.width * bitmap67.scaleX - flow133.horizontalSpacing);
        if (!hasAchievement68) {
            var7533 = Lang.t.get("???", null);
        } else {
            var7533 = Lang.getAchievementName(var7451);
        }
        var makeText134: Text = Assets.makeText(var7533, null, true, flow134);
        makeText134.maxWidthWanted = var311;
        makeText134.onResize();
        if (!hasAchievement68) {
            var7543 = Lang.t.get("???", null);
        } else {
            var7543 = Lang.getAchievementDesc(var7451);
        }
        var makeText135: Text = Assets.makeText(var7543, Text.COLORS.get("ST"), false, flow134);
        makeText135.maxWidthWanted = var311;
        makeText135.onResize();
        if (!hasAchievement68) {
            flow134.alpha = 0.5;
        }
        var var7554: EAchievement = EAchievement.FIGHT_BEAT_COLLECTOR;
        var hasAchievement69: Bool = Achievements.hasAchievement(var7554);
        var flow135: h2d.Flow = new h2d.Flow(this.fContent);
        flow135.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow135.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7554) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7573 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement69 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7573 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement69 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7573 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement69 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7573 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement69 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7573 = Assets.achievements.getTile(Std.string(var7554) + (hasAchievement69 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap68: h2d.Bitmap = new h2d.Bitmap(var7573, flow135);
        var var7606: Float = this.get_pixelScale() * 0.5;
        bitmap68.posChanged = true;
        bitmap68.scaleX = var7606;
        bitmap68.posChanged = true;
        bitmap68.scaleY = var7606;
        var flow136: h2d.Flow = new h2d.Flow(flow135);
        var var315: Int = Std.int(this.get_pixelScale() * 3.0);
        var315 = -var315;
        flow136.set_paddingTop(var315);
        flow136.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow136.set_isVertical(true);
        var315 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap68.tile.width * bitmap68.scaleX - flow135.horizontalSpacing);
        if (!hasAchievement69) {
            var7636 = Lang.t.get("???", null);
        } else {
            var7636 = Lang.getAchievementName(var7554);
        }
        var makeText136: Text = Assets.makeText(var7636, null, true, flow136);
        makeText136.maxWidthWanted = var315;
        makeText136.onResize();
        if (!hasAchievement69) {
            var7646 = Lang.t.get("???", null);
        } else {
            var7646 = Lang.getAchievementDesc(var7554);
        }
        var makeText137: Text = Assets.makeText(var7646, Text.COLORS.get("ST"), false, flow136);
        makeText137.maxWidthWanted = var315;
        makeText137.onResize();
        if (!hasAchievement69) {
            flow136.alpha = 0.5;
        }
        var var7657: EAchievement = EAchievement.FIGHT_BEAT_COLLECTOR_NODAMAGE;
        var hasAchievement70: Bool = Achievements.hasAchievement(var7657);
        var flow137: h2d.Flow = new h2d.Flow(this.fContent);
        flow137.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow137.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7657) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7676 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement70 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7676 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement70 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7676 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement70 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7676 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement70 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7676 = Assets.achievements.getTile(Std.string(var7657) + (hasAchievement70 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap69: h2d.Bitmap = new h2d.Bitmap(var7676, flow137);
        var var7709: Float = this.get_pixelScale() * 0.5;
        bitmap69.posChanged = true;
        bitmap69.scaleX = var7709;
        bitmap69.posChanged = true;
        bitmap69.scaleY = var7709;
        var flow138: h2d.Flow = new h2d.Flow(flow137);
        var var319: Int = Std.int(this.get_pixelScale() * 3.0);
        var319 = -var319;
        flow138.set_paddingTop(var319);
        flow138.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow138.set_isVertical(true);
        var319 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap69.tile.width * bitmap69.scaleX - flow137.horizontalSpacing);
        if (!hasAchievement70) {
            var7739 = Lang.t.get("???", null);
        } else {
            var7739 = Lang.getAchievementName(var7657);
        }
        var makeText138: Text = Assets.makeText(var7739, null, true, flow138);
        makeText138.maxWidthWanted = var319;
        makeText138.onResize();
        if (!hasAchievement70) {
            var7749 = Lang.t.get("???", null);
        } else {
            var7749 = Lang.getAchievementDesc(var7657);
        }
        var makeText139: Text = Assets.makeText(var7749, Text.COLORS.get("ST"), false, flow138);
        makeText139.maxWidthWanted = var319;
        makeText139.onResize();
        if (!hasAchievement70) {
            flow138.alpha = 0.5;
        }
        var var7760: EAchievement = EAchievement.FIGHT_BEAT_QUEEN;
        var hasAchievement71: Bool = Achievements.hasAchievement(var7760);
        var flow139: h2d.Flow = new h2d.Flow(this.fContent);
        flow139.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow139.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7760) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7779 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement71 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7779 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement71 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7779 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement71 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7779 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement71 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7779 = Assets.achievements.getTile(Std.string(var7760) + (hasAchievement71 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap70: h2d.Bitmap = new h2d.Bitmap(var7779, flow139);
        var var7812: Float = this.get_pixelScale() * 0.5;
        bitmap70.posChanged = true;
        bitmap70.scaleX = var7812;
        bitmap70.posChanged = true;
        bitmap70.scaleY = var7812;
        var flow140: h2d.Flow = new h2d.Flow(flow139);
        var var323: Int = Std.int(this.get_pixelScale() * 3.0);
        var323 = -var323;
        flow140.set_paddingTop(var323);
        flow140.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow140.set_isVertical(true);
        var323 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap70.tile.width * bitmap70.scaleX - flow139.horizontalSpacing);
        if (!hasAchievement71 && false) {
            var7843 = Lang.t.get("???", null);
        } else {
            var7843 = Lang.getAchievementName(var7760);
        }
        var makeText140: Text = Assets.makeText(var7843, null, true, flow140);
        makeText140.maxWidthWanted = var323;
        makeText140.onResize();
        if (!hasAchievement71 && false) {
            var7854 = Lang.t.get("???", null);
        } else {
            var7854 = Lang.getAchievementDesc(var7760);
        }
        var makeText141: Text = Assets.makeText(var7854, Text.COLORS.get("ST"), false, flow140);
        makeText141.maxWidthWanted = var323;
        makeText141.onResize();
        if (!hasAchievement71) {
            flow140.alpha = 0.5;
        }
        var var7865: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_NODAMAGE;
        var hasAchievement72: Bool = Achievements.hasAchievement(var7865);
        var flow141: h2d.Flow = new h2d.Flow(this.fContent);
        flow141.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow141.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7865) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7884 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement72 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7884 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement72 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7884 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement72 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7884 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement72 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7884 = Assets.achievements.getTile(Std.string(var7865) + (hasAchievement72 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap71: h2d.Bitmap = new h2d.Bitmap(var7884, flow141);
        var var7917: Float = this.get_pixelScale() * 0.5;
        bitmap71.posChanged = true;
        bitmap71.scaleX = var7917;
        bitmap71.posChanged = true;
        bitmap71.scaleY = var7917;
        var flow142: h2d.Flow = new h2d.Flow(flow141);
        var var327: Int = Std.int(this.get_pixelScale() * 3.0);
        var327 = -var327;
        flow142.set_paddingTop(var327);
        flow142.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow142.set_isVertical(true);
        var327 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap71.tile.width * bitmap71.scaleX - flow141.horizontalSpacing);
        if (!hasAchievement72) {
            var7947 = Lang.t.get("???", null);
        } else {
            var7947 = Lang.getAchievementName(var7865);
        }
        var makeText142: Text = Assets.makeText(var7947, null, true, flow142);
        makeText142.maxWidthWanted = var327;
        makeText142.onResize();
        if (!hasAchievement72) {
            var7957 = Lang.t.get("???", null);
        } else {
            var7957 = Lang.getAchievementDesc(var7865);
        }
        var makeText143: Text = Assets.makeText(var7957, Text.COLORS.get("ST"), false, flow142);
        makeText143.maxWidthWanted = var327;
        makeText143.onResize();
        if (!hasAchievement72) {
            flow142.alpha = 0.5;
        }
        var var7968: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_FALL;
        var hasAchievement73: Bool = Achievements.hasAchievement(var7968);
        var flow143: h2d.Flow = new h2d.Flow(this.fContent);
        flow143.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow143.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var7968) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var7987 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement73 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var7987 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement73 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var7987 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement73 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var7987 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement73 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var7987 = Assets.achievements.getTile(Std.string(var7968) + (hasAchievement73 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap72: h2d.Bitmap = new h2d.Bitmap(var7987, flow143);
        var var8020: Float = this.get_pixelScale() * 0.5;
        bitmap72.posChanged = true;
        bitmap72.scaleX = var8020;
        bitmap72.posChanged = true;
        bitmap72.scaleY = var8020;
        var flow144: h2d.Flow = new h2d.Flow(flow143);
        var var331: Int = Std.int(this.get_pixelScale() * 3.0);
        var331 = -var331;
        flow144.set_paddingTop(var331);
        flow144.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow144.set_isVertical(true);
        var331 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap72.tile.width * bitmap72.scaleX - flow143.horizontalSpacing);
        if (!hasAchievement73) {
            var8050 = Lang.t.get("???", null);
        } else {
            var8050 = Lang.getAchievementName(var7968);
        }
        var makeText144: Text = Assets.makeText(var8050, null, true, flow144);
        makeText144.maxWidthWanted = var331;
        makeText144.onResize();
        if (!hasAchievement73) {
            var8060 = Lang.t.get("???", null);
        } else {
            var8060 = Lang.getAchievementDesc(var7968);
        }
        var makeText145: Text = Assets.makeText(var8060, Text.COLORS.get("ST"), false, flow144);
        makeText145.maxWidthWanted = var331;
        makeText145.onResize();
        if (!hasAchievement73) {
            flow144.alpha = 0.5;
        }
        var var8071: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_CARDS;
        var hasAchievement74: Bool = Achievements.hasAchievement(var8071);
        var flow145: h2d.Flow = new h2d.Flow(this.fContent);
        flow145.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow145.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8071) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8090 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement74 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8090 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement74 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8090 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement74 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8090 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement74 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8090 = Assets.achievements.getTile(Std.string(var8071) + (hasAchievement74 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap73: h2d.Bitmap = new h2d.Bitmap(var8090, flow145);
        var var8123: Float = this.get_pixelScale() * 0.5;
        bitmap73.posChanged = true;
        bitmap73.scaleX = var8123;
        bitmap73.posChanged = true;
        bitmap73.scaleY = var8123;
        var flow146: h2d.Flow = new h2d.Flow(flow145);
        var var335: Int = Std.int(this.get_pixelScale() * 3.0);
        var335 = -var335;
        flow146.set_paddingTop(var335);
        flow146.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow146.set_isVertical(true);
        var335 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap73.tile.width * bitmap73.scaleX - flow145.horizontalSpacing);
        if (!hasAchievement74) {
            var8153 = Lang.t.get("???", null);
        } else {
            var8153 = Lang.getAchievementName(var8071);
        }
        var makeText146: Text = Assets.makeText(var8153, null, true, flow146);
        makeText146.maxWidthWanted = var335;
        makeText146.onResize();
        if (!hasAchievement74) {
            var8163 = Lang.t.get("???", null);
        } else {
            var8163 = Lang.getAchievementDesc(var8071);
        }
        var makeText147: Text = Assets.makeText(var8163, Text.COLORS.get("ST"), false, flow146);
        makeText147.maxWidthWanted = var335;
        makeText147.onResize();
        if (!hasAchievement74) {
            flow146.alpha = 0.5;
        }
        var var8174: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_COSTUME;
        var hasAchievement75: Bool = Achievements.hasAchievement(var8174);
        var flow147: h2d.Flow = new h2d.Flow(this.fContent);
        flow147.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow147.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8174) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8193 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement75 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8193 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement75 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8193 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement75 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8193 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement75 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8193 = Assets.achievements.getTile(Std.string(var8174) + (hasAchievement75 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap74: h2d.Bitmap = new h2d.Bitmap(var8193, flow147);
        var var8226: Float = this.get_pixelScale() * 0.5;
        bitmap74.posChanged = true;
        bitmap74.scaleX = var8226;
        bitmap74.posChanged = true;
        bitmap74.scaleY = var8226;
        var flow148: h2d.Flow = new h2d.Flow(flow147);
        var var339: Int = Std.int(this.get_pixelScale() * 3.0);
        var339 = -var339;
        flow148.set_paddingTop(var339);
        flow148.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow148.set_isVertical(true);
        var339 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap74.tile.width * bitmap74.scaleX - flow147.horizontalSpacing);
        if (!hasAchievement75) {
            var8256 = Lang.t.get("???", null);
        } else {
            var8256 = Lang.getAchievementName(var8174);
        }
        var makeText148: Text = Assets.makeText(var8256, null, true, flow148);
        makeText148.maxWidthWanted = var339;
        makeText148.onResize();
        if (!hasAchievement75) {
            var8266 = Lang.t.get("???", null);
        } else {
            var8266 = Lang.getAchievementDesc(var8174);
        }
        var makeText149: Text = Assets.makeText(var8266, Text.COLORS.get("ST"), false, flow148);
        makeText149.maxWidthWanted = var339;
        makeText149.onResize();
        if (!hasAchievement75) {
            flow148.alpha = 0.5;
        }
        var var8277: EAchievement = EAchievement.FIGHT_BEAT_AMAZONS;
        var hasAchievement76: Bool = Achievements.hasAchievement(var8277);
        var flow149: h2d.Flow = new h2d.Flow(this.fContent);
        flow149.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow149.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8277) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8296 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement76 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8296 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement76 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8296 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement76 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8296 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement76 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8296 = Assets.achievements.getTile(Std.string(var8277) + (hasAchievement76 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap75: h2d.Bitmap = new h2d.Bitmap(var8296, flow149);
        var var8329: Float = this.get_pixelScale() * 0.5;
        bitmap75.posChanged = true;
        bitmap75.scaleX = var8329;
        bitmap75.posChanged = true;
        bitmap75.scaleY = var8329;
        var flow150: h2d.Flow = new h2d.Flow(flow149);
        var var343: Int = Std.int(this.get_pixelScale() * 3.0);
        var343 = -var343;
        flow150.set_paddingTop(var343);
        flow150.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow150.set_isVertical(true);
        var343 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap75.tile.width * bitmap75.scaleX - flow149.horizontalSpacing);
        if (!hasAchievement76 && false) {
            var8360 = Lang.t.get("???", null);
        } else {
            var8360 = Lang.getAchievementName(var8277);
        }
        var makeText150: Text = Assets.makeText(var8360, null, true, flow150);
        makeText150.maxWidthWanted = var343;
        makeText150.onResize();
        if (!hasAchievement76 && false) {
            var8371 = Lang.t.get("???", null);
        } else {
            var8371 = Lang.getAchievementDesc(var8277);
        }
        var makeText151: Text = Assets.makeText(var8371, Text.COLORS.get("ST"), false, flow150);
        makeText151.maxWidthWanted = var343;
        makeText151.onResize();
        if (!hasAchievement76) {
            flow150.alpha = 0.5;
        }
        var var8382: EAchievement = EAchievement.FIGHT_BEAT_AMAZONS_NODAMAGE;
        var hasAchievement77: Bool = Achievements.hasAchievement(var8382);
        var flow151: h2d.Flow = new h2d.Flow(this.fContent);
        flow151.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow151.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8382) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8401 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement77 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8401 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement77 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8401 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement77 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8401 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement77 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8401 = Assets.achievements.getTile(Std.string(var8382) + (hasAchievement77 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap76: h2d.Bitmap = new h2d.Bitmap(var8401, flow151);
        var var8434: Float = this.get_pixelScale() * 0.5;
        bitmap76.posChanged = true;
        bitmap76.scaleX = var8434;
        bitmap76.posChanged = true;
        bitmap76.scaleY = var8434;
        var flow152: h2d.Flow = new h2d.Flow(flow151);
        var var347: Int = Std.int(this.get_pixelScale() * 3.0);
        var347 = -var347;
        flow152.set_paddingTop(var347);
        flow152.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow152.set_isVertical(true);
        var347 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap76.tile.width * bitmap76.scaleX - flow151.horizontalSpacing);
        if (!hasAchievement77) {
            var8464 = Lang.t.get("???", null);
        } else {
            var8464 = Lang.getAchievementName(var8382);
        }
        var makeText152: Text = Assets.makeText(var8464, null, true, flow152);
        makeText152.maxWidthWanted = var347;
        makeText152.onResize();
        if (!hasAchievement77) {
            var8474 = Lang.t.get("???", null);
        } else {
            var8474 = Lang.getAchievementDesc(var8382);
        }
        var makeText153: Text = Assets.makeText(var8474, Text.COLORS.get("ST"), false, flow152);
        makeText153.maxWidthWanted = var347;
        makeText153.onResize();
        if (!hasAchievement77) {
            flow152.alpha = 0.5;
        }
        var var8485: EAchievement = EAchievement.FIGHT_BEAT_100_ELITES;
        var hasAchievement78: Bool = Achievements.hasAchievement(var8485);
        var flow153: h2d.Flow = new h2d.Flow(this.fContent);
        flow153.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow153.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8485) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8504 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement78 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8504 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement78 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8504 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement78 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8504 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement78 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8504 = Assets.achievements.getTile(Std.string(var8485) + (hasAchievement78 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap77: h2d.Bitmap = new h2d.Bitmap(var8504, flow153);
        var var8537: Float = this.get_pixelScale() * 0.5;
        bitmap77.posChanged = true;
        bitmap77.scaleX = var8537;
        bitmap77.posChanged = true;
        bitmap77.scaleY = var8537;
        var flow154: h2d.Flow = new h2d.Flow(flow153);
        var var351: Int = Std.int(this.get_pixelScale() * 3.0);
        var351 = -var351;
        flow154.set_paddingTop(var351);
        flow154.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow154.set_isVertical(true);
        var351 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap77.tile.width * bitmap77.scaleX - flow153.horizontalSpacing);
        if (!hasAchievement78 && false) {
            var8568 = Lang.t.get("???", null);
        } else {
            var8568 = Lang.getAchievementName(var8485);
        }
        var makeText154: Text = Assets.makeText(var8568, null, true, flow154);
        makeText154.maxWidthWanted = var351;
        makeText154.onResize();
        if (!hasAchievement78 && false) {
            var8579 = Lang.t.get("???", null);
        } else {
            var8579 = Lang.getAchievementDesc(var8485);
        }
        var makeText155: Text = Assets.makeText(var8579, Text.COLORS.get("ST"), false, flow154);
        makeText155.maxWidthWanted = var351;
        makeText155.onResize();
        if (!hasAchievement78) {
            flow154.alpha = 0.5;
        }
        var fContent4: h2d.Flow = this.fContent;
        var hSprite3: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent4 != null) {
            fContent4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth22: Null<Bool> = null;
        if (zzSmooth22 != null) {
            hSprite3.smooth = zzSmooth22;
        }
        hSprite3.posChanged = true;
        hSprite3.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale3: Float = this.get_pixelScale();
        hSprite3.posChanged = true;
        hSprite3.scaleY = pixelScale3;
        var v04: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite3.alpha = cast(v04, Float);
        var var8621: EAchievement = EAchievement.EQUIP_UNLOCK_10_WEAPONS;
        var hasAchievement79: Bool = Achievements.hasAchievement(var8621);
        var flow155: h2d.Flow = new h2d.Flow(this.fContent);
        flow155.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow155.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8621) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8640 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement79 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8640 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement79 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8640 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement79 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8640 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement79 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8640 = Assets.achievements.getTile(Std.string(var8621) + (hasAchievement79 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap78: h2d.Bitmap = new h2d.Bitmap(var8640, flow155);
        var var8673: Float = this.get_pixelScale() * 0.5;
        bitmap78.posChanged = true;
        bitmap78.scaleX = var8673;
        bitmap78.posChanged = true;
        bitmap78.scaleY = var8673;
        var flow156: h2d.Flow = new h2d.Flow(flow155);
        var var356: Int = Std.int(this.get_pixelScale() * 3.0);
        var356 = -var356;
        flow156.set_paddingTop(var356);
        flow156.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow156.set_isVertical(true);
        var356 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap78.tile.width * bitmap78.scaleX - flow155.horizontalSpacing);
        if (!hasAchievement79 && false) {
            var8704 = Lang.t.get("???", null);
        } else {
            var8704 = Lang.getAchievementName(var8621);
        }
        var makeText156: Text = Assets.makeText(var8704, null, true, flow156);
        makeText156.maxWidthWanted = var356;
        makeText156.onResize();
        if (!hasAchievement79 && false) {
            var8715 = Lang.t.get("???", null);
        } else {
            var8715 = Lang.getAchievementDesc(var8621);
        }
        var makeText157: Text = Assets.makeText(var8715, Text.COLORS.get("ST"), false, flow156);
        makeText157.maxWidthWanted = var356;
        makeText157.onResize();
        if (!hasAchievement79) {
            flow156.alpha = 0.5;
        }
        var var8726: EAchievement = EAchievement.EQUIP_UNLOCK_10_ACTIVES;
        var hasAchievement80: Bool = Achievements.hasAchievement(var8726);
        var flow157: h2d.Flow = new h2d.Flow(this.fContent);
        flow157.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow157.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8726) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8745 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement80 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8745 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement80 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8745 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement80 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8745 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement80 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8745 = Assets.achievements.getTile(Std.string(var8726) + (hasAchievement80 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap79: h2d.Bitmap = new h2d.Bitmap(var8745, flow157);
        var var8778: Float = this.get_pixelScale() * 0.5;
        bitmap79.posChanged = true;
        bitmap79.scaleX = var8778;
        bitmap79.posChanged = true;
        bitmap79.scaleY = var8778;
        var flow158: h2d.Flow = new h2d.Flow(flow157);
        var var360: Int = Std.int(this.get_pixelScale() * 3.0);
        var360 = -var360;
        flow158.set_paddingTop(var360);
        flow158.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow158.set_isVertical(true);
        var360 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap79.tile.width * bitmap79.scaleX - flow157.horizontalSpacing);
        if (!hasAchievement80 && false) {
            var8809 = Lang.t.get("???", null);
        } else {
            var8809 = Lang.getAchievementName(var8726);
        }
        var makeText158: Text = Assets.makeText(var8809, null, true, flow158);
        makeText158.maxWidthWanted = var360;
        makeText158.onResize();
        if (!hasAchievement80 && false) {
            var8820 = Lang.t.get("???", null);
        } else {
            var8820 = Lang.getAchievementDesc(var8726);
        }
        var makeText159: Text = Assets.makeText(var8820, Text.COLORS.get("ST"), false, flow158);
        makeText159.maxWidthWanted = var360;
        makeText159.onResize();
        if (!hasAchievement80) {
            flow158.alpha = 0.5;
        }
        var var8831: EAchievement = EAchievement.EQUIP_ENDGAME_YOLO;
        var hasAchievement81: Bool = Achievements.hasAchievement(var8831);
        var flow159: h2d.Flow = new h2d.Flow(this.fContent);
        flow159.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow159.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8831) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8850 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement81 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8850 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement81 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8850 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement81 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8850 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement81 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8850 = Assets.achievements.getTile(Std.string(var8831) + (hasAchievement81 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap80: h2d.Bitmap = new h2d.Bitmap(var8850, flow159);
        var var8883: Float = this.get_pixelScale() * 0.5;
        bitmap80.posChanged = true;
        bitmap80.scaleX = var8883;
        bitmap80.posChanged = true;
        bitmap80.scaleY = var8883;
        var flow160: h2d.Flow = new h2d.Flow(flow159);
        var var364: Int = Std.int(this.get_pixelScale() * 3.0);
        var364 = -var364;
        flow160.set_paddingTop(var364);
        flow160.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow160.set_isVertical(true);
        var364 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap80.tile.width * bitmap80.scaleX - flow159.horizontalSpacing);
        if (!hasAchievement81) {
            var8913 = Lang.t.get("???", null);
        } else {
            var8913 = Lang.getAchievementName(var8831);
        }
        var makeText160: Text = Assets.makeText(var8913, null, true, flow160);
        makeText160.maxWidthWanted = var364;
        makeText160.onResize();
        if (!hasAchievement81) {
            var8923 = Lang.t.get("???", null);
        } else {
            var8923 = Lang.getAchievementDesc(var8831);
        }
        var makeText161: Text = Assets.makeText(var8923, Text.COLORS.get("ST"), false, flow160);
        makeText161.maxWidthWanted = var364;
        makeText161.onResize();
        if (!hasAchievement81) {
            flow160.alpha = 0.5;
        }
        var var8934: EAchievement = EAchievement.EQUIP_ENDGAME_CURSEDSWORD;
        var hasAchievement82: Bool = Achievements.hasAchievement(var8934);
        var flow161: h2d.Flow = new h2d.Flow(this.fContent);
        flow161.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow161.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var8934) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var8953 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement82 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var8953 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement82 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var8953 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement82 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var8953 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement82 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var8953 = Assets.achievements.getTile(Std.string(var8934) + (hasAchievement82 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap81: h2d.Bitmap = new h2d.Bitmap(var8953, flow161);
        var var8986: Float = this.get_pixelScale() * 0.5;
        bitmap81.posChanged = true;
        bitmap81.scaleX = var8986;
        bitmap81.posChanged = true;
        bitmap81.scaleY = var8986;
        var flow162: h2d.Flow = new h2d.Flow(flow161);
        var var368: Int = Std.int(this.get_pixelScale() * 3.0);
        var368 = -var368;
        flow162.set_paddingTop(var368);
        flow162.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow162.set_isVertical(true);
        var368 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap81.tile.width * bitmap81.scaleX - flow161.horizontalSpacing);
        if (!hasAchievement82) {
            var9016 = Lang.t.get("???", null);
        } else {
            var9016 = Lang.getAchievementName(var8934);
        }
        var makeText162: Text = Assets.makeText(var9016, null, true, flow162);
        makeText162.maxWidthWanted = var368;
        makeText162.onResize();
        if (!hasAchievement82) {
            var9026 = Lang.t.get("???", null);
        } else {
            var9026 = Lang.getAchievementDesc(var8934);
        }
        var makeText163: Text = Assets.makeText(var9026, Text.COLORS.get("ST"), false, flow162);
        makeText163.maxWidthWanted = var368;
        makeText163.onResize();
        if (!hasAchievement82) {
            flow162.alpha = 0.5;
        }
        var var9037: EAchievement = EAchievement.EXPLO_FIRST_TIMEDDOOR;
        var hasAchievement83: Bool = Achievements.hasAchievement(var9037);
        var flow163: h2d.Flow = new h2d.Flow(this.fContent);
        flow163.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow163.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9037) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9056 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement83 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9056 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement83 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9056 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement83 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9056 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement83 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9056 = Assets.achievements.getTile(Std.string(var9037) + (hasAchievement83 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap82: h2d.Bitmap = new h2d.Bitmap(var9056, flow163);
        var var9089: Float = this.get_pixelScale() * 0.5;
        bitmap82.posChanged = true;
        bitmap82.scaleX = var9089;
        bitmap82.posChanged = true;
        bitmap82.scaleY = var9089;
        var flow164: h2d.Flow = new h2d.Flow(flow163);
        var var372: Int = Std.int(this.get_pixelScale() * 3.0);
        var372 = -var372;
        flow164.set_paddingTop(var372);
        flow164.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow164.set_isVertical(true);
        var372 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap82.tile.width * bitmap82.scaleX - flow163.horizontalSpacing);
        if (!hasAchievement83 && false) {
            var9120 = Lang.t.get("???", null);
        } else {
            var9120 = Lang.getAchievementName(var9037);
        }
        var makeText164: Text = Assets.makeText(var9120, null, true, flow164);
        makeText164.maxWidthWanted = var372;
        makeText164.onResize();
        if (!hasAchievement83 && false) {
            var9131 = Lang.t.get("???", null);
        } else {
            var9131 = Lang.getAchievementDesc(var9037);
        }
        var makeText165: Text = Assets.makeText(var9131, Text.COLORS.get("ST"), false, flow164);
        makeText165.maxWidthWanted = var372;
        makeText165.onResize();
        if (!hasAchievement83) {
            flow164.alpha = 0.5;
        }
        var var9142: EAchievement = EAchievement.EXPLO_FIRST_RIFTCHALLENGE;
        var hasAchievement84: Bool = Achievements.hasAchievement(var9142);
        var flow165: h2d.Flow = new h2d.Flow(this.fContent);
        flow165.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow165.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9142) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9161 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement84 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9161 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement84 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9161 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement84 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9161 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement84 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9161 = Assets.achievements.getTile(Std.string(var9142) + (hasAchievement84 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap83: h2d.Bitmap = new h2d.Bitmap(var9161, flow165);
        var var9194: Float = this.get_pixelScale() * 0.5;
        bitmap83.posChanged = true;
        bitmap83.scaleX = var9194;
        bitmap83.posChanged = true;
        bitmap83.scaleY = var9194;
        var flow166: h2d.Flow = new h2d.Flow(flow165);
        var var376: Int = Std.int(this.get_pixelScale() * 3.0);
        var376 = -var376;
        flow166.set_paddingTop(var376);
        flow166.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow166.set_isVertical(true);
        var376 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap83.tile.width * bitmap83.scaleX - flow165.horizontalSpacing);
        if (!hasAchievement84 && false) {
            var9225 = Lang.t.get("???", null);
        } else {
            var9225 = Lang.getAchievementName(var9142);
        }
        var makeText166: Text = Assets.makeText(var9225, null, true, flow166);
        makeText166.maxWidthWanted = var376;
        makeText166.onResize();
        if (!hasAchievement84 && false) {
            var9236 = Lang.t.get("???", null);
        } else {
            var9236 = Lang.getAchievementDesc(var9142);
        }
        var makeText167: Text = Assets.makeText(var9236, Text.COLORS.get("ST"), false, flow166);
        makeText167.maxWidthWanted = var376;
        makeText167.onResize();
        if (!hasAchievement84) {
            flow166.alpha = 0.5;
        }
        var var9247: EAchievement = EAchievement.EXPLO_FIRST_SECRETZONE;
        var hasAchievement85: Bool = Achievements.hasAchievement(var9247);
        var flow167: h2d.Flow = new h2d.Flow(this.fContent);
        flow167.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow167.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9247) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9266 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement85 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9266 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement85 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9266 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement85 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9266 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement85 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9266 = Assets.achievements.getTile(Std.string(var9247) + (hasAchievement85 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap84: h2d.Bitmap = new h2d.Bitmap(var9266, flow167);
        var var9299: Float = this.get_pixelScale() * 0.5;
        bitmap84.posChanged = true;
        bitmap84.scaleX = var9299;
        bitmap84.posChanged = true;
        bitmap84.scaleY = var9299;
        var flow168: h2d.Flow = new h2d.Flow(flow167);
        var var380: Int = Std.int(this.get_pixelScale() * 3.0);
        var380 = -var380;
        flow168.set_paddingTop(var380);
        flow168.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow168.set_isVertical(true);
        var380 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap84.tile.width * bitmap84.scaleX - flow167.horizontalSpacing);
        if (!hasAchievement85 && false) {
            var9330 = Lang.t.get("???", null);
        } else {
            var9330 = Lang.getAchievementName(var9247);
        }
        var makeText168: Text = Assets.makeText(var9330, null, true, flow168);
        makeText168.maxWidthWanted = var380;
        makeText168.onResize();
        if (!hasAchievement85 && false) {
            var9341 = Lang.t.get("???", null);
        } else {
            var9341 = Lang.getAchievementDesc(var9247);
        }
        var makeText169: Text = Assets.makeText(var9341, Text.COLORS.get("ST"), false, flow168);
        makeText169.maxWidthWanted = var380;
        makeText169.onResize();
        if (!hasAchievement85) {
            flow168.alpha = 0.5;
        }
        var var9352: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_FIRST;
        var hasAchievement86: Bool = Achievements.hasAchievement(var9352);
        var flow169: h2d.Flow = new h2d.Flow(this.fContent);
        flow169.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow169.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9352) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9371 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement86 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9371 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement86 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9371 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement86 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9371 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement86 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9371 = Assets.achievements.getTile(Std.string(var9352) + (hasAchievement86 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap85: h2d.Bitmap = new h2d.Bitmap(var9371, flow169);
        var var9404: Float = this.get_pixelScale() * 0.5;
        bitmap85.posChanged = true;
        bitmap85.scaleX = var9404;
        bitmap85.posChanged = true;
        bitmap85.scaleY = var9404;
        var flow170: h2d.Flow = new h2d.Flow(flow169);
        var var384: Int = Std.int(this.get_pixelScale() * 3.0);
        var384 = -var384;
        flow170.set_paddingTop(var384);
        flow170.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow170.set_isVertical(true);
        var384 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap85.tile.width * bitmap85.scaleX - flow169.horizontalSpacing);
        if (!hasAchievement86) {
            var9434 = Lang.t.get("???", null);
        } else {
            var9434 = Lang.getAchievementName(var9352);
        }
        var makeText170: Text = Assets.makeText(var9434, null, true, flow170);
        makeText170.maxWidthWanted = var384;
        makeText170.onResize();
        if (!hasAchievement86) {
            var9444 = Lang.t.get("???", null);
        } else {
            var9444 = Lang.getAchievementDesc(var9352);
        }
        var makeText171: Text = Assets.makeText(var9444, Text.COLORS.get("ST"), false, flow170);
        makeText171.maxWidthWanted = var384;
        makeText171.onResize();
        if (!hasAchievement86) {
            flow170.alpha = 0.5;
        }
        var var9455: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_SECOND;
        var hasAchievement87: Bool = Achievements.hasAchievement(var9455);
        var flow171: h2d.Flow = new h2d.Flow(this.fContent);
        flow171.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow171.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9455) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9474 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement87 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9474 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement87 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9474 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement87 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9474 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement87 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9474 = Assets.achievements.getTile(Std.string(var9455) + (hasAchievement87 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap86: h2d.Bitmap = new h2d.Bitmap(var9474, flow171);
        var var9507: Float = this.get_pixelScale() * 0.5;
        bitmap86.posChanged = true;
        bitmap86.scaleX = var9507;
        bitmap86.posChanged = true;
        bitmap86.scaleY = var9507;
        var flow172: h2d.Flow = new h2d.Flow(flow171);
        var var388: Int = Std.int(this.get_pixelScale() * 3.0);
        var388 = -var388;
        flow172.set_paddingTop(var388);
        flow172.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow172.set_isVertical(true);
        var388 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap86.tile.width * bitmap86.scaleX - flow171.horizontalSpacing);
        if (!hasAchievement87) {
            var9537 = Lang.t.get("???", null);
        } else {
            var9537 = Lang.getAchievementName(var9455);
        }
        var makeText172: Text = Assets.makeText(var9537, null, true, flow172);
        makeText172.maxWidthWanted = var388;
        makeText172.onResize();
        if (!hasAchievement87) {
            var9547 = Lang.t.get("???", null);
        } else {
            var9547 = Lang.getAchievementDesc(var9455);
        }
        var makeText173: Text = Assets.makeText(var9547, Text.COLORS.get("ST"), false, flow172);
        makeText173.maxWidthWanted = var388;
        makeText173.onResize();
        if (!hasAchievement87) {
            flow172.alpha = 0.5;
        }
        var var9558: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_THIRD;
        var hasAchievement88: Bool = Achievements.hasAchievement(var9558);
        var flow173: h2d.Flow = new h2d.Flow(this.fContent);
        flow173.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow173.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9558) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9577 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement88 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9577 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement88 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9577 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement88 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9577 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement88 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9577 = Assets.achievements.getTile(Std.string(var9558) + (hasAchievement88 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap87: h2d.Bitmap = new h2d.Bitmap(var9577, flow173);
        var var9610: Float = this.get_pixelScale() * 0.5;
        bitmap87.posChanged = true;
        bitmap87.scaleX = var9610;
        bitmap87.posChanged = true;
        bitmap87.scaleY = var9610;
        var flow174: h2d.Flow = new h2d.Flow(flow173);
        var var392: Int = Std.int(this.get_pixelScale() * 3.0);
        var392 = -var392;
        flow174.set_paddingTop(var392);
        flow174.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow174.set_isVertical(true);
        var392 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap87.tile.width * bitmap87.scaleX - flow173.horizontalSpacing);
        if (!hasAchievement88) {
            var9640 = Lang.t.get("???", null);
        } else {
            var9640 = Lang.getAchievementName(var9558);
        }
        var makeText174: Text = Assets.makeText(var9640, null, true, flow174);
        makeText174.maxWidthWanted = var392;
        makeText174.onResize();
        if (!hasAchievement88) {
            var9650 = Lang.t.get("???", null);
        } else {
            var9650 = Lang.getAchievementDesc(var9558);
        }
        var makeText175: Text = Assets.makeText(var9650, Text.COLORS.get("ST"), false, flow174);
        makeText175.maxWidthWanted = var392;
        makeText175.onResize();
        if (!hasAchievement88) {
            flow174.alpha = 0.5;
        }
        var var9661: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_FOURTH;
        var hasAchievement89: Bool = Achievements.hasAchievement(var9661);
        var flow175: h2d.Flow = new h2d.Flow(this.fContent);
        flow175.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow175.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9661) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9680 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement89 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9680 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement89 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9680 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement89 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9680 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement89 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9680 = Assets.achievements.getTile(Std.string(var9661) + (hasAchievement89 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap88: h2d.Bitmap = new h2d.Bitmap(var9680, flow175);
        var var9713: Float = this.get_pixelScale() * 0.5;
        bitmap88.posChanged = true;
        bitmap88.scaleX = var9713;
        bitmap88.posChanged = true;
        bitmap88.scaleY = var9713;
        var flow176: h2d.Flow = new h2d.Flow(flow175);
        var var396: Int = Std.int(this.get_pixelScale() * 3.0);
        var396 = -var396;
        flow176.set_paddingTop(var396);
        flow176.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow176.set_isVertical(true);
        var396 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap88.tile.width * bitmap88.scaleX - flow175.horizontalSpacing);
        if (!hasAchievement89) {
            var9743 = Lang.t.get("???", null);
        } else {
            var9743 = Lang.getAchievementName(var9661);
        }
        var makeText176: Text = Assets.makeText(var9743, null, true, flow176);
        makeText176.maxWidthWanted = var396;
        makeText176.onResize();
        if (!hasAchievement89) {
            var9753 = Lang.t.get("???", null);
        } else {
            var9753 = Lang.getAchievementDesc(var9661);
        }
        var makeText177: Text = Assets.makeText(var9753, Text.COLORS.get("ST"), false, flow176);
        makeText177.maxWidthWanted = var396;
        makeText177.onResize();
        if (!hasAchievement89) {
            flow176.alpha = 0.5;
        }
        var var9764: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_FIFTH;
        var hasAchievement90: Bool = Achievements.hasAchievement(var9764);
        var flow177: h2d.Flow = new h2d.Flow(this.fContent);
        flow177.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow177.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9764) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9783 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement90 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9783 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement90 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9783 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement90 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9783 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement90 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9783 = Assets.achievements.getTile(Std.string(var9764) + (hasAchievement90 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap89: h2d.Bitmap = new h2d.Bitmap(var9783, flow177);
        var var9816: Float = this.get_pixelScale() * 0.5;
        bitmap89.posChanged = true;
        bitmap89.scaleX = var9816;
        bitmap89.posChanged = true;
        bitmap89.scaleY = var9816;
        var flow178: h2d.Flow = new h2d.Flow(flow177);
        var var400: Int = Std.int(this.get_pixelScale() * 3.0);
        var400 = -var400;
        flow178.set_paddingTop(var400);
        flow178.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow178.set_isVertical(true);
        var400 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap89.tile.width * bitmap89.scaleX - flow177.horizontalSpacing);
        if (!hasAchievement90) {
            var9846 = Lang.t.get("???", null);
        } else {
            var9846 = Lang.getAchievementName(var9764);
        }
        var makeText178: Text = Assets.makeText(var9846, null, true, flow178);
        makeText178.maxWidthWanted = var400;
        makeText178.onResize();
        if (!hasAchievement90) {
            var9856 = Lang.t.get("???", null);
        } else {
            var9856 = Lang.getAchievementDesc(var9764);
        }
        var makeText179: Text = Assets.makeText(var9856, Text.COLORS.get("ST"), false, flow178);
        makeText179.maxWidthWanted = var400;
        makeText179.onResize();
        if (!hasAchievement90) {
            flow178.alpha = 0.5;
        }
        var fContent5: h2d.Flow = this.fContent;
        var hSprite4: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent5 != null) {
            fContent5.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth23: Null<Bool> = null;
        if (zzSmooth23 != null) {
            hSprite4.smooth = zzSmooth23;
        }
        hSprite4.posChanged = true;
        hSprite4.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale4: Float = this.get_pixelScale();
        hSprite4.posChanged = true;
        hSprite4.scaleY = pixelScale4;
        var v05: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite4.alpha = cast(v05, Float);
        var var9898: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_1;
        var hasAchievement91: Bool = Achievements.hasAchievement(var9898);
        var flow179: h2d.Flow = new h2d.Flow(this.fContent);
        flow179.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow179.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var9898) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var9917 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement91 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var9917 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement91 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var9917 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement91 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var9917 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement91 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var9917 = Assets.achievements.getTile(Std.string(var9898) + (hasAchievement91 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap90: h2d.Bitmap = new h2d.Bitmap(var9917, flow179);
        var var9950: Float = this.get_pixelScale() * 0.5;
        bitmap90.posChanged = true;
        bitmap90.scaleX = var9950;
        bitmap90.posChanged = true;
        bitmap90.scaleY = var9950;
        var flow180: h2d.Flow = new h2d.Flow(flow179);
        var var405: Int = Std.int(this.get_pixelScale() * 3.0);
        var405 = -var405;
        flow180.set_paddingTop(var405);
        flow180.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow180.set_isVertical(true);
        var405 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap90.tile.width * bitmap90.scaleX - flow179.horizontalSpacing);
        if (!hasAchievement91) {
            var9980 = Lang.t.get("???", null);
        } else {
            var9980 = Lang.getAchievementName(var9898);
        }
        var makeText180: Text = Assets.makeText(var9980, null, true, flow180);
        makeText180.maxWidthWanted = var405;
        makeText180.onResize();
        if (!hasAchievement91) {
            var9990 = Lang.t.get("???", null);
        } else {
            var9990 = Lang.getAchievementDesc(var9898);
        }
        var makeText181: Text = Assets.makeText(var9990, Text.COLORS.get("ST"), false, flow180);
        makeText181.maxWidthWanted = var405;
        makeText181.onResize();
        if (!hasAchievement91) {
            flow180.alpha = 0.5;
        }
        var var10001: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_2;
        var hasAchievement92: Bool = Achievements.hasAchievement(var10001);
        var flow181: h2d.Flow = new h2d.Flow(this.fContent);
        flow181.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow181.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10001) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10020 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement92 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10020 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement92 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10020 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement92 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10020 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement92 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10020 = Assets.achievements.getTile(Std.string(var10001) + (hasAchievement92 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap91: h2d.Bitmap = new h2d.Bitmap(var10020, flow181);
        var var10053: Float = this.get_pixelScale() * 0.5;
        bitmap91.posChanged = true;
        bitmap91.scaleX = var10053;
        bitmap91.posChanged = true;
        bitmap91.scaleY = var10053;
        var flow182: h2d.Flow = new h2d.Flow(flow181);
        var var409: Int = Std.int(this.get_pixelScale() * 3.0);
        var409 = -var409;
        flow182.set_paddingTop(var409);
        flow182.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow182.set_isVertical(true);
        var409 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap91.tile.width * bitmap91.scaleX - flow181.horizontalSpacing);
        if (!hasAchievement92) {
            var10083 = Lang.t.get("???", null);
        } else {
            var10083 = Lang.getAchievementName(var10001);
        }
        var makeText182: Text = Assets.makeText(var10083, null, true, flow182);
        makeText182.maxWidthWanted = var409;
        makeText182.onResize();
        if (!hasAchievement92) {
            var10093 = Lang.t.get("???", null);
        } else {
            var10093 = Lang.getAchievementDesc(var10001);
        }
        var makeText183: Text = Assets.makeText(var10093, Text.COLORS.get("ST"), false, flow182);
        makeText183.maxWidthWanted = var409;
        makeText183.onResize();
        if (!hasAchievement92) {
            flow182.alpha = 0.5;
        }
        var var10104: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_3;
        var hasAchievement93: Bool = Achievements.hasAchievement(var10104);
        var flow183: h2d.Flow = new h2d.Flow(this.fContent);
        flow183.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow183.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10104) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10123 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement93 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10123 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement93 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10123 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement93 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10123 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement93 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10123 = Assets.achievements.getTile(Std.string(var10104) + (hasAchievement93 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap92: h2d.Bitmap = new h2d.Bitmap(var10123, flow183);
        var var10156: Float = this.get_pixelScale() * 0.5;
        bitmap92.posChanged = true;
        bitmap92.scaleX = var10156;
        bitmap92.posChanged = true;
        bitmap92.scaleY = var10156;
        var flow184: h2d.Flow = new h2d.Flow(flow183);
        var var413: Int = Std.int(this.get_pixelScale() * 3.0);
        var413 = -var413;
        flow184.set_paddingTop(var413);
        flow184.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow184.set_isVertical(true);
        var413 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap92.tile.width * bitmap92.scaleX - flow183.horizontalSpacing);
        if (!hasAchievement93) {
            var10186 = Lang.t.get("???", null);
        } else {
            var10186 = Lang.getAchievementName(var10104);
        }
        var makeText184: Text = Assets.makeText(var10186, null, true, flow184);
        makeText184.maxWidthWanted = var413;
        makeText184.onResize();
        if (!hasAchievement93) {
            var10196 = Lang.t.get("???", null);
        } else {
            var10196 = Lang.getAchievementDesc(var10104);
        }
        var makeText185: Text = Assets.makeText(var10196, Text.COLORS.get("ST"), false, flow184);
        makeText185.maxWidthWanted = var413;
        makeText185.onResize();
        if (!hasAchievement93) {
            flow184.alpha = 0.5;
        }
        var var10207: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_4;
        var hasAchievement94: Bool = Achievements.hasAchievement(var10207);
        var flow185: h2d.Flow = new h2d.Flow(this.fContent);
        flow185.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow185.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10207) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10226 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement94 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10226 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement94 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10226 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement94 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10226 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement94 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10226 = Assets.achievements.getTile(Std.string(var10207) + (hasAchievement94 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap93: h2d.Bitmap = new h2d.Bitmap(var10226, flow185);
        var var10259: Float = this.get_pixelScale() * 0.5;
        bitmap93.posChanged = true;
        bitmap93.scaleX = var10259;
        bitmap93.posChanged = true;
        bitmap93.scaleY = var10259;
        var flow186: h2d.Flow = new h2d.Flow(flow185);
        var var417: Int = Std.int(this.get_pixelScale() * 3.0);
        var417 = -var417;
        flow186.set_paddingTop(var417);
        flow186.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow186.set_isVertical(true);
        var417 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap93.tile.width * bitmap93.scaleX - flow185.horizontalSpacing);
        if (!hasAchievement94) {
            var10289 = Lang.t.get("???", null);
        } else {
            var10289 = Lang.getAchievementName(var10207);
        }
        var makeText186: Text = Assets.makeText(var10289, null, true, flow186);
        makeText186.maxWidthWanted = var417;
        makeText186.onResize();
        if (!hasAchievement94) {
            var10299 = Lang.t.get("???", null);
        } else {
            var10299 = Lang.getAchievementDesc(var10207);
        }
        var makeText187: Text = Assets.makeText(var10299, Text.COLORS.get("ST"), false, flow186);
        makeText187.maxWidthWanted = var417;
        makeText187.onResize();
        if (!hasAchievement94) {
            flow186.alpha = 0.5;
        }
        var fContent6: h2d.Flow = this.fContent;
        var hSprite5: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent6 != null) {
            fContent6.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth24: Null<Bool> = null;
        if (zzSmooth24 != null) {
            hSprite5.smooth = zzSmooth24;
        }
        hSprite5.posChanged = true;
        hSprite5.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale5: Float = this.get_pixelScale();
        hSprite5.posChanged = true;
        hSprite5.scaleY = pixelScale5;
        var v06: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        hSprite5.alpha = cast(v06, Float);
        var var10341: EAchievement = EAchievement.FEAT_KILLWITH_ELEVATOR;
        var hasAchievement95: Bool = Achievements.hasAchievement(var10341);
        var flow187: h2d.Flow = new h2d.Flow(this.fContent);
        flow187.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow187.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10341) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10360 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement95 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10360 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement95 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10360 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement95 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10360 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement95 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10360 = Assets.achievements.getTile(Std.string(var10341) + (hasAchievement95 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap94: h2d.Bitmap = new h2d.Bitmap(var10360, flow187);
        var var10393: Float = this.get_pixelScale() * 0.5;
        bitmap94.posChanged = true;
        bitmap94.scaleX = var10393;
        bitmap94.posChanged = true;
        bitmap94.scaleY = var10393;
        var flow188: h2d.Flow = new h2d.Flow(flow187);
        var var422: Int = Std.int(this.get_pixelScale() * 3.0);
        var422 = -var422;
        flow188.set_paddingTop(var422);
        flow188.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow188.set_isVertical(true);
        var422 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap94.tile.width * bitmap94.scaleX - flow187.horizontalSpacing);
        if (!hasAchievement95 && false) {
            var10424 = Lang.t.get("???", null);
        } else {
            var10424 = Lang.getAchievementName(var10341);
        }
        var makeText188: Text = Assets.makeText(var10424, null, true, flow188);
        makeText188.maxWidthWanted = var422;
        makeText188.onResize();
        if (!hasAchievement95 && false) {
            var10435 = Lang.t.get("???", null);
        } else {
            var10435 = Lang.getAchievementDesc(var10341);
        }
        var makeText189: Text = Assets.makeText(var10435, Text.COLORS.get("ST"), false, flow188);
        makeText189.maxWidthWanted = var422;
        makeText189.onResize();
        if (!hasAchievement95) {
            flow188.alpha = 0.5;
        }
        var var10446: EAchievement = EAchievement.FEAT_KILLYOURSELF_ELEVATOR;
        var hasAchievement96: Bool = Achievements.hasAchievement(var10446);
        var flow189: h2d.Flow = new h2d.Flow(this.fContent);
        flow189.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow189.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10446) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10465 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement96 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10465 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement96 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10465 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement96 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10465 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement96 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10465 = Assets.achievements.getTile(Std.string(var10446) + (hasAchievement96 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap95: h2d.Bitmap = new h2d.Bitmap(var10465, flow189);
        var var10498: Float = this.get_pixelScale() * 0.5;
        bitmap95.posChanged = true;
        bitmap95.scaleX = var10498;
        bitmap95.posChanged = true;
        bitmap95.scaleY = var10498;
        var flow190: h2d.Flow = new h2d.Flow(flow189);
        var var426: Int = Std.int(this.get_pixelScale() * 3.0);
        var426 = -var426;
        flow190.set_paddingTop(var426);
        flow190.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow190.set_isVertical(true);
        var426 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap95.tile.width * bitmap95.scaleX - flow189.horizontalSpacing);
        if (!hasAchievement96) {
            var10528 = Lang.t.get("???", null);
        } else {
            var10528 = Lang.getAchievementName(var10446);
        }
        var makeText190: Text = Assets.makeText(var10528, null, true, flow190);
        makeText190.maxWidthWanted = var426;
        makeText190.onResize();
        if (!hasAchievement96) {
            var10538 = Lang.t.get("???", null);
        } else {
            var10538 = Lang.getAchievementDesc(var10446);
        }
        var makeText191: Text = Assets.makeText(var10538, Text.COLORS.get("ST"), false, flow190);
        makeText191.maxWidthWanted = var426;
        makeText191.onResize();
        if (!hasAchievement96) {
            flow190.alpha = 0.5;
        }
        var var10549: EAchievement = EAchievement.FEAT_KILLYOURSELF_NOPE;
        var hasAchievement97: Bool = Achievements.hasAchievement(var10549);
        var flow191: h2d.Flow = new h2d.Flow(this.fContent);
        flow191.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow191.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10549) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10568 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement97 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10568 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement97 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10568 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement97 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10568 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement97 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10568 = Assets.achievements.getTile(Std.string(var10549) + (hasAchievement97 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap96: h2d.Bitmap = new h2d.Bitmap(var10568, flow191);
        var var10601: Float = this.get_pixelScale() * 0.5;
        bitmap96.posChanged = true;
        bitmap96.scaleX = var10601;
        bitmap96.posChanged = true;
        bitmap96.scaleY = var10601;
        var flow192: h2d.Flow = new h2d.Flow(flow191);
        var var430: Int = Std.int(this.get_pixelScale() * 3.0);
        var430 = -var430;
        flow192.set_paddingTop(var430);
        flow192.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow192.set_isVertical(true);
        var430 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap96.tile.width * bitmap96.scaleX - flow191.horizontalSpacing);
        if (!hasAchievement97 && false) {
            var10632 = Lang.t.get("???", null);
        } else {
            var10632 = Lang.getAchievementName(var10549);
        }
        var makeText192: Text = Assets.makeText(var10632, null, true, flow192);
        makeText192.maxWidthWanted = var430;
        makeText192.onResize();
        if (!hasAchievement97 && false) {
            var10643 = Lang.t.get("???", null);
        } else {
            var10643 = Lang.getAchievementDesc(var10549);
        }
        var makeText193: Text = Assets.makeText(var10643, Text.COLORS.get("ST"), false, flow192);
        makeText193.maxWidthWanted = var430;
        makeText193.onResize();
        if (!hasAchievement97) {
            flow192.alpha = 0.5;
        }
        var var10654: EAchievement = EAchievement.FEAT_DEATH_LOST_100_CELLS;
        var hasAchievement98: Bool = Achievements.hasAchievement(var10654);
        var flow193: h2d.Flow = new h2d.Flow(this.fContent);
        flow193.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow193.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10654) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10673 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement98 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10673 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement98 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10673 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement98 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10673 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement98 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10673 = Assets.achievements.getTile(Std.string(var10654) + (hasAchievement98 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap97: h2d.Bitmap = new h2d.Bitmap(var10673, flow193);
        var var10706: Float = this.get_pixelScale() * 0.5;
        bitmap97.posChanged = true;
        bitmap97.scaleX = var10706;
        bitmap97.posChanged = true;
        bitmap97.scaleY = var10706;
        var flow194: h2d.Flow = new h2d.Flow(flow193);
        var var434: Int = Std.int(this.get_pixelScale() * 3.0);
        var434 = -var434;
        flow194.set_paddingTop(var434);
        flow194.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow194.set_isVertical(true);
        var434 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap97.tile.width * bitmap97.scaleX - flow193.horizontalSpacing);
        if (!hasAchievement98) {
            var10736 = Lang.t.get("???", null);
        } else {
            var10736 = Lang.getAchievementName(var10654);
        }
        var makeText194: Text = Assets.makeText(var10736, null, true, flow194);
        makeText194.maxWidthWanted = var434;
        makeText194.onResize();
        if (!hasAchievement98) {
            var10746 = Lang.t.get("???", null);
        } else {
            var10746 = Lang.getAchievementDesc(var10654);
        }
        var makeText195: Text = Assets.makeText(var10746, Text.COLORS.get("ST"), false, flow194);
        makeText195.maxWidthWanted = var434;
        makeText195.onResize();
        if (!hasAchievement98) {
            flow194.alpha = 0.5;
        }
        var var10757: EAchievement = EAchievement.FEAT_DIVE_SPIKES;
        var hasAchievement99: Bool = Achievements.hasAchievement(var10757);
        var flow195: h2d.Flow = new h2d.Flow(this.fContent);
        flow195.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow195.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10757) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10776 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement99 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10776 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement99 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10776 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement99 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10776 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement99 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10776 = Assets.achievements.getTile(Std.string(var10757) + (hasAchievement99 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap98: h2d.Bitmap = new h2d.Bitmap(var10776, flow195);
        var var10809: Float = this.get_pixelScale() * 0.5;
        bitmap98.posChanged = true;
        bitmap98.scaleX = var10809;
        bitmap98.posChanged = true;
        bitmap98.scaleY = var10809;
        var flow196: h2d.Flow = new h2d.Flow(flow195);
        var var438: Int = Std.int(this.get_pixelScale() * 3.0);
        var438 = -var438;
        flow196.set_paddingTop(var438);
        flow196.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow196.set_isVertical(true);
        var438 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap98.tile.width * bitmap98.scaleX - flow195.horizontalSpacing);
        if (!hasAchievement99) {
            var10839 = Lang.t.get("???", null);
        } else {
            var10839 = Lang.getAchievementName(var10757);
        }
        var makeText196: Text = Assets.makeText(var10839, null, true, flow196);
        makeText196.maxWidthWanted = var438;
        makeText196.onResize();
        if (!hasAchievement99) {
            var10849 = Lang.t.get("???", null);
        } else {
            var10849 = Lang.getAchievementDesc(var10757);
        }
        var makeText197: Text = Assets.makeText(var10849, Text.COLORS.get("ST"), false, flow196);
        makeText197.maxWidthWanted = var438;
        makeText197.onResize();
        if (!hasAchievement99) {
            flow196.alpha = 0.5;
        }
        var var10860: EAchievement = EAchievement.FEAT_ENDGAME_STARTWEAPON;
        var hasAchievement100: Bool = Achievements.hasAchievement(var10860);
        var flow197: h2d.Flow = new h2d.Flow(this.fContent);
        flow197.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow197.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10860) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10879 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement100 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10879 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement100 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10879 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement100 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10879 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement100 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10879 = Assets.achievements.getTile(Std.string(var10860) + (hasAchievement100 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap99: h2d.Bitmap = new h2d.Bitmap(var10879, flow197);
        var var10912: Float = this.get_pixelScale() * 0.5;
        bitmap99.posChanged = true;
        bitmap99.scaleX = var10912;
        bitmap99.posChanged = true;
        bitmap99.scaleY = var10912;
        var flow198: h2d.Flow = new h2d.Flow(flow197);
        var var442: Int = Std.int(this.get_pixelScale() * 3.0);
        var442 = -var442;
        flow198.set_paddingTop(var442);
        flow198.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow198.set_isVertical(true);
        var442 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap99.tile.width * bitmap99.scaleX - flow197.horizontalSpacing);
        if (!hasAchievement100) {
            var10942 = Lang.t.get("???", null);
        } else {
            var10942 = Lang.getAchievementName(var10860);
        }
        var makeText198: Text = Assets.makeText(var10942, null, true, flow198);
        makeText198.maxWidthWanted = var442;
        makeText198.onResize();
        if (!hasAchievement100) {
            var10952 = Lang.t.get("???", null);
        } else {
            var10952 = Lang.getAchievementDesc(var10860);
        }
        var makeText199: Text = Assets.makeText(var10952, Text.COLORS.get("ST"), false, flow198);
        makeText199.maxWidthWanted = var442;
        makeText199.onResize();
        if (!hasAchievement100) {
            flow198.alpha = 0.5;
        }
        var var10963: EAchievement = EAchievement.FEAT_SURVIVE_CURSE;
        var hasAchievement101: Bool = Achievements.hasAchievement(var10963);
        var flow199: h2d.Flow = new h2d.Flow(this.fContent);
        flow199.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow199.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var10963) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var10982 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement101 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var10982 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement101 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var10982 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement101 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var10982 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement101 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var10982 = Assets.achievements.getTile(Std.string(var10963) + (hasAchievement101 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap100: h2d.Bitmap = new h2d.Bitmap(var10982, flow199);
        var var11015: Float = this.get_pixelScale() * 0.5;
        bitmap100.posChanged = true;
        bitmap100.scaleX = var11015;
        bitmap100.posChanged = true;
        bitmap100.scaleY = var11015;
        var flow200: h2d.Flow = new h2d.Flow(flow199);
        var var446: Int = Std.int(this.get_pixelScale() * 3.0);
        var446 = -var446;
        flow200.set_paddingTop(var446);
        flow200.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow200.set_isVertical(true);
        var446 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap100.tile.width * bitmap100.scaleX - flow199.horizontalSpacing);
        if (!hasAchievement101 && false) {
            var11046 = Lang.t.get("???", null);
        } else {
            var11046 = Lang.getAchievementName(var10963);
        }
        var makeText200: Text = Assets.makeText(var11046, null, true, flow200);
        makeText200.maxWidthWanted = var446;
        makeText200.onResize();
        if (!hasAchievement101 && false) {
            var11057 = Lang.t.get("???", null);
        } else {
            var11057 = Lang.getAchievementDesc(var10963);
        }
        var makeText201: Text = Assets.makeText(var11057, Text.COLORS.get("ST"), false, flow200);
        makeText201.maxWidthWanted = var446;
        makeText201.onResize();
        if (!hasAchievement101) {
            flow200.alpha = 0.5;
        }
        var var11068: EAchievement = EAchievement.FEAT_COMPLETE_1_DAILYRUN;
        var hasAchievement102: Bool = Achievements.hasAchievement(var11068);
        var flow201: h2d.Flow = new h2d.Flow(this.fContent);
        flow201.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow201.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11068) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11087 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement102 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11087 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement102 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11087 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement102 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11087 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement102 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11087 = Assets.achievements.getTile(Std.string(var11068) + (hasAchievement102 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap101: h2d.Bitmap = new h2d.Bitmap(var11087, flow201);
        var var11120: Float = this.get_pixelScale() * 0.5;
        bitmap101.posChanged = true;
        bitmap101.scaleX = var11120;
        bitmap101.posChanged = true;
        bitmap101.scaleY = var11120;
        var flow202: h2d.Flow = new h2d.Flow(flow201);
        var var450: Int = Std.int(this.get_pixelScale() * 3.0);
        var450 = -var450;
        flow202.set_paddingTop(var450);
        flow202.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow202.set_isVertical(true);
        var450 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap101.tile.width * bitmap101.scaleX - flow201.horizontalSpacing);
        if (!hasAchievement102 && false) {
            var11151 = Lang.t.get("???", null);
        } else {
            var11151 = Lang.getAchievementName(var11068);
        }
        var makeText202: Text = Assets.makeText(var11151, null, true, flow202);
        makeText202.maxWidthWanted = var450;
        makeText202.onResize();
        if (!hasAchievement102 && false) {
            var11162 = Lang.t.get("???", null);
        } else {
            var11162 = Lang.getAchievementDesc(var11068);
        }
        var makeText203: Text = Assets.makeText(var11162, Text.COLORS.get("ST"), false, flow202);
        makeText203.maxWidthWanted = var450;
        makeText203.onResize();
        if (!hasAchievement102) {
            flow202.alpha = 0.5;
        }
        var var11173: EAchievement = EAchievement.FEAT_EXPLODE_MUSHROOM_BOI;
        var hasAchievement103: Bool = Achievements.hasAchievement(var11173);
        var flow203: h2d.Flow = new h2d.Flow(this.fContent);
        flow203.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow203.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11173) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11192 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement103 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11192 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement103 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11192 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement103 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11192 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement103 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11192 = Assets.achievements.getTile(Std.string(var11173) + (hasAchievement103 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap102: h2d.Bitmap = new h2d.Bitmap(var11192, flow203);
        var var11225: Float = this.get_pixelScale() * 0.5;
        bitmap102.posChanged = true;
        bitmap102.scaleX = var11225;
        bitmap102.posChanged = true;
        bitmap102.scaleY = var11225;
        var flow204: h2d.Flow = new h2d.Flow(flow203);
        var var454: Int = Std.int(this.get_pixelScale() * 3.0);
        var454 = -var454;
        flow204.set_paddingTop(var454);
        flow204.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow204.set_isVertical(true);
        var454 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap102.tile.width * bitmap102.scaleX - flow203.horizontalSpacing);
        if (!hasAchievement103) {
            var11255 = Lang.t.get("???", null);
        } else {
            var11255 = Lang.getAchievementName(var11173);
        }
        var makeText204: Text = Assets.makeText(var11255, null, true, flow204);
        makeText204.maxWidthWanted = var454;
        makeText204.onResize();
        if (!hasAchievement103) {
            var11265 = Lang.t.get("???", null);
        } else {
            var11265 = Lang.getAchievementDesc(var11173);
        }
        var makeText205: Text = Assets.makeText(var11265, Text.COLORS.get("ST"), false, flow204);
        makeText205.maxWidthWanted = var454;
        makeText205.onResize();
        if (!hasAchievement103) {
            flow204.alpha = 0.5;
        }
        var var11276: EAchievement = EAchievement.FEAT_SACRIFICE_MUSHROOM_BOI;
        var hasAchievement104: Bool = Achievements.hasAchievement(var11276);
        var flow205: h2d.Flow = new h2d.Flow(this.fContent);
        flow205.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow205.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11276) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11295 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement104 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11295 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement104 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11295 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement104 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11295 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement104 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11295 = Assets.achievements.getTile(Std.string(var11276) + (hasAchievement104 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap103: h2d.Bitmap = new h2d.Bitmap(var11295, flow205);
        var var11328: Float = this.get_pixelScale() * 0.5;
        bitmap103.posChanged = true;
        bitmap103.scaleX = var11328;
        bitmap103.posChanged = true;
        bitmap103.scaleY = var11328;
        var flow206: h2d.Flow = new h2d.Flow(flow205);
        var var458: Int = Std.int(this.get_pixelScale() * 3.0);
        var458 = -var458;
        flow206.set_paddingTop(var458);
        flow206.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow206.set_isVertical(true);
        var458 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap103.tile.width * bitmap103.scaleX - flow205.horizontalSpacing);
        if (!hasAchievement104) {
            var11358 = Lang.t.get("???", null);
        } else {
            var11358 = Lang.getAchievementName(var11276);
        }
        var makeText206: Text = Assets.makeText(var11358, null, true, flow206);
        makeText206.maxWidthWanted = var458;
        makeText206.onResize();
        if (!hasAchievement104) {
            var11368 = Lang.t.get("???", null);
        } else {
            var11368 = Lang.getAchievementDesc(var11276);
        }
        var makeText207: Text = Assets.makeText(var11368, Text.COLORS.get("ST"), false, flow206);
        makeText207.maxWidthWanted = var458;
        makeText207.onResize();
        if (!hasAchievement104) {
            flow206.alpha = 0.5;
        }
        var var11379: EAchievement = EAchievement.FEAT_ENDGAME_NOKILL_MUSHROOM_BOI;
        var hasAchievement105: Bool = Achievements.hasAchievement(var11379);
        var flow207: h2d.Flow = new h2d.Flow(this.fContent);
        flow207.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow207.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11379) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11398 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement105 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11398 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement105 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11398 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement105 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11398 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement105 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11398 = Assets.achievements.getTile(Std.string(var11379) + (hasAchievement105 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap104: h2d.Bitmap = new h2d.Bitmap(var11398, flow207);
        var var11431: Float = this.get_pixelScale() * 0.5;
        bitmap104.posChanged = true;
        bitmap104.scaleX = var11431;
        bitmap104.posChanged = true;
        bitmap104.scaleY = var11431;
        var flow208: h2d.Flow = new h2d.Flow(flow207);
        var var462: Int = Std.int(this.get_pixelScale() * 3.0);
        var462 = -var462;
        flow208.set_paddingTop(var462);
        flow208.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow208.set_isVertical(true);
        var462 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap104.tile.width * bitmap104.scaleX - flow207.horizontalSpacing);
        if (!hasAchievement105 && false) {
            var11462 = Lang.t.get("???", null);
        } else {
            var11462 = Lang.getAchievementName(var11379);
        }
        var makeText208: Text = Assets.makeText(var11462, null, true, flow208);
        makeText208.maxWidthWanted = var462;
        makeText208.onResize();
        if (!hasAchievement105 && false) {
            var11473 = Lang.t.get("???", null);
        } else {
            var11473 = Lang.getAchievementDesc(var11379);
        }
        var makeText209: Text = Assets.makeText(var11473, Text.COLORS.get("ST"), false, flow208);
        makeText209.maxWidthWanted = var462;
        makeText209.onResize();
        if (!hasAchievement105) {
            flow208.alpha = 0.5;
        }
        var var11484: EAchievement = EAchievement.FEAT_PRISON_NOBREAK_DOOR;
        var hasAchievement106: Bool = Achievements.hasAchievement(var11484);
        var flow209: h2d.Flow = new h2d.Flow(this.fContent);
        flow209.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow209.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11484) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11503 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement106 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11503 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement106 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11503 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement106 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11503 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement106 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11503 = Assets.achievements.getTile(Std.string(var11484) + (hasAchievement106 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap105: h2d.Bitmap = new h2d.Bitmap(var11503, flow209);
        var var11536: Float = this.get_pixelScale() * 0.5;
        bitmap105.posChanged = true;
        bitmap105.scaleX = var11536;
        bitmap105.posChanged = true;
        bitmap105.scaleY = var11536;
        var flow210: h2d.Flow = new h2d.Flow(flow209);
        var var466: Int = Std.int(this.get_pixelScale() * 3.0);
        var466 = -var466;
        flow210.set_paddingTop(var466);
        flow210.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow210.set_isVertical(true);
        var466 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap105.tile.width * bitmap105.scaleX - flow209.horizontalSpacing);
        if (!hasAchievement106) {
            var11566 = Lang.t.get("???", null);
        } else {
            var11566 = Lang.getAchievementName(var11484);
        }
        var makeText210: Text = Assets.makeText(var11566, null, true, flow210);
        makeText210.maxWidthWanted = var466;
        makeText210.onResize();
        if (!hasAchievement106) {
            var11576 = Lang.t.get("???", null);
        } else {
            var11576 = Lang.getAchievementDesc(var11484);
        }
        var makeText211: Text = Assets.makeText(var11576, Text.COLORS.get("ST"), false, flow210);
        makeText211.maxWidthWanted = var466;
        makeText211.onResize();
        if (!hasAchievement106) {
            flow210.alpha = 0.5;
        }
        var var11587: EAchievement = EAchievement.FEAT_KILLWITH_BARREL;
        var hasAchievement107: Bool = Achievements.hasAchievement(var11587);
        var flow211: h2d.Flow = new h2d.Flow(this.fContent);
        flow211.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow211.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11587) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11606 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement107 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11606 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement107 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11606 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement107 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11606 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement107 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11606 = Assets.achievements.getTile(Std.string(var11587) + (hasAchievement107 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap106: h2d.Bitmap = new h2d.Bitmap(var11606, flow211);
        var var11639: Float = this.get_pixelScale() * 0.5;
        bitmap106.posChanged = true;
        bitmap106.scaleX = var11639;
        bitmap106.posChanged = true;
        bitmap106.scaleY = var11639;
        var flow212: h2d.Flow = new h2d.Flow(flow211);
        var var470: Int = Std.int(this.get_pixelScale() * 3.0);
        var470 = -var470;
        flow212.set_paddingTop(var470);
        flow212.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow212.set_isVertical(true);
        var470 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap106.tile.width * bitmap106.scaleX - flow211.horizontalSpacing);
        if (!hasAchievement107 && false) {
            var11670 = Lang.t.get("???", null);
        } else {
            var11670 = Lang.getAchievementName(var11587);
        }
        var makeText212: Text = Assets.makeText(var11670, null, true, flow212);
        makeText212.maxWidthWanted = var470;
        makeText212.onResize();
        if (!hasAchievement107 && false) {
            var11681 = Lang.t.get("???", null);
        } else {
            var11681 = Lang.getAchievementDesc(var11587);
        }
        var makeText213: Text = Assets.makeText(var11681, Text.COLORS.get("ST"), false, flow212);
        makeText213.maxWidthWanted = var470;
        makeText213.onResize();
        if (!hasAchievement107) {
            flow212.alpha = 0.5;
        }
        var var11692: EAchievement = EAchievement.FEAT_FINISHLEVEL_NOLAUNCHER;
        var hasAchievement108: Bool = Achievements.hasAchievement(var11692);
        var flow213: h2d.Flow = new h2d.Flow(this.fContent);
        flow213.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow213.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11692) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11711 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement108 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11711 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement108 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11711 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement108 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11711 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement108 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11711 = Assets.achievements.getTile(Std.string(var11692) + (hasAchievement108 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap107: h2d.Bitmap = new h2d.Bitmap(var11711, flow213);
        var var11744: Float = this.get_pixelScale() * 0.5;
        bitmap107.posChanged = true;
        bitmap107.scaleX = var11744;
        bitmap107.posChanged = true;
        bitmap107.scaleY = var11744;
        var flow214: h2d.Flow = new h2d.Flow(flow213);
        var var474: Int = Std.int(this.get_pixelScale() * 3.0);
        var474 = -var474;
        flow214.set_paddingTop(var474);
        flow214.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow214.set_isVertical(true);
        var474 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap107.tile.width * bitmap107.scaleX - flow213.horizontalSpacing);
        if (!hasAchievement108 && false) {
            var11775 = Lang.t.get("???", null);
        } else {
            var11775 = Lang.getAchievementName(var11692);
        }
        var makeText214: Text = Assets.makeText(var11775, null, true, flow214);
        makeText214.maxWidthWanted = var474;
        makeText214.onResize();
        if (!hasAchievement108 && false) {
            var11786 = Lang.t.get("???", null);
        } else {
            var11786 = Lang.getAchievementDesc(var11692);
        }
        var makeText215: Text = Assets.makeText(var11786, Text.COLORS.get("ST"), false, flow214);
        makeText215.maxWidthWanted = var474;
        makeText215.onResize();
        if (!hasAchievement108) {
            flow214.alpha = 0.5;
        }
        var var11797: EAchievement = EAchievement.FEAT_NECROMANT_REVIVE_3_MOBS;
        var hasAchievement109: Bool = Achievements.hasAchievement(var11797);
        var flow215: h2d.Flow = new h2d.Flow(this.fContent);
        flow215.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow215.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11797) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11816 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement109 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11816 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement109 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11816 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement109 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11816 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement109 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11816 = Assets.achievements.getTile(Std.string(var11797) + (hasAchievement109 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap108: h2d.Bitmap = new h2d.Bitmap(var11816, flow215);
        var var11849: Float = this.get_pixelScale() * 0.5;
        bitmap108.posChanged = true;
        bitmap108.scaleX = var11849;
        bitmap108.posChanged = true;
        bitmap108.scaleY = var11849;
        var flow216: h2d.Flow = new h2d.Flow(flow215);
        var var478: Int = Std.int(this.get_pixelScale() * 3.0);
        var478 = -var478;
        flow216.set_paddingTop(var478);
        flow216.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow216.set_isVertical(true);
        var478 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap108.tile.width * bitmap108.scaleX - flow215.horizontalSpacing);
        if (!hasAchievement109 && false) {
            var11880 = Lang.t.get("???", null);
        } else {
            var11880 = Lang.getAchievementName(var11797);
        }
        var makeText216: Text = Assets.makeText(var11880, null, true, flow216);
        makeText216.maxWidthWanted = var478;
        makeText216.onResize();
        if (!hasAchievement109 && false) {
            var11891 = Lang.t.get("???", null);
        } else {
            var11891 = Lang.getAchievementDesc(var11797);
        }
        var makeText217: Text = Assets.makeText(var11891, Text.COLORS.get("ST"), false, flow216);
        makeText217.maxWidthWanted = var478;
        makeText217.onResize();
        if (!hasAchievement109) {
            flow216.alpha = 0.5;
        }
        var var11902: EAchievement = EAchievement.FEAT_FLYINGSWORD_JEALOUSY;
        var hasAchievement110: Bool = Achievements.hasAchievement(var11902);
        var flow217: h2d.Flow = new h2d.Flow(this.fContent);
        flow217.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow217.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var11902) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var11921 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement110 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var11921 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement110 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var11921 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement110 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var11921 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement110 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var11921 = Assets.achievements.getTile(Std.string(var11902) + (hasAchievement110 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap109: h2d.Bitmap = new h2d.Bitmap(var11921, flow217);
        var var11954: Float = this.get_pixelScale() * 0.5;
        bitmap109.posChanged = true;
        bitmap109.scaleX = var11954;
        bitmap109.posChanged = true;
        bitmap109.scaleY = var11954;
        var flow218: h2d.Flow = new h2d.Flow(flow217);
        var var482: Int = Std.int(this.get_pixelScale() * 3.0);
        var482 = -var482;
        flow218.set_paddingTop(var482);
        flow218.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow218.set_isVertical(true);
        var482 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap109.tile.width * bitmap109.scaleX - flow217.horizontalSpacing);
        if (!hasAchievement110) {
            var11984 = Lang.t.get("???", null);
        } else {
            var11984 = Lang.getAchievementName(var11902);
        }
        var makeText218: Text = Assets.makeText(var11984, null, true, flow218);
        makeText218.maxWidthWanted = var482;
        makeText218.onResize();
        if (!hasAchievement110) {
            var11994 = Lang.t.get("???", null);
        } else {
            var11994 = Lang.getAchievementDesc(var11902);
        }
        var makeText219: Text = Assets.makeText(var11994, Text.COLORS.get("ST"), false, flow218);
        makeText219.maxWidthWanted = var482;
        makeText219.onResize();
        if (!hasAchievement110) {
            flow218.alpha = 0.5;
        }
        var var12005: EAchievement = EAchievement.FEAT_LIGHTNING_WATER_KILL;
        var hasAchievement111: Bool = Achievements.hasAchievement(var12005);
        var flow219: h2d.Flow = new h2d.Flow(this.fContent);
        flow219.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow219.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12005) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12024 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement111 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12024 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement111 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12024 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement111 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12024 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement111 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12024 = Assets.achievements.getTile(Std.string(var12005) + (hasAchievement111 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap110: h2d.Bitmap = new h2d.Bitmap(var12024, flow219);
        var var12057: Float = this.get_pixelScale() * 0.5;
        bitmap110.posChanged = true;
        bitmap110.scaleX = var12057;
        bitmap110.posChanged = true;
        bitmap110.scaleY = var12057;
        var flow220: h2d.Flow = new h2d.Flow(flow219);
        var var486: Int = Std.int(this.get_pixelScale() * 3.0);
        var486 = -var486;
        flow220.set_paddingTop(var486);
        flow220.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow220.set_isVertical(true);
        var486 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap110.tile.width * bitmap110.scaleX - flow219.horizontalSpacing);
        if (!hasAchievement111 && false) {
            var12088 = Lang.t.get("???", null);
        } else {
            var12088 = Lang.getAchievementName(var12005);
        }
        var makeText220: Text = Assets.makeText(var12088, null, true, flow220);
        makeText220.maxWidthWanted = var486;
        makeText220.onResize();
        if (!hasAchievement111 && false) {
            var12099 = Lang.t.get("???", null);
        } else {
            var12099 = Lang.getAchievementDesc(var12005);
        }
        var makeText221: Text = Assets.makeText(var12099, Text.COLORS.get("ST"), false, flow220);
        makeText221.maxWidthWanted = var486;
        makeText221.onResize();
        if (!hasAchievement111) {
            flow220.alpha = 0.5;
        }
        var var12110: EAchievement = EAchievement.FEAT_COMBO_SICKLES;
        var hasAchievement112: Bool = Achievements.hasAchievement(var12110);
        var flow221: h2d.Flow = new h2d.Flow(this.fContent);
        flow221.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow221.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12110) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12129 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement112 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12129 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement112 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12129 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement112 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12129 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement112 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12129 = Assets.achievements.getTile(Std.string(var12110) + (hasAchievement112 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap111: h2d.Bitmap = new h2d.Bitmap(var12129, flow221);
        var var12162: Float = this.get_pixelScale() * 0.5;
        bitmap111.posChanged = true;
        bitmap111.scaleX = var12162;
        bitmap111.posChanged = true;
        bitmap111.scaleY = var12162;
        var flow222: h2d.Flow = new h2d.Flow(flow221);
        var var490: Int = Std.int(this.get_pixelScale() * 3.0);
        var490 = -var490;
        flow222.set_paddingTop(var490);
        flow222.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow222.set_isVertical(true);
        var490 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap111.tile.width * bitmap111.scaleX - flow221.horizontalSpacing);
        if (!hasAchievement112 && false) {
            var12193 = Lang.t.get("???", null);
        } else {
            var12193 = Lang.getAchievementName(var12110);
        }
        var makeText222: Text = Assets.makeText(var12193, null, true, flow222);
        makeText222.maxWidthWanted = var490;
        makeText222.onResize();
        if (!hasAchievement112 && false) {
            var12204 = Lang.t.get("???", null);
        } else {
            var12204 = Lang.getAchievementDesc(var12110);
        }
        var makeText223: Text = Assets.makeText(var12204, Text.COLORS.get("ST"), false, flow222);
        makeText223.maxWidthWanted = var490;
        makeText223.onResize();
        if (!hasAchievement112) {
            flow222.alpha = 0.5;
        }
        var var12215: EAchievement = EAchievement.FEAT_PENDULO_TRAP_KILL;
        var hasAchievement113: Bool = Achievements.hasAchievement(var12215);
        var flow223: h2d.Flow = new h2d.Flow(this.fContent);
        flow223.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow223.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12215) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12234 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement113 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12234 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement113 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12234 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement113 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12234 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement113 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12234 = Assets.achievements.getTile(Std.string(var12215) + (hasAchievement113 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap112: h2d.Bitmap = new h2d.Bitmap(var12234, flow223);
        var var12267: Float = this.get_pixelScale() * 0.5;
        bitmap112.posChanged = true;
        bitmap112.scaleX = var12267;
        bitmap112.posChanged = true;
        bitmap112.scaleY = var12267;
        var flow224: h2d.Flow = new h2d.Flow(flow223);
        var var494: Int = Std.int(this.get_pixelScale() * 3.0);
        var494 = -var494;
        flow224.set_paddingTop(var494);
        flow224.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow224.set_isVertical(true);
        var494 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap112.tile.width * bitmap112.scaleX - flow223.horizontalSpacing);
        if (!hasAchievement113 && false) {
            var12298 = Lang.t.get("???", null);
        } else {
            var12298 = Lang.getAchievementName(var12215);
        }
        var makeText224: Text = Assets.makeText(var12298, null, true, flow224);
        makeText224.maxWidthWanted = var494;
        makeText224.onResize();
        if (!hasAchievement113 && false) {
            var12309 = Lang.t.get("???", null);
        } else {
            var12309 = Lang.getAchievementDesc(var12215);
        }
        var makeText225: Text = Assets.makeText(var12309, Text.COLORS.get("ST"), false, flow224);
        makeText225.maxWidthWanted = var494;
        makeText225.onResize();
        if (!hasAchievement113) {
            flow224.alpha = 0.5;
        }
        var var12320: EAchievement = EAchievement.FEAT_COSTUME_REQUIRED;
        var hasAchievement114: Bool = Achievements.hasAchievement(var12320);
        var flow225: h2d.Flow = new h2d.Flow(this.fContent);
        flow225.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow225.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12320) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12339 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement114 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12339 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement114 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12339 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement114 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12339 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement114 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12339 = Assets.achievements.getTile(Std.string(var12320) + (hasAchievement114 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap113: h2d.Bitmap = new h2d.Bitmap(var12339, flow225);
        var var12372: Float = this.get_pixelScale() * 0.5;
        bitmap113.posChanged = true;
        bitmap113.scaleX = var12372;
        bitmap113.posChanged = true;
        bitmap113.scaleY = var12372;
        var flow226: h2d.Flow = new h2d.Flow(flow225);
        var var498: Int = Std.int(this.get_pixelScale() * 3.0);
        var498 = -var498;
        flow226.set_paddingTop(var498);
        flow226.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow226.set_isVertical(true);
        var498 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap113.tile.width * bitmap113.scaleX - flow225.horizontalSpacing);
        if (!hasAchievement114) {
            var12402 = Lang.t.get("???", null);
        } else {
            var12402 = Lang.getAchievementName(var12320);
        }
        var makeText226: Text = Assets.makeText(var12402, null, true, flow226);
        makeText226.maxWidthWanted = var498;
        makeText226.onResize();
        if (!hasAchievement114) {
            var12412 = Lang.t.get("???", null);
        } else {
            var12412 = Lang.getAchievementDesc(var12320);
        }
        var makeText227: Text = Assets.makeText(var12412, Text.COLORS.get("ST"), false, flow226);
        makeText227.maxWidthWanted = var498;
        makeText227.onResize();
        if (!hasAchievement114) {
            flow226.alpha = 0.5;
        }
        var var12423: EAchievement = EAchievement.FEAT_SERVANT_COSTUME;
        var hasAchievement115: Bool = Achievements.hasAchievement(var12423);
        var flow227: h2d.Flow = new h2d.Flow(this.fContent);
        flow227.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow227.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12423) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12442 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement115 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12442 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement115 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12442 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement115 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12442 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement115 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12442 = Assets.achievements.getTile(Std.string(var12423) + (hasAchievement115 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap114: h2d.Bitmap = new h2d.Bitmap(var12442, flow227);
        var var12475: Float = this.get_pixelScale() * 0.5;
        bitmap114.posChanged = true;
        bitmap114.scaleX = var12475;
        bitmap114.posChanged = true;
        bitmap114.scaleY = var12475;
        var flow228: h2d.Flow = new h2d.Flow(flow227);
        var var502: Int = Std.int(this.get_pixelScale() * 3.0);
        var502 = -var502;
        flow228.set_paddingTop(var502);
        flow228.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow228.set_isVertical(true);
        var502 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap114.tile.width * bitmap114.scaleX - flow227.horizontalSpacing);
        if (!hasAchievement115 && false) {
            var12506 = Lang.t.get("???", null);
        } else {
            var12506 = Lang.getAchievementName(var12423);
        }
        var makeText228: Text = Assets.makeText(var12506, null, true, flow228);
        makeText228.maxWidthWanted = var502;
        makeText228.onResize();
        if (!hasAchievement115 && false) {
            var12517 = Lang.t.get("???", null);
        } else {
            var12517 = Lang.getAchievementDesc(var12423);
        }
        var makeText229: Text = Assets.makeText(var12517, Text.COLORS.get("ST"), false, flow228);
        makeText229.maxWidthWanted = var502;
        makeText229.onResize();
        if (!hasAchievement115) {
            flow228.alpha = 0.5;
        }
        var var12528: EAchievement = EAchievement.FEAT_TWO_PETS;
        var hasAchievement116: Bool = Achievements.hasAchievement(var12528);
        var flow229: h2d.Flow = new h2d.Flow(this.fContent);
        flow229.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow229.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12528) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12547 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement116 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12547 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement116 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12547 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement116 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12547 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement116 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12547 = Assets.achievements.getTile(Std.string(var12528) + (hasAchievement116 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap115: h2d.Bitmap = new h2d.Bitmap(var12547, flow229);
        var var12580: Float = this.get_pixelScale() * 0.5;
        bitmap115.posChanged = true;
        bitmap115.scaleX = var12580;
        bitmap115.posChanged = true;
        bitmap115.scaleY = var12580;
        var flow230: h2d.Flow = new h2d.Flow(flow229);
        var var506: Int = Std.int(this.get_pixelScale() * 3.0);
        var506 = -var506;
        flow230.set_paddingTop(var506);
        flow230.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow230.set_isVertical(true);
        var506 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap115.tile.width * bitmap115.scaleX - flow229.horizontalSpacing);
        if (!hasAchievement116 && false) {
            var12611 = Lang.t.get("???", null);
        } else {
            var12611 = Lang.getAchievementName(var12528);
        }
        var makeText230: Text = Assets.makeText(var12611, null, true, flow230);
        makeText230.maxWidthWanted = var506;
        makeText230.onResize();
        if (!hasAchievement116 && false) {
            var12622 = Lang.t.get("???", null);
        } else {
            var12622 = Lang.getAchievementDesc(var12528);
        }
        var makeText231: Text = Assets.makeText(var12622, Text.COLORS.get("ST"), false, flow230);
        makeText231.maxWidthWanted = var506;
        makeText231.onResize();
        if (!hasAchievement116) {
            flow230.alpha = 0.5;
        }
        var var12633: EAchievement = EAchievement.FEAT_STAPHY_EVOLVE;
        var hasAchievement117: Bool = Achievements.hasAchievement(var12633);
        var flow231: h2d.Flow = new h2d.Flow(this.fContent);
        flow231.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow231.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12633) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12652 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement117 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12652 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement117 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12652 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement117 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12652 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement117 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12652 = Assets.achievements.getTile(Std.string(var12633) + (hasAchievement117 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap116: h2d.Bitmap = new h2d.Bitmap(var12652, flow231);
        var var12685: Float = this.get_pixelScale() * 0.5;
        bitmap116.posChanged = true;
        bitmap116.scaleX = var12685;
        bitmap116.posChanged = true;
        bitmap116.scaleY = var12685;
        var flow232: h2d.Flow = new h2d.Flow(flow231);
        var var510: Int = Std.int(this.get_pixelScale() * 3.0);
        var510 = -var510;
        flow232.set_paddingTop(var510);
        flow232.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow232.set_isVertical(true);
        var510 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap116.tile.width * bitmap116.scaleX - flow231.horizontalSpacing);
        if (!hasAchievement117 && false) {
            var12716 = Lang.t.get("???", null);
        } else {
            var12716 = Lang.getAchievementName(var12633);
        }
        var makeText232: Text = Assets.makeText(var12716, null, true, flow232);
        makeText232.maxWidthWanted = var510;
        makeText232.onResize();
        if (!hasAchievement117 && false) {
            var12727 = Lang.t.get("???", null);
        } else {
            var12727 = Lang.getAchievementDesc(var12633);
        }
        var makeText233: Text = Assets.makeText(var12727, Text.COLORS.get("ST"), false, flow232);
        makeText233.maxWidthWanted = var510;
        makeText233.onResize();
        if (!hasAchievement117) {
            flow232.alpha = 0.5;
        }
        var var12738: EAchievement = EAchievement.FEAT_STAPHY_KILL_STAPHY;
        var hasAchievement118: Bool = Achievements.hasAchievement(var12738);
        var flow233: h2d.Flow = new h2d.Flow(this.fContent);
        flow233.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow233.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12738) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12757 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement118 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12757 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement118 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12757 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement118 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12757 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement118 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12757 = Assets.achievements.getTile(Std.string(var12738) + (hasAchievement118 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap117: h2d.Bitmap = new h2d.Bitmap(var12757, flow233);
        var var12790: Float = this.get_pixelScale() * 0.5;
        bitmap117.posChanged = true;
        bitmap117.scaleX = var12790;
        bitmap117.posChanged = true;
        bitmap117.scaleY = var12790;
        var flow234: h2d.Flow = new h2d.Flow(flow233);
        var var514: Int = Std.int(this.get_pixelScale() * 3.0);
        var514 = -var514;
        flow234.set_paddingTop(var514);
        flow234.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow234.set_isVertical(true);
        var514 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap117.tile.width * bitmap117.scaleX - flow233.horizontalSpacing);
        if (!hasAchievement118 && false) {
            var12821 = Lang.t.get("???", null);
        } else {
            var12821 = Lang.getAchievementName(var12738);
        }
        var makeText234: Text = Assets.makeText(var12821, null, true, flow234);
        makeText234.maxWidthWanted = var514;
        makeText234.onResize();
        if (!hasAchievement118 && false) {
            var12832 = Lang.t.get("???", null);
        } else {
            var12832 = Lang.getAchievementDesc(var12738);
        }
        var makeText235: Text = Assets.makeText(var12832, Text.COLORS.get("ST"), false, flow234);
        makeText235.maxWidthWanted = var514;
        makeText235.onResize();
        if (!hasAchievement118) {
            flow234.alpha = 0.5;
        }
        var var12843: EAchievement = EAchievement.FEAT_KILL_PIRATE_CANNON;
        var hasAchievement119: Bool = Achievements.hasAchievement(var12843);
        var flow235: h2d.Flow = new h2d.Flow(this.fContent);
        flow235.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow235.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12843) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12862 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement119 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12862 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement119 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12862 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement119 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12862 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement119 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12862 = Assets.achievements.getTile(Std.string(var12843) + (hasAchievement119 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap118: h2d.Bitmap = new h2d.Bitmap(var12862, flow235);
        var var12895: Float = this.get_pixelScale() * 0.5;
        bitmap118.posChanged = true;
        bitmap118.scaleX = var12895;
        bitmap118.posChanged = true;
        bitmap118.scaleY = var12895;
        var flow236: h2d.Flow = new h2d.Flow(flow235);
        var var518: Int = Std.int(this.get_pixelScale() * 3.0);
        var518 = -var518;
        flow236.set_paddingTop(var518);
        flow236.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow236.set_isVertical(true);
        var518 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap118.tile.width * bitmap118.scaleX - flow235.horizontalSpacing);
        if (!hasAchievement119 && false) {
            var12926 = Lang.t.get("???", null);
        } else {
            var12926 = Lang.getAchievementName(var12843);
        }
        var makeText236: Text = Assets.makeText(var12926, null, true, flow236);
        makeText236.maxWidthWanted = var518;
        makeText236.onResize();
        if (!hasAchievement119 && false) {
            var12937 = Lang.t.get("???", null);
        } else {
            var12937 = Lang.getAchievementDesc(var12843);
        }
        var makeText237: Text = Assets.makeText(var12937, Text.COLORS.get("ST"), false, flow236);
        makeText237.maxWidthWanted = var518;
        makeText237.onResize();
        if (!hasAchievement119) {
            flow236.alpha = 0.5;
        }
        var var12948: EAchievement = EAchievement.FEAT_WRECKINGBALL_STRIKE;
        var hasAchievement120: Bool = Achievements.hasAchievement(var12948);
        var flow237: h2d.Flow = new h2d.Flow(this.fContent);
        flow237.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow237.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var12948) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var12967 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement120 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var12967 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement120 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var12967 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement120 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var12967 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement120 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var12967 = Assets.achievements.getTile(Std.string(var12948) + (hasAchievement120 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap119: h2d.Bitmap = new h2d.Bitmap(var12967, flow237);
        var var13000: Float = this.get_pixelScale() * 0.5;
        bitmap119.posChanged = true;
        bitmap119.scaleX = var13000;
        bitmap119.posChanged = true;
        bitmap119.scaleY = var13000;
        var flow238: h2d.Flow = new h2d.Flow(flow237);
        var var522: Int = Std.int(this.get_pixelScale() * 3.0);
        var522 = -var522;
        flow238.set_paddingTop(var522);
        flow238.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow238.set_isVertical(true);
        var522 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap119.tile.width * bitmap119.scaleX - flow237.horizontalSpacing);
        if (!hasAchievement120 && false) {
            var13031 = Lang.t.get("???", null);
        } else {
            var13031 = Lang.getAchievementName(var12948);
        }
        var makeText238: Text = Assets.makeText(var13031, null, true, flow238);
        makeText238.maxWidthWanted = var522;
        makeText238.onResize();
        if (!hasAchievement120 && false) {
            var13042 = Lang.t.get("???", null);
        } else {
            var13042 = Lang.getAchievementDesc(var12948);
        }
        var makeText239: Text = Assets.makeText(var13042, Text.COLORS.get("ST"), false, flow238);
        makeText239.maxWidthWanted = var522;
        makeText239.onResize();
        if (!hasAchievement120) {
            flow238.alpha = 0.5;
        }
        var var13053: EAchievement = EAchievement.FEAT_HANDHOOK_SPIKES;
        var hasAchievement121: Bool = Achievements.hasAchievement(var13053);
        var flow239: h2d.Flow = new h2d.Flow(this.fContent);
        flow239.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow239.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var13053) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var13072 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement121 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var13072 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement121 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var13072 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement121 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var13072 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement121 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var13072 = Assets.achievements.getTile(Std.string(var13053) + (hasAchievement121 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap120: h2d.Bitmap = new h2d.Bitmap(var13072, flow239);
        var var13105: Float = this.get_pixelScale() * 0.5;
        bitmap120.posChanged = true;
        bitmap120.scaleX = var13105;
        bitmap120.posChanged = true;
        bitmap120.scaleY = var13105;
        var flow240: h2d.Flow = new h2d.Flow(flow239);
        var var526: Int = Std.int(this.get_pixelScale() * 3.0);
        var526 = -var526;
        flow240.set_paddingTop(var526);
        flow240.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow240.set_isVertical(true);
        var526 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap120.tile.width * bitmap120.scaleX - flow239.horizontalSpacing);
        if (!hasAchievement121 && false) {
            var13136 = Lang.t.get("???", null);
        } else {
            var13136 = Lang.getAchievementName(var13053);
        }
        var makeText240: Text = Assets.makeText(var13136, null, true, flow240);
        makeText240.maxWidthWanted = var526;
        makeText240.onResize();
        if (!hasAchievement121 && false) {
            var13147 = Lang.t.get("???", null);
        } else {
            var13147 = Lang.getAchievementDesc(var13053);
        }
        var makeText241: Text = Assets.makeText(var13147, Text.COLORS.get("ST"), false, flow240);
        makeText241.maxWidthWanted = var526;
        makeText241.onResize();
        if (!hasAchievement121) {
            flow240.alpha = 0.5;
        }
        var var13158: EAchievement = EAchievement.FEAT_SHARK_WATER;
        var hasAchievement122: Bool = Achievements.hasAchievement(var13158);
        var flow241: h2d.Flow = new h2d.Flow(this.fContent);
        flow241.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow241.set_verticalAlign(h2d.FlowAlign.Middle);
        switch (var13158) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                var13177 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement122 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                var13177 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement122 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                var13177 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement122 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                var13177 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement122 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                var13177 = Assets.achievements.getTile(Std.string(var13158) + (hasAchievement122 ? "" : "Off"), 0, (null : libs.heaps.slib.TileFlipMode));
        }
        var bitmap121: h2d.Bitmap = new h2d.Bitmap(var13177, flow241);
        var var13210: Float = this.get_pixelScale() * 0.5;
        bitmap121.posChanged = true;
        bitmap121.scaleX = var13210;
        bitmap121.posChanged = true;
        bitmap121.scaleY = var13210;
        var flow242: h2d.Flow = new h2d.Flow(flow241);
        flow242.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow242.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow242.set_isVertical(true);
        var var13246: Int = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap121.tile.width * bitmap121.scaleX - flow241.horizontalSpacing);
        if (!hasAchievement122 && false) {
            var13252 = Lang.t.get("???", null);
        } else {
            var13252 = Lang.getAchievementName(var13158);
        }
        var makeText242: Text = Assets.makeText(var13252, null, true, flow242);
        makeText242.maxWidthWanted = var13246;
        makeText242.onResize();
        if (!hasAchievement122 && false) {
            var13263 = Lang.t.get("???", null);
        } else {
            var13263 = Lang.getAchievementDesc(var13158);
        }
        var makeText243: Text = Assets.makeText(var13263, Text.COLORS.get("ST"), false, flow242);
        makeText243.maxWidthWanted = var13246;
        makeText243.onResize();
        if (!hasAchievement122) {
            flow242.alpha = 0.5;
        }
    }

    public function select(id: Int): Void {
        if (id == this.stats.length) {
            id = 0;
        }
        if (id < 0) {
            id = this.stats.length - 1;
        }
        if (id != this.curStatId) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.curStatId = id;
        var fContent2: h2d.Flow = this.fContent;
        fContent2.posChanged = true;
        fContent2.y = 0.0;
        this.fStats.reflow();
        this.updateCursor(id);
        this.gt.alpha = 0.0;
        var var43: Float = this.fContent.y + this.fContent.get_outerHeight();
        this.gb.alpha = (this.contentMask.height < var43 ? 1.0 : 0.0);
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.fContent.get_outerHeight() > this.contentMask.height));
        var sliderScroller2: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var var25: Float = boxScroller2.hei + Std.int(boxScroller2.padV * boxScroller2.get_pixelScale()) * 2;
        var var71: Float = this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height);
        sliderScroller2.posChanged = true;
        sliderScroller2.y = boxScrollerY + var25 * -var71;
    }

    public function updateCursor(id: Int): Void {
        var xCursor: Float = this.selection.parent.globalToLocal(this.stats[id].localToGlobal(null)).x - Std.int(this.get_pixelScale() * 5.0);
        var y2: Float = this.selection.parent.globalToLocal(this.stats[id].localToGlobal(null)).y;
        var var37: Text = this.stats[id];
        var yCursor: Float = y2 + (Std.int(var37.get_textHeight() * var37.scaleY) >> 1);
        var selection2: HSprite = this.selection;
        selection2.posChanged = true;
        selection2.x = xCursor;
        selection2.posChanged = true;
        selection2.y = yCursor;
    }

    public function moveRightPanel(down: Bool): Void {
        var parent3: tool.Controller;
        var var102: Int;
        var var109: Bool;
        var var113: Int;
        var var39: Bool;
        var var125: Int;
        var var41: Bool;
        var var100: Float;
        var parent2: tool.Controller;
        var var165: Int;
        var var175: Bool;
        var var179: Int;
        var var43: Bool;
        var var191: Int;
        var var45: Bool;
        var var229: Float;
        var parent4: tool.Controller;
        var parentGc: GamePad;
        var var240: Float;
        var var241: Float;
        var var245: Int;
        var device2: hxd.Pad;
        var var254: Float;
        var var259: Float;
        var var260: Float;
        var controller3: tool.Controller.ControllerAccess;
        var var270: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var parent5: tool.Controller;
        var var292: Int;
        var var302: Bool;
        var var306: Int;
        var var316: Bool;
        var var320: Int;
        var var330: Bool;
        var var288: Float;
        var parent6: tool.Controller;
        var var362: Int;
        var var372: Bool;
        var var376: Int;
        var var385: Bool;
        var var389: Int;
        var var399: Bool;
        var var430: Float;
        var parent7: tool.Controller;
        var parentGc2: GamePad;
        var var441: Float;
        var var442: Float;
        var var449: Int;
        var device3: hxd.Pad;
        var var459: Float;
        var var464: Float;
        var var466: Float;
        var var474: Float;
        var parent8: tool.Controller;
        var var516: Int;
        var var526: Bool;
        var var530: Int;
        var var540: Bool;
        var var544: Int;
        var var554: Bool;
        var var511: Float;
        var parent9: tool.Controller;
        var var586: Int;
        var var596: Bool;
        var var600: Int;
        var var610: Bool;
        var var614: Int;
        var var624: Bool;
        var var655: Float;
        var parent10: tool.Controller;
        var parentGc3: GamePad;
        var var666: Float;
        var var667: Float;
        var var675: Int;
        var device4: hxd.Pad;
        var var686: Float;
        var var691: Float;
        var var694: Float;
        var controller5: tool.Controller.ControllerAccess;
        var var705: Int;
        var cameraSticks4: Array<Int>;
        var rightDeadZone5: Null<Float>;
        var parent11: tool.Controller;
        var var729: Int;
        var var739: Bool;
        var var743: Int;
        var var753: Bool;
        var var757: Int;
        var var767: Bool;
        var var724: Float;
        var parent12: tool.Controller;
        var var799: Int;
        var var809: Bool;
        var var813: Int;
        var var823: Bool;
        var var827: Int;
        var var837: Bool;
        var var868: Float;
        var parent13: tool.Controller;
        var parentGc4: GamePad;
        var var879: Float;
        var var880: Float;
        var var888: Int;
        var device5: hxd.Pad;
        var var899: Float;
        var var904: Float;
        var var907: Float;
        var var914: Float;
        var var972: (Void -> Float);
        var var65: ((Float) -> Void);
        if (this.fContent.get_outerHeight() < this.contentMask.height) {
            return;
        }
        var sliderScroller2: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var var14: Float = boxScroller2.hei + Std.int(boxScroller2.padV * boxScroller2.get_pixelScale()) * 2;
        var var80: Float = this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height);
        sliderScroller2.posChanged = true;
        sliderScroller2.y = boxScrollerY + var14 * -var80;
        if (down) {
            var fContent2: h2d.Flow = this.fContent;
            var y2: Float = fContent2.y;
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var87: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks: Array<Int> = controller2.getCameraSticks(true);
            var rightDeadZone2: Null<Float> = controller2.rightDeadZone;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent3 = controller2.parent;
                var102 = parent3.get_bindings().primary[31];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var102 >= 0) {
                    var109 = hxd.Key.isDown(var102);
                } else {
                    var109 = false;
                }
                if (!var109) {
                    var113 = parent3.get_bindings().secondary[31];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var113 >= 0) {
                        var39 = hxd.Key.isDown(var113);
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = true;
                }
                if (!var39) {
                    var125 = parent3.get_bindings().third[31];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var125 >= 0) {
                        var41 = hxd.Key.isDown(var125);
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = true;
                }
                if (!(!var41 && !parent3.padIsDown(parent3.get_bindings().padA[31]) && !parent3.padIsDown(parent3.get_bindings().padB[31])) || parent3.padIsDown(parent3.get_bindings().padC[31])) {
                    var100 = -1.0 * var87;
                } else {
                    parent2 = controller2.parent;
                    var165 = parent2.get_bindings().primary[29];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var165 >= 0) {
                        var175 = hxd.Key.isDown(var165);
                    } else {
                        var175 = false;
                    }
                    if (!var175) {
                        var179 = parent2.get_bindings().secondary[29];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var179 >= 0) {
                            var43 = hxd.Key.isDown(var179);
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = true;
                    }
                    if (!var43) {
                        var191 = parent2.get_bindings().third[29];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var191 >= 0) {
                            var45 = hxd.Key.isDown(var191);
                        } else {
                            var45 = false;
                        }
                    } else {
                        var45 = true;
                    }
                    if (!(!var45 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                        var100 = 1.0 * var87;
                    } else {
                        if (controller2.parent.gc == null) {
                            var100 = 0.0;
                        } else {
                            var229 = 0.0;
                            for (var233 in cameraSticks) {
                                parent4 = controller2.parent;
                                parentGc = controller2.parent.gc;
                                if (rightDeadZone2 == null) {
                                    var240 = -1.0;
                                } else {
                                    var241 = cast(rightDeadZone2, Float);
                                    var240 = (var241 < 0.0 ? 0.0 : (var241 > 1.0 ? 1.0 : var241));
                                }
                                if (parentGc.device != null) {
                                    var245 = GamePad.MAPPING[var233];
                                    if (var245 > -1 && var245 < parentGc.device.values.length) {
                                        device2 = parentGc.device;
                                        var254 = parentGc.device.values[var245];
                                    } else {
                                        var254 = 0.0;
                                    }
                                    if (var240 < 0.0) {
                                        var259 = parentGc.deadZone;
                                    } else {
                                        var259 = var240;
                                    }
                                    var260 = (-var259 < var254 && var254 < var259 ? 0.0 : var254);
                                } else {
                                    var260 = 0.0;
                                }
                                var229 += var260;
                            }
                            var100 = var229 * var87;
                        }
                    }
                }
            } else {
                var100 = 0.0;
            }
            if (var100 != 0.0) {
                controller3 = this.controller;
                var270 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller3.getCameraSticks(true);
                rightDeadZone3 = controller3.rightDeadZone;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent5 = controller3.parent;
                    var292 = parent5.get_bindings().primary[31];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var292 >= 0) {
                        var302 = hxd.Key.isDown(var292);
                    } else {
                        var302 = false;
                    }
                    if (!var302) {
                        var306 = parent5.get_bindings().secondary[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var306 >= 0) {
                            var316 = hxd.Key.isDown(var306);
                        } else {
                            var316 = false;
                        }
                    } else {
                        var316 = true;
                    }
                    if (!var316) {
                        var320 = parent5.get_bindings().third[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var320 >= 0) {
                            var330 = hxd.Key.isDown(var320);
                        } else {
                            var330 = false;
                        }
                    } else {
                        var330 = true;
                    }
                    if (!(!var330 && !parent5.padIsDown(parent5.get_bindings().padA[31]) && !parent5.padIsDown(parent5.get_bindings().padB[31])) || parent5.padIsDown(parent5.get_bindings().padC[31])) {
                        var288 = -1.0 * var270;
                    } else {
                        parent6 = controller3.parent;
                        var362 = parent6.get_bindings().primary[29];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var362 >= 0) {
                            var372 = hxd.Key.isDown(var362);
                        } else {
                            var372 = false;
                        }
                        if (!var372) {
                            var376 = parent6.get_bindings().secondary[29];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var376 >= 0) {
                                var385 = hxd.Key.isDown(var376);
                            } else {
                                var385 = false;
                            }
                        } else {
                            var385 = true;
                        }
                        if (!var385) {
                            var389 = parent6.get_bindings().third[29];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var389 >= 0) {
                                var399 = hxd.Key.isDown(var389);
                            } else {
                                var399 = false;
                            }
                        } else {
                            var399 = true;
                        }
                        if (!(!var399 && !parent6.padIsDown(parent6.get_bindings().padA[29]) && !parent6.padIsDown(parent6.get_bindings().padB[29])) || parent6.padIsDown(parent6.get_bindings().padC[29])) {
                            var288 = 1.0 * var270;
                        } else {
                            if (controller3.parent.gc == null) {
                                var288 = 0.0;
                            } else {
                                var430 = 0.0;
                                for (var434 in cameraSticks2) {
                                    parent7 = controller3.parent;
                                    parentGc2 = controller3.parent.gc;
                                    if (rightDeadZone3 == null) {
                                        var441 = -1.0;
                                    } else {
                                        var442 = cast(rightDeadZone3, Float);
                                        var441 = (var442 < 0.0 ? 0.0 : (var442 > 1.0 ? 1.0 : var442));
                                    }
                                    if (parentGc2.device != null) {
                                        var449 = GamePad.MAPPING[var434];
                                        if (var449 > -1 && var449 < parentGc2.device.values.length) {
                                            device3 = parentGc2.device;
                                            var459 = parentGc2.device.values[var449];
                                        } else {
                                            var459 = 0.0;
                                        }
                                        if (var441 < 0.0) {
                                            var464 = parentGc2.deadZone;
                                        } else {
                                            var464 = var441;
                                        }
                                        var466 = (-var464 < var459 && var459 < var464 ? 0.0 : var459);
                                    } else {
                                        var466 = 0.0;
                                    }
                                    var430 += var466;
                                }
                                var288 = var430 * var270;
                            }
                        }
                    }
                } else {
                    var288 = 0.0;
                }
                var474 = -var288 * 5.0;
            } else {
                var474 = 5.0;
            }
            var var483: Float = y2 - Std.int(this.get_pixelScale() * var474) * this.tmod;
            fContent2.posChanged = true;
            fContent2.y = var483;
        } else {
            var fContent3: h2d.Flow = this.fContent;
            var y3: Float = fContent3.y;
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var492: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller4.getCameraSticks(true);
            var rightDeadZone4: Null<Float> = controller4.rightDeadZone;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent8 = controller4.parent;
                var516 = parent8.get_bindings().primary[31];
                if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var516 >= 0) {
                    var526 = hxd.Key.isDown(var516);
                } else {
                    var526 = false;
                }
                if (!var526) {
                    var530 = parent8.get_bindings().secondary[31];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var530 >= 0) {
                        var540 = hxd.Key.isDown(var530);
                    } else {
                        var540 = false;
                    }
                } else {
                    var540 = true;
                }
                if (!var540) {
                    var544 = parent8.get_bindings().third[31];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var544 >= 0) {
                        var554 = hxd.Key.isDown(var544);
                    } else {
                        var554 = false;
                    }
                } else {
                    var554 = true;
                }
                if (!(!var554 && !parent8.padIsDown(parent8.get_bindings().padA[31]) && !parent8.padIsDown(parent8.get_bindings().padB[31])) || parent8.padIsDown(parent8.get_bindings().padC[31])) {
                    var511 = -1.0 * var492;
                } else {
                    parent9 = controller4.parent;
                    var586 = parent9.get_bindings().primary[29];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var586 >= 0) {
                        var596 = hxd.Key.isDown(var586);
                    } else {
                        var596 = false;
                    }
                    if (!var596) {
                        var600 = parent9.get_bindings().secondary[29];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var600 >= 0) {
                            var610 = hxd.Key.isDown(var600);
                        } else {
                            var610 = false;
                        }
                    } else {
                        var610 = true;
                    }
                    if (!var610) {
                        var614 = parent9.get_bindings().third[29];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var614 >= 0) {
                            var624 = hxd.Key.isDown(var614);
                        } else {
                            var624 = false;
                        }
                    } else {
                        var624 = true;
                    }
                    if (!(!var624 && !parent9.padIsDown(parent9.get_bindings().padA[29]) && !parent9.padIsDown(parent9.get_bindings().padB[29])) || parent9.padIsDown(parent9.get_bindings().padC[29])) {
                        var511 = 1.0 * var492;
                    } else {
                        if (controller4.parent.gc == null) {
                            var511 = 0.0;
                        } else {
                            var655 = 0.0;
                            for (var659 in cameraSticks3) {
                                parent10 = controller4.parent;
                                parentGc3 = controller4.parent.gc;
                                if (rightDeadZone4 == null) {
                                    var666 = -1.0;
                                } else {
                                    var667 = cast(rightDeadZone4, Float);
                                    var666 = (var667 < 0.0 ? 0.0 : (var667 > 1.0 ? 1.0 : var667));
                                }
                                if (parentGc3.device != null) {
                                    var675 = GamePad.MAPPING[var659];
                                    if (var675 > -1 && var675 < parentGc3.device.values.length) {
                                        device4 = parentGc3.device;
                                        var686 = parentGc3.device.values[var675];
                                    } else {
                                        var686 = 0.0;
                                    }
                                    if (var666 < 0.0) {
                                        var691 = parentGc3.deadZone;
                                    } else {
                                        var691 = var666;
                                    }
                                    var694 = (-var691 < var686 && var686 < var691 ? 0.0 : var686);
                                } else {
                                    var694 = 0.0;
                                }
                                var655 += var694;
                            }
                            var511 = var655 * var492;
                        }
                    }
                }
            } else {
                var511 = 0.0;
            }
            if (var511 != 0.0) {
                controller5 = this.controller;
                var705 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks4 = controller5.getCameraSticks(true);
                rightDeadZone5 = controller5.rightDeadZone;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    parent11 = controller5.parent;
                    var729 = parent11.get_bindings().primary[31];
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var729 >= 0) {
                        var739 = hxd.Key.isDown(var729);
                    } else {
                        var739 = false;
                    }
                    if (!var739) {
                        var743 = parent11.get_bindings().secondary[31];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var743 >= 0) {
                            var753 = hxd.Key.isDown(var743);
                        } else {
                            var753 = false;
                        }
                    } else {
                        var753 = true;
                    }
                    if (!var753) {
                        var757 = parent11.get_bindings().third[31];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var757 >= 0) {
                            var767 = hxd.Key.isDown(var757);
                        } else {
                            var767 = false;
                        }
                    } else {
                        var767 = true;
                    }
                    if (!(!var767 && !parent11.padIsDown(parent11.get_bindings().padA[31]) && !parent11.padIsDown(parent11.get_bindings().padB[31])) || parent11.padIsDown(parent11.get_bindings().padC[31])) {
                        var724 = -1.0 * var705;
                    } else {
                        parent12 = controller5.parent;
                        var799 = parent12.get_bindings().primary[29];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var799 >= 0) {
                            var809 = hxd.Key.isDown(var799);
                        } else {
                            var809 = false;
                        }
                        if (!var809) {
                            var813 = parent12.get_bindings().secondary[29];
                            if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var813 >= 0) {
                                var823 = hxd.Key.isDown(var813);
                            } else {
                                var823 = false;
                            }
                        } else {
                            var823 = true;
                        }
                        if (!var823) {
                            var827 = parent12.get_bindings().third[29];
                            if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var827 >= 0) {
                                var837 = hxd.Key.isDown(var827);
                            } else {
                                var837 = false;
                            }
                        } else {
                            var837 = true;
                        }
                        if (!(!var837 && !parent12.padIsDown(parent12.get_bindings().padA[29]) && !parent12.padIsDown(parent12.get_bindings().padB[29])) || parent12.padIsDown(parent12.get_bindings().padC[29])) {
                            var724 = 1.0 * var705;
                        } else {
                            if (controller5.parent.gc == null) {
                                var724 = 0.0;
                            } else {
                                var868 = 0.0;
                                for (var872 in cameraSticks4) {
                                    parent13 = controller5.parent;
                                    parentGc4 = controller5.parent.gc;
                                    if (rightDeadZone5 == null) {
                                        var879 = -1.0;
                                    } else {
                                        var880 = cast(rightDeadZone5, Float);
                                        var879 = (var880 < 0.0 ? 0.0 : (var880 > 1.0 ? 1.0 : var880));
                                    }
                                    if (parentGc4.device != null) {
                                        var888 = GamePad.MAPPING[var872];
                                        if (var888 > -1 && var888 < parentGc4.device.values.length) {
                                            device5 = parentGc4.device;
                                            var899 = parentGc4.device.values[var888];
                                        } else {
                                            var899 = 0.0;
                                        }
                                        if (var879 < 0.0) {
                                            var904 = parentGc4.deadZone;
                                        } else {
                                            var904 = var879;
                                        }
                                        var907 = (-var904 < var899 && var899 < var904 ? 0.0 : var899);
                                    } else {
                                        var907 = 0.0;
                                    }
                                    var868 += var907;
                                }
                                var724 = var868 * var705;
                            }
                        }
                    }
                } else {
                    var724 = 0.0;
                }
                var914 = var724 * 5.0;
            } else {
                var914 = 5.0;
            }
            var var923: Float = y3 + Std.int(this.get_pixelScale() * var914) * this.tmod;
            fContent3.posChanged = true;
            fContent3.y = var923;
        }
        var fContentY: Float = this.fContent.y;
        if (fContentY > 0.0) {
            var fContent4: h2d.Flow = this.fContent;
            fContent4.posChanged = true;
            fContent4.y = 0.0;
        }
        var var936: Float = this.fContent.y + this.fContent.get_outerHeight();
        if (var936 < this.contentMask.height) {
            var fContent5: h2d.Flow = this.fContent;
            var contentMaskHeight: Int = this.contentMask.height;
            var outerHeight: Int = this.fContent.get_outerHeight();
            fContent5.posChanged = true;
            fContent5.y = contentMaskHeight - outerHeight;
        }
        this.gt.alpha = (this.fContent.y < 0.0 ? 1.0 : 0.0);
        var var957: Float = this.fContent.y + this.fContent.get_outerHeight();
        this.gb.alpha = (this.contentMask.height < var957 ? 1.0 : 0.0);
        var tw2: Tweenie = this.tw;
        var boxScrollerY2: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var hei2: Int = boxScroller3.hei;
        var var971: Float = boxScroller3.padV * boxScroller3.get_pixelScale();
        var var63: (Void -> Dynamic) = () -> this.sliderScroller.y;
        if (var63 == null) {
            var972 = null;
        } else {
            var972 = () -> cast(var63(), Float);
        }
        var var64: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.posChanged = true;
        arg0SliderScroller.y = cast(_setV, Float);
    };
        var65 = var64;
        var _tween: Tween = Tweenie.inlineL357(tw2, var972, var65, null, boxScrollerY2 + (hei2 + Std.int(var971) * 2) * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height)), 200.0);
    }

    public override function onResize(): Void {
        var var25: h2d.col.IPoint;
        var var142: Int;
        super.onResize();
        this.fStats.reflow();
        var var6: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = var6;
        this.title.onResize();
        var line2: HSprite = this.line;
        var fStatsMinWidth: Null<Int> = this.fStats.minWidth;
        var var51: Float = this.get_pixelScale() * 12.0;
        var var52: Int = cast(fStatsMinWidth, Int) - Std.int(var51);
        var line3: HSprite = this.line;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var25 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var25.x = -Std.int(line3.pivot.coordX + realX2);
                var25.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var25.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var25.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var25 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var25.x = -Std.int(line3.pivot.coordX);
                var25.y = -Std.int(line3.pivot.coordY);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var25.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var25.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var25.x;
        line3.rawTile.dy = var25.y;
        line2.posChanged = true;
        line2.scaleX = var52 / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale;
        this.fb.reflow();
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var142 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var142 = hxd.Window.getInstance().get_width();
        }
        var fbBox: UIBox = this.fb.box;
        var var155: Float = Std.int(var142 - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var var160: Int = Std.int(this.get_pixelScale() * 20.0);
        fb2.posChanged = true;
        fb2.x = var155;
        fb2.posChanged = true;
        fb2.y = var160;
        var interactive2: h2d.Interactive = this.interactive;
        var contentMaskWidth: Int = this.contentMask.width;
        interactive2.width = contentMaskWidth;
        var interactive3: h2d.Interactive = this.interactive;
        var contentMaskHeight: Int = this.contentMask.height;
        interactive3.height = contentMaskHeight;
        var selection2: HSprite = this.selection;
        var pixelScale2: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale2;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale2;
        this.select(this.curStatId);
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.contentMask.height * 0.9);
        var boxScroller2: UIBox = this.boxScroller;
        var contentMaskWidth2: Int = this.contentMask.width;
        var boxScroller3: UIBox = this.boxScroller;
        var var203: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 1.5;
        var var204: Float = contentMaskWidth2 - var203;
        boxScroller2.posChanged = true;
        boxScroller2.x = var204;
        boxScroller2.posChanged = true;
        boxScroller2.y = this.contentMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale3: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale3;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale3;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var var234: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var234;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.show(null);
        }
    }

    public override function update(): Void {
        var controller5: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var127: Int;
        var var135: Bool;
        var var139: Int;
        var var21: Bool;
        var var151: Int;
        var var23: Bool;
        var var161: Bool;
        var var181: Bool;
        var var186: Bool;
        var controller6: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var228: Int;
        var var238: Bool;
        var var242: Int;
        var var252: Bool;
        var var256: Int;
        var var26: Bool;
        var var266: Bool;
        var cd2: Cooldown;
        var var300: Float;
        var var31: CdInst;
        var var320: CdInst;
        var cd3: Cooldown;
        var var345: Float;
        var var348: CdInst;
        var var369: CdInst;
        var controller7: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var428: Int;
        var var438: Bool;
        var var442: Int;
        var var452: Bool;
        var var456: Int;
        var var466: Bool;
        var var467: Bool;
        var var487: Bool;
        var var494: Bool;
        var controller8: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var536: Int;
        var var546: Bool;
        var var550: Int;
        var var560: Bool;
        var var564: Int;
        var var36: Bool;
        var var574: Bool;
        var cd4: Cooldown;
        var var612: Float;
        var var615: CdInst;
        var var636: CdInst;
        var cd5: Cooldown;
        var var662: Float;
        var var665: CdInst;
        var var686: CdInst;
        var parent7: tool.Controller;
        var var743: Int;
        var var753: Bool;
        var var757: Int;
        var var767: Bool;
        var var771: Int;
        var var781: Bool;
        var var782: Bool;
        var var802: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var parent8: tool.Controller;
        var var844: Int;
        var var854: Bool;
        var var858: Int;
        var var867: Bool;
        var var871: Int;
        var var39: Bool;
        var var881: Bool;
        var var901: Bool;
        var var904: Bool;
        var cd6: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var parent9: tool.Controller;
        var var962: Int;
        var var972: Bool;
        var var976: Int;
        var var986: Bool;
        var var990: Int;
        var var42: Bool;
        var var1000: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var var1005: Int;
        var cameraSticks: Array<Int>;
        var rightDeadZone2: Null<Float>;
        var parent10: tool.Controller;
        var var1025: Int;
        var var1034: Bool;
        var var1038: Int;
        var var1047: Bool;
        var var1051: Int;
        var var53: Bool;
        var var1022: Float;
        var parent2: tool.Controller;
        var var1091: Int;
        var var1101: Bool;
        var var1105: Int;
        var var54: Bool;
        var var1117: Int;
        var var56: Bool;
        var var1155: Float;
        var parent11: tool.Controller;
        var parentGc: GamePad;
        var var1165: Float;
        var var1166: Float;
        var var1169: Int;
        var device2: hxd.Pad;
        var var1178: Float;
        var var1183: Float;
        var var1184: Float;
        var var1190: Bool;
        var parent12: tool.Controller;
        var var1233: Int;
        var var1243: Bool;
        var var1247: Int;
        var var1257: Bool;
        var var1261: Int;
        var var1271: Bool;
        var var1272: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var var1280: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var parent13: tool.Controller;
        var var1304: Int;
        var var1314: Bool;
        var var1318: Int;
        var var1328: Bool;
        var var1332: Int;
        var var1342: Bool;
        var var1299: Float;
        var parent14: tool.Controller;
        var var1374: Int;
        var var1384: Bool;
        var var1388: Int;
        var var70: Bool;
        var var1401: Int;
        var var71: Bool;
        var var1441: Float;
        var parent15: tool.Controller;
        var parentGc2: GamePad;
        var var1452: Float;
        var var1453: Float;
        var var1461: Int;
        var device3: hxd.Pad;
        var var1471: Float;
        var var1476: Float;
        var var1479: Float;
        var var1485: Bool;
        var parent16: tool.Controller;
        var var1528: Int;
        var var1538: Bool;
        var var1542: Int;
        var var1552: Bool;
        var var1556: Int;
        var var1566: Bool;
        var var1567: Bool;
        var tw2: Tweenie;
        var var82: (Void -> Dynamic);
        var var83: (Void -> Float);
        var var84: ((Dynamic) -> Void);
        var var85: ((Float) -> Void);
        var tw3: Tweenie;
        var var1579: (Void -> Dynamic);
        var var1580: (Void -> Float);
        var var1581: ((Dynamic) -> Void);
        var var1582: ((Float) -> Void);
        var fbY: Float;
        var var1588: Int;
        super.update();
        if (this.controller != null) {
            if (this.curStatId < this.stats.length - 1) {
                controller5 = this.controller;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    parent3 = controller5.parent;
                    if (!parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12]) && !parent3.padIsDown(parent3.get_bindings().padC[12])) {
                        var127 = parent3.get_bindings().primary[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var127 >= 0) {
                            var135 = hxd.Key.isDown(var127);
                        } else {
                            var135 = false;
                        }
                        if (!var135) {
                            var139 = parent3.get_bindings().secondary[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var139 >= 0) {
                                var21 = hxd.Key.isDown(var139);
                            } else {
                                var21 = false;
                            }
                        } else {
                            var21 = true;
                        }
                        if (!var21) {
                            var151 = parent3.get_bindings().third[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var151 >= 0) {
                                var23 = hxd.Key.isDown(var151);
                            } else {
                                var23 = false;
                            }
                            var161 = var23;
                        } else {
                            var161 = true;
                        }
                    } else {
                        var161 = true;
                    }
                    var181 = var161 || parent3.padIsDown(parent3.defaultInputsForDir(12)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(12)[1]);
                } else {
                    var181 = false;
                }
                var186 = var181 && !this.cd.fastCheck.exists(54525952);
            } else {
                controller6 = this.controller;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    parent4 = controller6.parent;
                    if (!parent4.padIsPressed(parent4.get_bindings().padA[12]) && !parent4.padIsPressed(parent4.get_bindings().padB[12]) && !parent4.padIsPressed(parent4.get_bindings().padC[12])) {
                        var228 = parent4.get_bindings().primary[12];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var228 >= 0) {
                            var238 = hxd.Key.isPressed(var228);
                        } else {
                            var238 = false;
                        }
                        if (!var238) {
                            var242 = parent4.get_bindings().secondary[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var242 >= 0) {
                                var252 = hxd.Key.isPressed(var242);
                            } else {
                                var252 = false;
                            }
                        } else {
                            var252 = true;
                        }
                        if (!var252) {
                            var256 = parent4.get_bindings().third[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var256 >= 0) {
                                var26 = hxd.Key.isPressed(var256);
                            } else {
                                var26 = false;
                            }
                            var266 = var26;
                        } else {
                            var266 = true;
                        }
                    } else {
                        var266 = true;
                    }
                    var186 = var266 || parent4.padIsPressed(parent4.defaultInputsForDir(12)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(12)[1]);
                } else {
                    var186 = false;
                }
            }
            if (var186) {
                this.select(this.curStatId + 1);
                cd2 = this.cd;
                var300 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var31 = cd2._getCdObject(54525952);
                if (var31 == null || !(var300 < var31.frames) || !false) {
                    if (var300 <= 0.0) {
                        if (var31 != null) {
                            cd2.cdList.remove(var31);
                            var31.frames = 0.0;
                            var31.cb = null;
                            cd2.fastCheck.remove(var31.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var31 != null) {
                            var31.frames = var300;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var300));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var300 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var320 = cd2._getCdObject(54525952);
                            if (var320 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var320.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var345 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var348 = cd3._getCdObject(218103808);
                if (var348 == null || !(var345 < var348.frames) || !false) {
                    if (var345 <= 0.0) {
                        if (var348 != null) {
                            cd3.cdList.remove(var348);
                            var348.frames = 0.0;
                            var348.cb = null;
                            cd3.fastCheck.remove(var348.k);
                        }
                    } else {
                        cd3.fastCheck.set(218103808, true);
                        if (var348 != null) {
                            var348.frames = var345;
                        } else {
                            cd3.cdList.push(new CdInst(218103808, var345));
                        }
                    }
                    var zzCb1: (Void -> Dynamic) = null;
                    if (zzCb1 != null) {
                        if (var345 <= 0.0) {
                            (zzCb1 : () -> Dynamic)();
                        } else {
                            var369 = cd3._getCdObject(218103808);
                            if (var369 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var369.cb = null;
                        }
                    }
                }
            }
            if (this.curStatId > 0) {
                controller7 = this.controller;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    parent5 = controller7.parent;
                    if (!parent5.padIsDown(parent5.get_bindings().padA[10]) && !parent5.padIsDown(parent5.get_bindings().padB[10]) && !parent5.padIsDown(parent5.get_bindings().padC[10])) {
                        var428 = parent5.get_bindings().primary[10];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var428 >= 0) {
                            var438 = hxd.Key.isDown(var428);
                        } else {
                            var438 = false;
                        }
                        if (!var438) {
                            var442 = parent5.get_bindings().secondary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var442 >= 0) {
                                var452 = hxd.Key.isDown(var442);
                            } else {
                                var452 = false;
                            }
                        } else {
                            var452 = true;
                        }
                        if (!var452) {
                            var456 = parent5.get_bindings().third[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var456 >= 0) {
                                var466 = hxd.Key.isDown(var456);
                            } else {
                                var466 = false;
                            }
                            var467 = var466;
                        } else {
                            var467 = true;
                        }
                    } else {
                        var467 = true;
                    }
                    var487 = var467 || parent5.padIsDown(parent5.defaultInputsForDir(10)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(10)[1]);
                } else {
                    var487 = false;
                }
                var494 = var487 && !this.cd.fastCheck.exists(54525952);
            } else {
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    parent6 = controller8.parent;
                    if (!parent6.padIsPressed(parent6.get_bindings().padA[10]) && !parent6.padIsPressed(parent6.get_bindings().padB[10]) && !parent6.padIsPressed(parent6.get_bindings().padC[10])) {
                        var536 = parent6.get_bindings().primary[10];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var536 >= 0) {
                            var546 = hxd.Key.isPressed(var536);
                        } else {
                            var546 = false;
                        }
                        if (!var546) {
                            var550 = parent6.get_bindings().secondary[10];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var550 >= 0) {
                                var560 = hxd.Key.isPressed(var550);
                            } else {
                                var560 = false;
                            }
                        } else {
                            var560 = true;
                        }
                        if (!var560) {
                            var564 = parent6.get_bindings().third[10];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var564 >= 0) {
                                var36 = hxd.Key.isPressed(var564);
                            } else {
                                var36 = false;
                            }
                            var574 = var36;
                        } else {
                            var574 = true;
                        }
                    } else {
                        var574 = true;
                    }
                    var494 = var574 || parent6.padIsPressed(parent6.defaultInputsForDir(10)[0]) || parent6.padIsPressed(parent6.defaultInputsForDir(10)[1]);
                } else {
                    var494 = false;
                }
            }
            if (var494) {
                this.select(this.curStatId - 1);
                cd4 = this.cd;
                var612 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var615 = cd4._getCdObject(54525952);
                if (var615 == null || !(var612 < var615.frames) || !false) {
                    if (var612 <= 0.0) {
                        if (var615 != null) {
                            cd4.cdList.remove(var615);
                            var615.frames = 0.0;
                            var615.cb = null;
                            cd4.fastCheck.remove(var615.k);
                        }
                    } else {
                        cd4.fastCheck.set(54525952, true);
                        if (var615 != null) {
                            var615.frames = var612;
                        } else {
                            cd4.cdList.push(new CdInst(54525952, var612));
                        }
                    }
                    var zzCb2: (Void -> Dynamic) = null;
                    if (zzCb2 != null) {
                        if (var612 <= 0.0) {
                            (zzCb2 : () -> Dynamic)();
                        } else {
                            var636 = cd4._getCdObject(54525952);
                            if (var636 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var636.cb = null;
                        }
                    }
                }
                cd5 = this.cd;
                var662 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var665 = cd5._getCdObject(218103808);
                if (var665 == null || !(var662 < var665.frames) || !false) {
                    if (var662 <= 0.0) {
                        if (var665 != null) {
                            cd5.cdList.remove(var665);
                            var665.frames = 0.0;
                            var665.cb = null;
                            cd5.fastCheck.remove(var665.k);
                        }
                    } else {
                        cd5.fastCheck.set(218103808, true);
                        if (var665 != null) {
                            var665.frames = var662;
                        } else {
                            cd5.cdList.push(new CdInst(218103808, var662));
                        }
                    }
                    var zzCb3: (Void -> Dynamic) = null;
                    if (zzCb3 != null) {
                        if (var662 <= 0.0) {
                            (zzCb3 : () -> Dynamic)();
                        } else {
                            var686 = cd5._getCdObject(218103808);
                            if (var686 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var686.cb = null;
                        }
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent7 = controller9.parent;
                if (!parent7.padIsDown(parent7.get_bindings().padA[12]) && !parent7.padIsDown(parent7.get_bindings().padB[12]) && !parent7.padIsDown(parent7.get_bindings().padC[12])) {
                    var743 = parent7.get_bindings().primary[12];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var743 >= 0) {
                        var753 = hxd.Key.isDown(var743);
                    } else {
                        var753 = false;
                    }
                    if (!var753) {
                        var757 = parent7.get_bindings().secondary[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var757 >= 0) {
                            var767 = hxd.Key.isDown(var757);
                        } else {
                            var767 = false;
                        }
                    } else {
                        var767 = true;
                    }
                    if (!var767) {
                        var771 = parent7.get_bindings().third[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var771 >= 0) {
                            var781 = hxd.Key.isDown(var771);
                        } else {
                            var781 = false;
                        }
                        var782 = var781;
                    } else {
                        var782 = true;
                    }
                } else {
                    var782 = true;
                }
                var802 = var782 || parent7.padIsDown(parent7.defaultInputsForDir(12)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(12)[1]);
            } else {
                var802 = false;
            }
            if (!var802) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    parent8 = controller2.parent;
                    if (!parent8.padIsDown(parent8.get_bindings().padA[10]) && !parent8.padIsDown(parent8.get_bindings().padB[10]) && !parent8.padIsDown(parent8.get_bindings().padC[10])) {
                        var844 = parent8.get_bindings().primary[10];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var844 >= 0) {
                            var854 = hxd.Key.isDown(var844);
                        } else {
                            var854 = false;
                        }
                        if (!var854) {
                            var858 = parent8.get_bindings().secondary[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var858 >= 0) {
                                var867 = hxd.Key.isDown(var858);
                            } else {
                                var867 = false;
                            }
                        } else {
                            var867 = true;
                        }
                        if (!var867) {
                            var871 = parent8.get_bindings().third[10];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var871 >= 0) {
                                var39 = hxd.Key.isDown(var871);
                            } else {
                                var39 = false;
                            }
                            var881 = var39;
                        } else {
                            var881 = true;
                        }
                    } else {
                        var881 = true;
                    }
                    var901 = var881 || parent8.padIsDown(parent8.defaultInputsForDir(10)[0]) || parent8.padIsDown(parent8.defaultInputsForDir(10)[1]);
                } else {
                    var901 = false;
                }
                var904 = !var901;
            } else {
                var904 = false;
            }
            if (var904) {
                cd6 = this.cd;
                for (var911 in cd6.cdList) {
                    if (var911.k == 218103808) {
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var911);
                        var911.frames = 0.0;
                        var911.cb = null;
                        k2 = var911.k;
                        cd6.fastCheck.remove(var911.k);
                        break;
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                parent9 = controller10.parent;
                if (!parent9.padIsDown(parent9.get_bindings().padA[27]) && !parent9.padIsDown(parent9.get_bindings().padB[27]) && !parent9.padIsDown(parent9.get_bindings().padC[27])) {
                    var962 = parent9.get_bindings().primary[27];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var962 >= 0) {
                        var972 = hxd.Key.isDown(var962);
                    } else {
                        var972 = false;
                    }
                    if (!var972) {
                        var976 = parent9.get_bindings().secondary[27];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var976 >= 0) {
                            var986 = hxd.Key.isDown(var976);
                        } else {
                            var986 = false;
                        }
                    } else {
                        var986 = true;
                    }
                    if (!var986) {
                        var990 = parent9.get_bindings().third[27];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var990 >= 0) {
                            var42 = hxd.Key.isDown(var990);
                        } else {
                            var42 = false;
                        }
                        var1000 = var42;
                    } else {
                        var1000 = true;
                    }
                } else {
                    var1000 = true;
                }
            } else {
                var1000 = false;
            }
            if (!var1000) {
                controller3 = this.controller;
                var1005 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks = controller3.getCameraSticks(true);
                rightDeadZone2 = controller3.rightDeadZone;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent10 = controller3.parent;
                    var1025 = parent10.get_bindings().primary[31];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1025 >= 0) {
                        var1034 = hxd.Key.isDown(var1025);
                    } else {
                        var1034 = false;
                    }
                    if (!var1034) {
                        var1038 = parent10.get_bindings().secondary[31];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1038 >= 0) {
                            var1047 = hxd.Key.isDown(var1038);
                        } else {
                            var1047 = false;
                        }
                    } else {
                        var1047 = true;
                    }
                    if (!var1047) {
                        var1051 = parent10.get_bindings().third[31];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1051 >= 0) {
                            var53 = hxd.Key.isDown(var1051);
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = true;
                    }
                    if (!(!var53 && !parent10.padIsDown(parent10.get_bindings().padA[31]) && !parent10.padIsDown(parent10.get_bindings().padB[31])) || parent10.padIsDown(parent10.get_bindings().padC[31])) {
                        var1022 = -1.0 * var1005;
                    } else {
                        parent2 = controller3.parent;
                        var1091 = parent2.get_bindings().primary[29];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1091 >= 0) {
                            var1101 = hxd.Key.isDown(var1091);
                        } else {
                            var1101 = false;
                        }
                        if (!var1101) {
                            var1105 = parent2.get_bindings().secondary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1105 >= 0) {
                                var54 = hxd.Key.isDown(var1105);
                            } else {
                                var54 = false;
                            }
                        } else {
                            var54 = true;
                        }
                        if (!var54) {
                            var1117 = parent2.get_bindings().third[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1117 >= 0) {
                                var56 = hxd.Key.isDown(var1117);
                            } else {
                                var56 = false;
                            }
                        } else {
                            var56 = true;
                        }
                        if (!(!var56 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                            var1022 = 1.0 * var1005;
                        } else {
                            if (controller3.parent.gc == null) {
                                var1022 = 0.0;
                            } else {
                                var1155 = 0.0;
                                for (var1159 in cameraSticks) {
                                    parent11 = controller3.parent;
                                    parentGc = controller3.parent.gc;
                                    if (rightDeadZone2 == null) {
                                        var1165 = -1.0;
                                    } else {
                                        var1166 = cast(rightDeadZone2, Float);
                                        var1165 = (var1166 < 0.0 ? 0.0 : (var1166 > 1.0 ? 1.0 : var1166));
                                    }
                                    if (parentGc.device != null) {
                                        var1169 = GamePad.MAPPING[var1159];
                                        if (var1169 > -1 && var1169 < parentGc.device.values.length) {
                                            device2 = parentGc.device;
                                            var1178 = parentGc.device.values[var1169];
                                        } else {
                                            var1178 = 0.0;
                                        }
                                        if (var1165 < 0.0) {
                                            var1183 = parentGc.deadZone;
                                        } else {
                                            var1183 = var1165;
                                        }
                                        var1184 = (-var1183 < var1178 && var1178 < var1183 ? 0.0 : var1178);
                                    } else {
                                        var1184 = 0.0;
                                    }
                                    var1155 += var1184;
                                }
                                var1022 = var1155 * var1005;
                            }
                        }
                    }
                } else {
                    var1022 = 0.0;
                }
                var1190 = var1022 < 0.0;
            } else {
                var1190 = true;
            }
            if (var1190) {
                this.moveRightPanel(true);
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                parent12 = controller11.parent;
                if (!parent12.padIsDown(parent12.get_bindings().padA[26]) && !parent12.padIsDown(parent12.get_bindings().padB[26]) && !parent12.padIsDown(parent12.get_bindings().padC[26])) {
                    var1233 = parent12.get_bindings().primary[26];
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1233 >= 0) {
                        var1243 = hxd.Key.isDown(var1233);
                    } else {
                        var1243 = false;
                    }
                    if (!var1243) {
                        var1247 = parent12.get_bindings().secondary[26];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1247 >= 0) {
                            var1257 = hxd.Key.isDown(var1247);
                        } else {
                            var1257 = false;
                        }
                    } else {
                        var1257 = true;
                    }
                    if (!var1257) {
                        var1261 = parent12.get_bindings().third[26];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1261 >= 0) {
                            var1271 = hxd.Key.isDown(var1261);
                        } else {
                            var1271 = false;
                        }
                        var1272 = var1271;
                    } else {
                        var1272 = true;
                    }
                } else {
                    var1272 = true;
                }
            } else {
                var1272 = false;
            }
            if (!var1272) {
                controller4 = this.controller;
                var1280 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller4.getCameraSticks(true);
                rightDeadZone3 = controller4.rightDeadZone;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    parent13 = controller4.parent;
                    var1304 = parent13.get_bindings().primary[31];
                    if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1304 >= 0) {
                        var1314 = hxd.Key.isDown(var1304);
                    } else {
                        var1314 = false;
                    }
                    if (!var1314) {
                        var1318 = parent13.get_bindings().secondary[31];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1318 >= 0) {
                            var1328 = hxd.Key.isDown(var1318);
                        } else {
                            var1328 = false;
                        }
                    } else {
                        var1328 = true;
                    }
                    if (!var1328) {
                        var1332 = parent13.get_bindings().third[31];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1332 >= 0) {
                            var1342 = hxd.Key.isDown(var1332);
                        } else {
                            var1342 = false;
                        }
                    } else {
                        var1342 = true;
                    }
                    if (!(!var1342 && !parent13.padIsDown(parent13.get_bindings().padA[31]) && !parent13.padIsDown(parent13.get_bindings().padB[31])) || parent13.padIsDown(parent13.get_bindings().padC[31])) {
                        var1299 = -1.0 * var1280;
                    } else {
                        parent14 = controller4.parent;
                        var1374 = parent14.get_bindings().primary[29];
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1374 >= 0) {
                            var1384 = hxd.Key.isDown(var1374);
                        } else {
                            var1384 = false;
                        }
                        if (!var1384) {
                            var1388 = parent14.get_bindings().secondary[29];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1388 >= 0) {
                                var70 = hxd.Key.isDown(var1388);
                            } else {
                                var70 = false;
                            }
                        } else {
                            var70 = true;
                        }
                        if (!var70) {
                            var1401 = parent14.get_bindings().third[29];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1401 >= 0) {
                                var71 = hxd.Key.isDown(var1401);
                            } else {
                                var71 = false;
                            }
                        } else {
                            var71 = true;
                        }
                        if (!(!var71 && !parent14.padIsDown(parent14.get_bindings().padA[29]) && !parent14.padIsDown(parent14.get_bindings().padB[29])) || parent14.padIsDown(parent14.get_bindings().padC[29])) {
                            var1299 = 1.0 * var1280;
                        } else {
                            if (controller4.parent.gc == null) {
                                var1299 = 0.0;
                            } else {
                                var1441 = 0.0;
                                for (var1445 in cameraSticks2) {
                                    parent15 = controller4.parent;
                                    parentGc2 = controller4.parent.gc;
                                    if (rightDeadZone3 == null) {
                                        var1452 = -1.0;
                                    } else {
                                        var1453 = cast(rightDeadZone3, Float);
                                        var1452 = (var1453 < 0.0 ? 0.0 : (var1453 > 1.0 ? 1.0 : var1453));
                                    }
                                    if (parentGc2.device != null) {
                                        var1461 = GamePad.MAPPING[var1445];
                                        if (var1461 > -1 && var1461 < parentGc2.device.values.length) {
                                            device3 = parentGc2.device;
                                            var1471 = parentGc2.device.values[var1461];
                                        } else {
                                            var1471 = 0.0;
                                        }
                                        if (var1452 < 0.0) {
                                            var1476 = parentGc2.deadZone;
                                        } else {
                                            var1476 = var1452;
                                        }
                                        var1479 = (-var1476 < var1471 && var1471 < var1476 ? 0.0 : var1471);
                                    } else {
                                        var1479 = 0.0;
                                    }
                                    var1441 += var1479;
                                }
                                var1299 = var1441 * var1280;
                            }
                        }
                    }
                } else {
                    var1299 = 0.0;
                }
                var1485 = var1299 > 0.0;
            } else {
                var1485 = true;
            }
            if (var1485) {
                this.moveRightPanel(false);
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                parent16 = controller12.parent;
                if (!parent16.padIsPressed(parent16.get_bindings().padA[16]) && !parent16.padIsPressed(parent16.get_bindings().padB[16]) && !parent16.padIsPressed(parent16.get_bindings().padC[16])) {
                    var1528 = parent16.get_bindings().primary[16];
                    if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1528 >= 0) {
                        var1538 = hxd.Key.isPressed(var1528);
                    } else {
                        var1538 = false;
                    }
                    if (!var1538) {
                        var1542 = parent16.get_bindings().secondary[16];
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1542 >= 0) {
                            var1552 = hxd.Key.isPressed(var1542);
                        } else {
                            var1552 = false;
                        }
                    } else {
                        var1552 = true;
                    }
                    if (!var1552) {
                        var1556 = parent16.get_bindings().third[16];
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1556 >= 0) {
                            var1566 = hxd.Key.isPressed(var1556);
                        } else {
                            var1566 = false;
                        }
                        var1567 = var1566;
                    } else {
                        var1567 = true;
                    }
                } else {
                    var1567 = true;
                }
            } else {
                var1567 = false;
            }
            if (var1567) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), cast 1);
                tw2 = this.tw;
                var82 = () -> this.fControlLabel.alpha;
                if (var82 == null) {
                    var83 = null;
                } else {
                    var83 = () -> cast(var82(), Float);
                }
                var84 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                var85 = var84;
                tw2.create_(var83, var85, null, 0.0, null, 100.0);
                tw3 = this.tw;
                var1579 = () -> this.fb.y;
                if (var1579 == null) {
                    var1580 = null;
                } else {
                    var1580 = () -> cast(var1579(), Float);
                }
                var1581 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                var1582 = var1581;
                fbY = this.fb.y;
                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                    var1588 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var1588 = hxd.Window.getInstance().get_height();
                }
                tw3.create_(var1580, var1582, null, fbY - var1588, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
                if (pr.Game.ME != null) {
                    pr.Game.ME.resume();
                }
                if (this.controller != null) {
                    this.controller.dispose();
                }
                this.controller = null;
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
