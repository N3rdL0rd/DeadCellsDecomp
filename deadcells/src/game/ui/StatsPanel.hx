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
        super(Main.ME);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        pr.Game.ME.hud.hide(null);
        pr.Game.ME.modalPause();
        this.controller = Boot.ME.controller.createAccess("StatsPanel", true);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 5, cast 7);
        this.root.addChildAt(this.fb, 0);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.title = Assets.makeText(GetText.inlineL113(Lang.t, "PROGRESSION", null), null, true, this.fb);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        var zzSmooth0: Null<Bool> = null;
        var fb2: h2d.Object = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fb2 != null) {
            fb2.addChild(hSprite);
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
        cast { acts: [26, 27], label: Lang.t.get("Défiler", null), cond: (null : (Void -> Bool)) },
        cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }];
        super.createControlLabel(controls);
        this.fStats = new h2d.Flow(this.fb);
        this.fStats.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;
        var fStats4: h2d.Object = this.fStats;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "selectLeftRight", n);
        if (fStats4 != null) {
            fStats4.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite3.smooth = zzSmooth1;
        }
        this.selection = hSprite3;
        this.fStats.getProperties(this.selection).set_isAbsolute(true);
        var fCategory: h2d.Flow = new h2d.Flow(this.fStats);
        fCategory.set_isVertical(true);
        fCategory.onBeforeReflow = () -> {
            var n2: Int = Std.int(cast(this.fStats.minWidth, Int) * 0.35);
            var maxWidth: Null<Int> = fCategory.set_maxWidth(n2);
            fCategory.set_minWidth(maxWidth);
            var customStageHeight: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                customStageHeight = hxd.Window.getInstance().get_height();
            }
            var centerFactorX: Float = customStageHeight * 0.7;
            var centerFactorY: Int = Std.int(centerFactorX);
            var maxHeight: Null<Int> = fCategory.set_maxHeight(centerFactorY);
            fCategory.set_minHeight(maxHeight);
            var n3: Int = Std.int(this.get_pixelScale() * 5.0);
            fCategory.set_paddingLeft(n3);
            fCategory.set_paddingRight(n3);
            fCategory.set_verticalSpacing(((Std.int(this.get_pixelScale() * 3.0)) : Int));
            fCategory.removeChildren();
            this.stats = ([] : Array<Text>);
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Améliorations", null), null, true, fCategory));
            var n4: Int = Std.int(this.get_pixelScale() * 10.0);
            fCategory.addSpacing(n4);
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Armes", null), null, true, fCategory));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Compétences", null), null, true, fCategory));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Mutations", null), null, true, fCategory));
            fCategory.addSpacing(((Std.int(this.get_pixelScale() * 10.0)) : Int));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Général", null), null, true, fCategory));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Exploration", null), null, true, fCategory));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Biomes", null), null, true, fCategory));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Monstres", null), null, true, fCategory));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Morts", null), null, true, fCategory));
            fCategory.addSpacing(((Std.int(this.get_pixelScale() * 10.0)) : Int));
            this.stats.push(Assets.makeText(GetText.inlineL113(Lang.t, "Hauts faits", null), null, true, fCategory));
            for (i in 0...this.stats.length) {
                var s: Text = this.stats[i];
                var inter: h2d.Interactive = new h2d.Interactive(cast(fCategory.minWidth, Int) / s.scaleX, s.get_textHeight(), s, null);
                inter.onMove = (this_) -> this.select(i);
            }
            return;
        };
        var wrapperContent: h2d.Object = new h2d.Object(this.fStats);
        var boxContent: UIBox = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 0, null);
        wrapperContent.addChild(boxContent);
        boxContent.alpha = 0.2;
        this.contentMask = new h2d.Mask(0, 0, wrapperContent);
        this.interactive = new h2d.Interactive(0.0, 0.0, this.contentMask, null);
        this.interactive.onWheel = function(e: hxd.Event) {
            var n2: Float;
            var centerFactorY2: Float;
            var gbColor: Float;
            var tw2: Int;
            var fn: (Void -> Dynamic);
            var fn2: (Void -> Float);
            var fn3: ((Dynamic) -> Void);
            var customStageWidth: ((Float) -> Void);
            var _tween: Tween;
            var outerHeight: Int = this.fContent.get_outerHeight();
            if (this.contentMask.height < outerHeight) {
                var sprite: HSprite;
                var box2: UIBox;
                var value: Float;
                var value2: Float;
                var flow: h2d.Flow;
                var flow2: h2d.Flow;
                var value3: Float;
                var flow3: h2d.Flow;
                var value4: Float;
                var flow4: h2d.Flow;
                var n5: Int;
                var value5: Float;
                var tweenie: Tweenie;
                var value6: Float;
                var box3: UIBox;
                var n6: Int;
                var value7: Float;
                if (e.wheelDelta > 0.0 && this.fContent.y > -this.fContent.get_outerHeight() + this.contentMask.height || e.wheelDelta < 1.0 && this.fContent.y < 0.0) {
                    var slider = this.sliderScroller;
                    var top = this.boxScroller.y;
                    var box = this.boxScroller;
                    var extent: Float = box.hei + Std.int(box.padV * box.get_pixelScale()) * 2;
                    var position = top + extent * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height));
                    slider.y = position;
                    if (e.wheelDelta > 0.0) {
                        var f = this.fContent;
                        var nextY = f.y - Std.int(this.get_pixelScale() * 20.0);
                        f.y = nextY;
                    } else if (e.wheelDelta < 1.0) {
                        var f = this.fContent;
                        var nextY = f.y + Std.int(this.get_pixelScale() * 20.0);
                        f.y = nextY;
                    }
                    if (this.fContent.y > 0.0) {
                        var f = this.fContent;
                        f.y = 0.0;
                    }
                    if (this.fContent.y < -this.fContent.get_outerHeight() + this.contentMask.height) {
                        var f = this.fContent;
                        var clampY: Float = -this.fContent.get_outerHeight() + this.contentMask.height;
                        f.y = clampY;
                    }
                    this.gt.alpha = (this.fContent.y < 0.0 ? 1.0 : 0.0);
                    var fade: Float = this.fContent.y + this.fContent.get_outerHeight() > this.contentMask.height ? 1.0 : 0.0;
                    this.gb.alpha = fade;
                    var manager = this.tw;
                    var from = this.boxScroller.y;
                    var bounds = this.boxScroller;
                    var base = bounds.hei;
                    var padding = bounds.padV * bounds.get_pixelScale();
                    var tween = manager.create_(function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
                        var marker = this.sliderScroller;
                        marker.y = cast(_setV, Float);
                    }, null, from + (base + Std.int(padding) * 2) * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height)), null, 200.0);
                }
            }
        };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.contentMask.addChild(this.boxScroller);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        var zzSmooth2: Null<Bool> = null;
        var contentMask: h2d.Object = this.contentMask;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (contentMask != null) {
            contentMask.addChild(hSprite4);
        }
        var pivot4: SpritePivot = hSprite4.pivot;
        pivot4.centerFactorX = cast(centerFactorX2, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite4.smooth = zzSmooth2;
        }
        this.sliderScroller = hSprite4;
        var n7: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 0;
        var centerFactorY3: Null<Float> = cast 0;
        var zzSmooth3: Null<Bool> = null;
        var zzParent0: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n7 == null) {
            n7 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "gradientTop", n7);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite2);
        }
        var pivot5: SpritePivot = hSprite2.pivot;
        pivot5.centerFactorX = cast(centerFactorX3, Float);
        pivot5.centerFactorY = cast(centerFactorY3, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.gb = hSprite2;
        var gb7: HSprite = this.gb;
        gb7.rotation = -Math.PI / 2.0;
        var gbColor: h3d.Vector = this.gb.color;
        var value8: Null<Float> = 1.0;
        if (value8 == null) {
            value8 = 1.0;
        }
        var n4: Int = Std.int(cast(value8, Float) * 255.0) << 24 | 1383997;
        gbColor.x = (n4 >> 16 & 255) / 255.0;
        gbColor.y = (n4 >> 8 & 255) / 255.0;
        gbColor.z = (n4 & 255) / 255.0;
        gbColor.w = (n4 >>> 24) / 255.0;
        var n8: Null<Int> = 0;
        var centerFactorX4: Null<Float> = cast 0;
        var centerFactorY4: Null<Float> = cast 0;
        var zzSmooth4: Null<Bool> = null;
        var zzParent1: h2d.Object = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n8 == null) {
            n8 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "gradientTop", n8);
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX4, Float);
        pivot6.centerFactorY = cast(centerFactorY4, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite5.smooth = zzSmooth4;
        }
        this.gt = hSprite5;
        var gt5: HSprite = this.gt;
        gt5.rotation = Math.PI / 2.0;
        var gtColor: h3d.Vector = this.gt.color;
        var value9: Null<Float> = 1.0;
        if (value9 == null) {
            value9 = 1.0;
        }
        var n9: Int = Std.int(cast(value9, Float) * 255.0) << 24 | 1383997;
        gtColor.x = (n9 >> 16 & 255) / 255.0;
        gtColor.y = (n9 >> 8 & 255) / 255.0;
        gtColor.z = (n9 & 255) / 255.0;
        gtColor.w = (n9 >>> 24) / 255.0;
        this.fContent = new h2d.Flow(this.contentMask);
        this.fContent.set_isVertical(true);
        this.fContent.onBeforeReflow = () -> {
            this.contentMask.width = ((Std.int(cast(this.fStats.minWidth, Int) * 0.65)) : Int);
            var customStageHeight2: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                customStageHeight2 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                customStageHeight2 = hxd.Window.getInstance().get_height();
            }
            var n3: Float = customStageHeight2 * 0.7;
            var extent = Std.int(n3);
            this.contentMask.height = extent;
            boxContent.onResize(this.contentMask.width, this.contentMask.height);
            this.fContent.set_minWidth(this.fContent.set_maxWidth(this.contentMask.width - Std.int(this.get_pixelScale() * 30.0)));
            this.fContent.set_padding(Std.int(this.get_pixelScale() * 3.0));
            var fContent: h2d.Flow = this.fContent;
            var rpGuiKey = "st_spacingContent";
            var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey;
            }
            fContent.set_verticalSpacing(Std.int(this.get_pixelScale() * cast(v02, Float)));
            this.fContent.removeChildren();
            switch (((Type.enumIndex(Type.createEnumIndex(StatCat, this.curStatId, null))) : Int)) {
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
            var contentMaskHeight: Float = this.contentMask.height;
            gb2.y = contentMaskHeight;
            var gb4: HSprite = this.gb;
            var contentMaskWidth: Int = this.contentMask.width;
            var gb3: HSprite = this.gb;
            var iPoint: h2d.col.IPoint;
            if (!gb3.destroyed && gb3.lib != null && gb3.groupName != null && gb3.frameData != null) {
                var frameData2: FrameData = gb3.frameData;
                gb3.rawTile.setPosition(frameData2.x, frameData2.y);
                gb3.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = gb3.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(gb3.pivot.coordX + realX2);
                    iPoint.y = -Std.int(gb3.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = gb3.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * gb3.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * gb3.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = gb3.rawTile.width;
                var rawTileHeight: Float = gb3.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = gb3.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(gb3.pivot.coordX);
                    iPoint.y = -Std.int(gb3.pivot.coordY);
                } else {
                    var rpPivot4 = gb3.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * gb3.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * gb3.pivot.centerFactorY);
                    }
                }
            }
            gb3.rawTile.dx = iPoint.x;
            gb3.rawTile.dy = iPoint.y;
            gb4.scaleY = contentMaskWidth / gb3.rawTile.height;
            var gb5: HSprite = this.gb;
            var scaleX: Float = this.get_pixelScale() * 0.15;
            gb5.scaleX = scaleX;
            var gt2: HSprite = this.gt;
            var scaleX2: Float = this.get_pixelScale() * 0.15;
            gt2.scaleX = scaleX2;
            var gt3: HSprite = this.gt;
            var contentMaskWidth2: Int = this.contentMask.width;
            var gb6: HSprite = this.gb;
            var iPoint2: h2d.col.IPoint;
            if (!gb6.destroyed && gb6.lib != null && gb6.groupName != null && gb6.frameData != null) {
                var frameData3: FrameData = gb6.frameData;
                gb6.rawTile.setPosition(frameData3.x, frameData3.y);
                gb6.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot5 = gb6.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    iPoint2.x = -Std.int(gb6.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(gb6.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = gb6.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * gb6.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * gb6.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = gb6.rawTile.width;
                var rawTileHeight2: Float = gb6.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot7 = gb6.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    iPoint2.x = -Std.int(gb6.pivot.coordX);
                    iPoint2.y = -Std.int(gb6.pivot.coordY);
                } else {
                    var rpPivot8 = gb6.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * gb6.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * gb6.pivot.centerFactorY);
                    }
                }
            }
            gb6.rawTile.dx = iPoint2.x;
            gb6.rawTile.dy = iPoint2.y;
            gt3.scaleY = contentMaskWidth2 / gb6.rawTile.height;
            var gt4: HSprite = this.gt;
            var contentMaskWidth3: Float = this.contentMask.width;
            gt4.x = contentMaskWidth3;
            return;
        };
        this.fStats.onBeforeReflow = () -> {
            var fStats2: h2d.Flow = this.fStats;
            var fStats3: h2d.Flow = this.fStats;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var rpGuiKey2 = "co_windowWid";
            var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey2;
            }
            fStats2.set_minWidth(fStats3.set_maxWidth(Std.int(customStageWidth * (cast(v02, Float) * 0.01))));
            fCategory.reflow();
            this.fContent.reflow();
            return;
        };
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.curStatId = 0;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var y2: Float = fb3.y;
        var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.y = y2 - customStageHeight3;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
            var arg0Fb: FlowBox = this.fb;
            arg0Fb.y = cast(_setV, Float);
        }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
            var arg0Tw: Tweenie = this.tw;
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, null, 100.0);
        };
    }

    public function showMetaUpgrade(): Void {
        var b: Bool = false;
        var item: Rows.ItemRow2;
        var maxWidth: Int;
        for (meta in pr.Game.ME.user.itemMeta.getAllMetaKeys()) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataItem = Data.item;
            item = dataItem.byId.get(meta);
            var item3: h2d.Tile;
            item3 = Assets.getItem(meta);
            var langT: GetText;
            langT = Lang.t;
            var get2: String;
            get2 = langT.get(item.name, null);
            var langT2: GetText;
            langT2 = Lang.t;
            var get3: String;
            get3 = langT2.get(item.gameplayDesc, null);
            var flow: h2d.Flow;
            flow = new h2d.Flow(this.fContent);
            flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap: h2d.Bitmap;
            bitmap = new h2d.Bitmap(item3, flow);
            var pixelScale: Float;
            pixelScale = this.get_pixelScale();
            bitmap.scaleX = pixelScale;
            bitmap.scaleY = pixelScale;
            var flow2: h2d.Flow;
            flow2 = new h2d.Flow(flow);
            maxWidth = Std.int(this.get_pixelScale() * 3.0);
            maxWidth = -maxWidth;
            flow2.set_paddingTop(maxWidth);
            flow2.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow2.set_isVertical(true);
            maxWidth = cast(this.fContent.maxWidth, Int);
            maxWidth -= this.fContent.paddingLeft;
            maxWidth -= this.fContent.paddingRight;
            var maxWidth2: Float;
            maxWidth2 = maxWidth;
            var tileWidth: Float;
            tileWidth = bitmap.tile.width;
            maxWidth = Std.int(maxWidth2 - tileWidth * bitmap.scaleX - flow.horizontalSpacing);
            var makeText2: Text;
            makeText2 = Assets.makeText(get2, null, true, flow2);
            makeText2.maxWidthWanted = maxWidth;
            makeText2.onResize();
            var makeText3: Text;
            makeText3 = Assets.makeText(get3, Text.COLORS.get("ST"), false, flow2);
            makeText3.maxWidthWanted = maxWidth;
            makeText3.onResize();
            b = true;
        }
        var zzSmooth5: Null<Bool> = null;
        var fContent2: h2d.Object = this.fContent;
        var line1: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fContent2 != null) {
            fContent2.addChild(line1);
        }
        var line1Pivot: SpritePivot = line1.pivot;
        line1Pivot.centerFactorX = 0.0;
        line1Pivot.centerFactorY = 0.0;
        line1Pivot.usingFactor = true;
        line1Pivot.isUndefined = false;
        if (zzSmooth5 != null) {
            line1.smooth = zzSmooth5;
        }
        line1.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale2: Float = this.get_pixelScale();
        line1.scaleY = pixelScale2;
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        line1.alpha = cast(v02, Float);
        line1.set_visible(b);
        b = false;
        maxWidth = pr.Game.ME.user.itemMeta.getHealingsCount();
        if (maxWidth > 0) {
            maxWidth = pr.Game.ME.user.itemMeta.getHealingsCount();
            item = switch (maxWidth) {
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
            flow3.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap2: h2d.Bitmap = new h2d.Bitmap(item4, flow3);
            var pixelScale3: Float = this.get_pixelScale();
            bitmap2.scaleX = pixelScale3;
            bitmap2.scaleY = pixelScale3;
            var flow4: h2d.Flow = new h2d.Flow(flow3);
            maxWidth = Std.int(this.get_pixelScale() * 3.0);
            maxWidth = -maxWidth;
            flow4.set_paddingTop(maxWidth);
            flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow4.set_isVertical(true);
            maxWidth = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap2.tile.width * bitmap2.scaleX - flow3.horizontalSpacing);
            var makeText4: Text = Assets.makeText(get4, null, true, flow4);
            makeText4.maxWidthWanted = maxWidth;
            makeText4.onResize();
            var makeText5: Text = Assets.makeText(gameplayDesc2, Text.COLORS.get("ST"), false, flow4);
            makeText5.maxWidthWanted = maxWidth;
            makeText5.onResize();
            b = true;
        }
        maxWidth = pr.Game.ME.user.itemMeta.getMetaMoneyCount();
        if (maxWidth > 0) {
            maxWidth = pr.Game.ME.user.itemMeta.getMetaMoneyCount();
            item = switch (maxWidth) {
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
            flow5.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap3: h2d.Bitmap = new h2d.Bitmap(item5, flow5);
            var pixelScale4: Float = this.get_pixelScale();
            bitmap3.scaleX = pixelScale4;
            bitmap3.scaleY = pixelScale4;
            var flow6: h2d.Flow = new h2d.Flow(flow5);
            maxWidth = Std.int(this.get_pixelScale() * 3.0);
            maxWidth = -maxWidth;
            flow6.set_paddingTop(maxWidth);
            flow6.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow6.set_isVertical(true);
            maxWidth = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap3.tile.width * bitmap3.scaleX - flow5.horizontalSpacing);
            var makeText6: Text = Assets.makeText(get5, null, true, flow6);
            makeText6.maxWidthWanted = maxWidth;
            makeText6.onResize();
            var makeText7: Text = Assets.makeText(gameplayDesc3, Text.COLORS.get("ST"), false, flow6);
            makeText7.maxWidthWanted = maxWidth;
            makeText7.onResize();
            b = true;
        }
        maxWidth = pr.Game.ME.user.itemMeta.getRecycleCount();
        if (maxWidth > 0) {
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
            flow7.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap4: h2d.Bitmap = new h2d.Bitmap(item6, flow7);
            var pixelScale5: Float = this.get_pixelScale();
            bitmap4.scaleX = pixelScale5;
            bitmap4.scaleY = pixelScale5;
            var flow8: h2d.Flow = new h2d.Flow(flow7);
            maxWidth = Std.int(this.get_pixelScale() * 3.0);
            maxWidth = -maxWidth;
            flow8.set_paddingTop(maxWidth);
            flow8.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow8.set_isVertical(true);
            maxWidth = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap4.tile.width * bitmap4.scaleX - flow7.horizontalSpacing);
            var makeText8: Text = Assets.makeText(get6, null, true, flow8);
            makeText8.maxWidthWanted = maxWidth;
            makeText8.onResize();
            var makeText9: Text = Assets.makeText(gameplayDesc4, Text.COLORS.get("ST"), false, flow8);
            makeText9.maxWidthWanted = maxWidth;
            makeText9.onResize();
            b = true;
        }
        var zzSmooth6: Null<Bool> = null;
        var fContent3: h2d.Object = this.fContent;
        var line2: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fContent3 != null) {
            fContent3.addChild(line2);
        }
        var line2Pivot: SpritePivot = line2.pivot;
        line2Pivot.centerFactorX = 0.0;
        line2Pivot.centerFactorY = 0.0;
        line2Pivot.usingFactor = true;
        line2Pivot.isUndefined = false;
        if (zzSmooth6 != null) {
            line2.smooth = zzSmooth6;
        }
        line2.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale6: Float = this.get_pixelScale();
        line2.scaleY = pixelScale6;
        var layoutKey2: String = "co_alphaLine";
        var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey2;
        }
        line2.alpha = cast(v03, Float);
        line2.set_visible(b);
        b = false;
        var maxWidthWanted: Int;
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("RandomCC")) {
            item = Data.item.byId.get("RandomCC");
            var item7: h2d.Tile = Assets.getItem(item.id);
            var get7: String = Lang.t.get(item.name, null);
            var gameplayDesc5: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow9: h2d.Flow = new h2d.Flow(this.fContent);
            flow9.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow9.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap5: h2d.Bitmap = new h2d.Bitmap(item7, flow9);
            var pixelScale7: Float = this.get_pixelScale();
            bitmap5.scaleX = pixelScale7;
            bitmap5.scaleY = pixelScale7;
            var flow10: h2d.Flow = new h2d.Flow(flow9);
            maxWidthWanted = Std.int(this.get_pixelScale() * 3.0);
            maxWidthWanted = -maxWidthWanted;
            flow10.set_paddingTop(maxWidthWanted);
            flow10.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow10.set_isVertical(true);
            maxWidthWanted = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap5.tile.width * bitmap5.scaleX - flow9.horizontalSpacing);
            var makeText10: Text = Assets.makeText(get7, null, true, flow10);
            makeText10.maxWidthWanted = maxWidthWanted;
            makeText10.onResize();
            var makeText11: Text = Assets.makeText(gameplayDesc5, Text.COLORS.get("ST"), false, flow10);
            makeText11.maxWidthWanted = maxWidthWanted;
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
            flow11.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap6: h2d.Bitmap = new h2d.Bitmap(item8, flow11);
            var pixelScale8: Float = this.get_pixelScale();
            bitmap6.scaleX = pixelScale8;
            bitmap6.scaleY = pixelScale8;
            var flow12: h2d.Flow = new h2d.Flow(flow11);
            maxWidthWanted = Std.int(this.get_pixelScale() * 3.0);
            maxWidthWanted = -maxWidthWanted;
            flow12.set_paddingTop(maxWidthWanted);
            flow12.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow12.set_isVertical(true);
            maxWidthWanted = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap6.tile.width * bitmap6.scaleX - flow11.horizontalSpacing);
            var makeText12: Text = Assets.makeText(get8, null, true, flow12);
            makeText12.maxWidthWanted = maxWidthWanted;
            makeText12.onResize();
            var makeText13: Text = Assets.makeText(gameplayDesc6, Text.COLORS.get("ST"), false, flow12);
            makeText13.maxWidthWanted = maxWidthWanted;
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
            flow13.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap7: h2d.Bitmap = new h2d.Bitmap(item9, flow13);
            var pixelScale9: Float = this.get_pixelScale();
            bitmap7.scaleX = pixelScale9;
            bitmap7.scaleY = pixelScale9;
            var flow14: h2d.Flow = new h2d.Flow(flow13);
            maxWidthWanted = Std.int(this.get_pixelScale() * 3.0);
            maxWidthWanted = -maxWidthWanted;
            flow14.set_paddingTop(maxWidthWanted);
            flow14.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow14.set_isVertical(true);
            maxWidthWanted = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap7.tile.width * bitmap7.scaleX - flow13.horizontalSpacing);
            var makeText14: Text = Assets.makeText(get9, null, true, flow14);
            makeText14.maxWidthWanted = maxWidthWanted;
            makeText14.onResize();
            var makeText15: Text = Assets.makeText(gameplayDesc7, Text.COLORS.get("ST"), false, flow14);
            makeText15.maxWidthWanted = maxWidthWanted;
            makeText15.onResize();
            b = true;
        }
        var zzSmooth7: Null<Bool> = null;
        var fContent4: h2d.Object = this.fContent;
        var line3: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fContent4 != null) {
            fContent4.addChild(line3);
        }
        var line3Pivot: SpritePivot = line3.pivot;
        line3Pivot.centerFactorX = 0.0;
        line3Pivot.centerFactorY = 0.0;
        line3Pivot.usingFactor = true;
        line3Pivot.isUndefined = false;
        if (zzSmooth7 != null) {
            line3.smooth = zzSmooth7;
        }
        line3.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale10: Float = this.get_pixelScale();
        line3.scaleY = pixelScale10;
        var layoutKey3: String = "co_alphaLine";
        var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey3;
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
            flow15.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap8: h2d.Bitmap = new h2d.Bitmap(item10, flow15);
            var pixelScale11: Float = this.get_pixelScale();
            bitmap8.scaleX = pixelScale11;
            bitmap8.scaleY = pixelScale11;
            var flow16: h2d.Flow = new h2d.Flow(flow15);
            flow16.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow16.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow16.set_isVertical(true);
            var maxWidthWanted2: Int = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap8.tile.width * bitmap8.scaleX - flow15.horizontalSpacing);
            var makeText16: Text = Assets.makeText(get10, null, true, flow16);
            makeText16.maxWidthWanted = maxWidthWanted2;
            makeText16.onResize();
            var makeText17: Text = Assets.makeText(gameplayDesc8, Text.COLORS.get("ST"), false, flow16);
            makeText17.maxWidthWanted = maxWidthWanted2;
            makeText17.onResize();
        }
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("ShopCategories")) {
            item = Data.item.byId.get("ShopCategories");
            var item11: h2d.Tile = Assets.getItem(item.id);
            var get11: String = Lang.t.get(item.name, null);
            var gameplayDesc9: String = tool.InventItem.fromItem(item.id, null).getGameplayDesc(null);
            var flow17: h2d.Flow = new h2d.Flow(this.fContent);
            flow17.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow17.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var bitmap9: h2d.Bitmap = new h2d.Bitmap(item11, flow17);
            var pixelScale12: Float = this.get_pixelScale();
            bitmap9.scaleX = pixelScale12;
            bitmap9.scaleY = pixelScale12;
            var flow18: h2d.Flow = new h2d.Flow(flow17);
            flow18.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow18.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow18.set_isVertical(true);
            var maxWidthWanted3: Int = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap9.tile.width * bitmap9.scaleX - flow17.horizontalSpacing);
            var makeText18: Text = Assets.makeText(get11, null, true, flow18);
            makeText18.maxWidthWanted = maxWidthWanted3;
            makeText18.onResize();
            var makeText19: Text = Assets.makeText(gameplayDesc9, Text.COLORS.get("ST"), false, flow18);
            makeText19.maxWidthWanted = maxWidthWanted3;
            makeText19.onResize();
        }
    }

    public function showWeapons(): Void {
        var n: Int;
        {
        var inlineL113: String = GetText.inlineL113(Lang.t, "Schémas d'armes rapportés au Collecteur", null);
        var userStatsWeaponBlueprintBring: Dynamic = pr.Game.ME.user.userStats.weaponBlueprintBring;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        n = this.fContent.children.length;
        if (n > 1) {
            var guiKey_1: String = "st_counterReducing";
            var v02: Null<Float> = (cast Data.gui.byId.get(guiKey_1) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + guiKey_1;
            }
            n = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -n;
        }
        var makeText2: Text = Assets.makeText(inlineL113, null, true, flow);
        var labelWidth1: Float;
        labelWidth1 = flow.getProperties(makeText2).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText2.maxWidthWanted = labelWidth1;
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsWeaponBlueprintBring) + "@PE}"), null, true, flow);
        }
        {
        var label: String = GetText.inlineL113(Lang.t, "Armes disponibles", null);
        var weaponsUnlocked: Dynamic = pr.Game.ME.user.userStats.get_weaponsUnlocked();
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        n = this.fContent.children.length;
        if (n > 1) {
            var guiKey_2: String = "st_counterReducing";
            var v03: Null<Float> = (cast Data.gui.byId.get(guiKey_2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + guiKey_2;
            }
            n = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow2).paddingTop = -n;
        }
        var makeText3: Text = Assets.makeText(label, null, true, flow2);
        var labelWidth2: Float;
        labelWidth2 = flow2.getProperties(makeText3).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText3.maxWidthWanted = labelWidth2;
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(weaponsUnlocked) + "@PE}"), null, true, flow2);
        }
        var zzSmooth: Null<Bool> = null;
        var fContent: h2d.Object = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fContent != null) {
            fContent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.scaleY = pixelScale;
        var guiKey_3: String = "co_alphaLine";
        var v04: Null<Float> = (cast Data.gui.byId.get(guiKey_3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + guiKey_3;
        }
        hSprite.alpha = cast(v04, Float);
        for (i in pr.Game.ME.user.itemMeta.getAllUnlockedWeapons()) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataItem = Data.item;
            var get2: Rows.ItemRow2;
            get2 = dataItem.byId.get(i);
            var fromItem: tool.InventItem;
            fromItem = tool.InventItem.fromItem(i, null);
            var flow3: h2d.Flow;
            flow3 = new h2d.Flow(this.fContent);
            flow3.set_paddingLeft(Std.int(this.get_pixelScale() * 2.0));
            flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow3.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var skill: Skill;
            skill = new Skill(null, flow3, false);
            skill.disableAmmo = true;
            skill.useItem(fromItem);
            var flow4: h2d.Flow;
            flow4 = new h2d.Flow(flow3);
            flow4.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow4.set_isVertical(true);
            var n2: Int;
            n2 = (cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight;
            var value: Float;
            value = Skill.ICONBG_SIZE + (skill.mainBg == null ? 0 : 2);
            var n3: Int;
            n3 = n2 - Std.int(skill.get_pixelScale() * value);
            var value2: Float;
            value2 = n3 - flow3.horizontalSpacing;
            var value3: Int;
            value3 = Std.int(value2);
            var makeText4: Text;
            makeText4 = Assets.makeText(fromItem.getOnlyName(), null, true, flow4);
            makeText4.maxWidthWanted = value3;
            makeText4.onResize();
            var makeText5: Text;
            makeText5 = Assets.makeText(fromItem.getGameplayDesc(null), null, false, flow4);
            makeText5.maxWidthWanted = value3;
            makeText5.onResize();
            if (get2.ambiantDesc != null) {
                var makeText6: Text;
                makeText6 = Assets.makeText(Lang.t.get(get2.ambiantDesc, null), Text.COLORS.get("ST"), false, flow4);
                makeText6.maxWidthWanted = value3;
                makeText6.onResize();
            }
        }
    }

    public function showSkills(): Void {
        var n: Int;
        {
        var inlineL113: String = GetText.inlineL113(Lang.t, "Schémas de compétences rapportés au Collecteur", null);
        var userStatsActiveBlueprintBring: Dynamic = pr.Game.ME.user.userStats.activeBlueprintBring;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        n = this.fContent.children.length;
        if (n > 1) {
            var guiKey_1: String = "st_counterReducing";
            var v02: Null<Float> = (cast Data.gui.byId.get(guiKey_1) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + guiKey_1;
            }
            n = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -n;
        }
        var makeText2: Text = Assets.makeText(inlineL113, null, true, flow);
        var labelWidth1: Float;
        labelWidth1 = flow.getProperties(makeText2).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText2.maxWidthWanted = labelWidth1;
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsActiveBlueprintBring) + "@PE}"), null, true, flow);
        }
        {
        var label: String = GetText.inlineL113(Lang.t, "Compétences disponibles", null);
        var activesUnlocked: Dynamic = pr.Game.ME.user.userStats.get_activesUnlocked();
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        n = this.fContent.children.length;
        if (n > 1) {
            var guiKey_2: String = "st_counterReducing";
            var v03: Null<Float> = (cast Data.gui.byId.get(guiKey_2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + guiKey_2;
            }
            n = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow2).paddingTop = -n;
        }
        var makeText3: Text = Assets.makeText(label, null, true, flow2);
        var labelWidth2: Float;
        labelWidth2 = flow2.getProperties(makeText3).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText3.maxWidthWanted = labelWidth2;
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(activesUnlocked) + "@PE}"), null, true, flow2);
        }
        var zzSmooth: Null<Bool> = null;
        var fContent: h2d.Object = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fContent != null) {
            fContent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.scaleY = pixelScale;
        var guiKey_3: String = "co_alphaLine";
        var v04: Null<Float> = (cast Data.gui.byId.get(guiKey_3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + guiKey_3;
        }
        hSprite.alpha = cast(v04, Float);
        for (i in pr.Game.ME.user.itemMeta.getAllUnlockedSkills()) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataItem = Data.item;
            var get2: Rows.ItemRow2;
            get2 = dataItem.byId.get(i);
            var fromItem: tool.InventItem;
            fromItem = tool.InventItem.fromItem(i, null);
            var flow3: h2d.Flow;
            flow3 = new h2d.Flow(this.fContent);
            flow3.set_paddingLeft(Std.int(this.get_pixelScale() * 2.0));
            flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
            flow3.set_verticalAlign(h2d.Flow.FlowAlign.Top);
            var skill: Skill;
            skill = new Skill(null, flow3, false);
            skill.disableAmmo = true;
            skill.useItem(fromItem);
            var flow4: h2d.Flow;
            flow4 = new h2d.Flow(flow3);
            flow4.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
            flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
            flow4.set_isVertical(true);
            var n2: Int;
            n2 = (cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight;
            var value: Float;
            value = Skill.ICONBG_SIZE + (skill.mainBg == null ? 0 : 2);
            var n3: Int;
            n3 = n2 - Std.int(skill.get_pixelScale() * value);
            var value2: Float;
            value2 = n3 - flow3.horizontalSpacing;
            var value3: Int;
            value3 = Std.int(value2);
            var makeText4: Text;
            makeText4 = Assets.makeText(fromItem.getOnlyName(), null, true, flow4);
            makeText4.maxWidthWanted = value3;
            makeText4.onResize();
            var makeText5: Text;
            makeText5 = Assets.makeText(fromItem.getGameplayDesc(null), null, false, flow4);
            makeText5.maxWidthWanted = value3;
            makeText5.onResize();
            if (get2.ambiantDesc != null) {
                var makeText6: Text;
                makeText6 = Assets.makeText(Lang.t.get(get2.ambiantDesc, null), Text.COLORS.get("ST"), false, flow4);
                makeText6.maxWidthWanted = value3;
                makeText6.onResize();
            }
        }
    }

    public function showPerks(): Void {
        var n: Int;
        {
        var inlineL113: String = GetText.inlineL113(Lang.t, "Schémas de mutations rapportés au Collecteur", null);
        var userStatsPerksBlueprintBring: Dynamic = pr.Game.ME.user.userStats.perksBlueprintBring;
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        n = this.fContent.children.length;
        if (n > 1) {
            var guiKey_1: String = "st_counterReducing";
            var v02: Null<Float> = (cast Data.gui.byId.get(guiKey_1) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + guiKey_1;
            }
            n = Std.int(this.get_pixelScale() * cast(v02, Float));
            this.fContent.getProperties(flow).paddingTop = -n;
        }
        var makeText2: Text = Assets.makeText(inlineL113, null, true, flow);
        var labelWidth1: Float;
        labelWidth1 = flow.getProperties(makeText2).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText2.maxWidthWanted = labelWidth1;
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsPerksBlueprintBring) + "@PE}"), null, true, flow);
        }
        {
        var label: String = GetText.inlineL113(Lang.t, "Mutations disponibles", null);
        var perksUnlocked: Dynamic = pr.Game.ME.user.userStats.get_perksUnlocked();
        var flow2: h2d.Flow = new h2d.Flow(this.fContent);
        n = this.fContent.children.length;
        if (n > 1) {
            var guiKey_2: String = "st_counterReducing";
            var v03: Null<Float> = (cast Data.gui.byId.get(guiKey_2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + guiKey_2;
            }
            n = Std.int(this.get_pixelScale() * cast(v03, Float));
            this.fContent.getProperties(flow2).paddingTop = -n;
        }
        var makeText3: Text = Assets.makeText(label, null, true, flow2);
        var labelWidth2: Float;
        labelWidth2 = flow2.getProperties(makeText3).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText3.maxWidthWanted = labelWidth2;
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(perksUnlocked) + "@PE}"), null, true, flow2);
        }
        var zzSmooth: Null<Bool> = null;
        var fContent: h2d.Object = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fContent != null) {
            fContent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.scaleY = pixelScale;
        var guiKey_3: String = "co_alphaLine";
        var v04: Null<Float> = (cast Data.gui.byId.get(guiKey_3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + guiKey_3;
        }
        hSprite.alpha = cast(v04, Float);
        for (i in pr.Game.ME.user.itemMeta.getAllUnlockedPerks()) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataItem = Data.item;
            if ((cast dataItem.byId.get(i) : Rows.ItemRow2).droppable) {
                var get2: Rows.ItemRow2;
                get2 = Data.item.byId.get(i);
                var fromItem: tool.InventItem;
                fromItem = tool.InventItem.fromItem(i, null);
                var flow3: h2d.Flow;
                flow3 = new h2d.Flow(this.fContent);
                flow3.set_paddingLeft(Std.int(this.get_pixelScale() * 2.0));
                flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
                flow3.set_verticalAlign(h2d.Flow.FlowAlign.Top);
                var skill: Skill;
                skill = new Skill(null, flow3, false);
                skill.disableAmmo = true;
                skill.useItem(fromItem);
                var flow4: h2d.Flow;
                flow4 = new h2d.Flow(flow3);
                flow4.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
                flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
                flow4.set_isVertical(true);
                var n2: Int;
                n2 = (cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight;
                var iconbgSize: Int;
                iconbgSize = Skill.ICONBG_SIZE;
                var n3: Int;
                n3 = (skill.mainBg == null ? 0 : 2);
                var value: Float;
                var iconSpace: Float = iconbgSize + n3;
                value = n2 - Std.int(skill.get_pixelScale() * iconSpace) - flow3.horizontalSpacing;
                var value2: Int;
                value2 = Std.int(value);
                var makeText4: Text;
                makeText4 = Assets.makeText(fromItem.getOnlyName(), null, true, flow4);
                makeText4.maxWidthWanted = value2;
                makeText4.onResize();
                var makeText5: Text;
                makeText5 = Assets.makeText(fromItem.getGameplayDesc(null), null, false, flow4);
                makeText5.maxWidthWanted = value2;
                makeText5.onResize();
                if (get2.ambiantDesc != null) {
                    var makeText6: Text;
                    makeText6 = Assets.makeText(Lang.t.get(get2.ambiantDesc, null), Text.COLORS.get("ST"), false, flow4);
                    makeText6.maxWidthWanted = value2;
                    makeText6.onResize();
                }
            }
        }
    }

    public function showGeneral(): Void {
        {
            var inlineL113: String = GetText.inlineL113(Lang.t, "Nombre total de parties", null);
            var userStatsRuns: Dynamic = pr.Game.ME.user.userStats.runs;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsRuns) + "@PE}"), null, true, flow);
        }
        var userStatsRuns2: Int = pr.Game.ME.user.userStats.runs;
        var value: Float = (userStatsRuns2 == 0 ? 0.0 : pr.Game.ME.user.userStats.runsCompleted / pr.Game.ME.user.userStats.runs);
        var value2: Float = value * 100.0;
        var digits = 2;
        var n: Float;
        if (0 >= digits) {
            var value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
            var value4: Float = value3;
            n = value4;
        } else {
            var value5: Float = Math.pow(10.0, digits);
            var value6: Float = value2 * value5;
            var value3 = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
            var value7: Float = value3;
            n = value7 / value5;
        }
        {
            var inlineL113_2: String = GetText.inlineL113(Lang.t, "Nombre total de parties terminées", null);
            var obj: Dynamic = pr.Game.ME.user.userStats.runsCompleted + " (" + n + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_2, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(obj) + "@PE}"), null, true, flow);
        }
        {
            var zzSmooth: Null<Bool> = null;
            var fContent: h2d.Object = this.fContent;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (fContent != null) {
                fContent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
            var pixelScale: Float = this.get_pixelScale();
            hSprite.scaleY = pixelScale;
            var rpGuiKey7 = "co_alphaLine";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
            }
            hSprite.alpha = cast(v08, Float);
        }
        {
            var inlineL113_3: String = GetText.inlineL113(Lang.t, "Plus grande quantité d'Or obtenue en même temps", null);
            var userStatsGreaterQuantityGold: Dynamic = pr.Game.ME.user.userStats.greaterQuantityGold;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_3, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGreaterQuantityGold) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_4: String = GetText.inlineL113(Lang.t, "Or total gagné", null);
            var userStatsGoldEarned: Dynamic = pr.Game.ME.user.userStats.goldEarned;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_4, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGoldEarned) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_5: String = GetText.inlineL113(Lang.t, "Or total dépensé", null);
            var userStatsGoldSpent: Dynamic = pr.Game.ME.user.userStats.goldSpent;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_5, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGoldSpent) + "@PE}"), null, true, flow);
        }
        {
            var zzSmooth: Null<Bool> = null;
            var fContent: h2d.Object = this.fContent;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (fContent != null) {
                fContent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
            var pixelScale: Float = this.get_pixelScale();
            hSprite.scaleY = pixelScale;
            var rpGuiKey7 = "co_alphaLine";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
            }
            hSprite.alpha = cast(v08, Float);
        }
        {
            var inlineL113_6: String = GetText.inlineL113(Lang.t, "Plus grande quantité de Cellules obtenue en même temps", null);
            var userStatsGreaterQuantityCell: Dynamic = pr.Game.ME.user.userStats.greaterQuantityCell;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_6, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsGreaterQuantityCell) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_7: String = GetText.inlineL113(Lang.t, "Cellules gagnées", null);
            var userStatsCellsEarned: Dynamic = pr.Game.ME.user.userStats.cellsEarned;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_7, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCellsEarned) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_8: String = GetText.inlineL113(Lang.t, "Cellules dépensées", null);
            var userStatsCellsSpent: Dynamic = pr.Game.ME.user.userStats.cellsSpent;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_8, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCellsSpent) + "@PE}"), null, true, flow);
        }
        {
            var zzSmooth: Null<Bool> = null;
            var fContent: h2d.Object = this.fContent;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (fContent != null) {
                fContent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
            var pixelScale: Float = this.get_pixelScale();
            hSprite.scaleY = pixelScale;
            var rpGuiKey7 = "co_alphaLine";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
            }
            hSprite.alpha = cast(v08, Float);
        }
        {
            var inlineL113_9: String = GetText.inlineL113(Lang.t, "Téléportations utilisés", null);
            var userStatsTeleportation: Dynamic = pr.Game.ME.user.userStats.teleportation;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_9, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsTeleportation) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_10: String = GetText.inlineL113(Lang.t, "Soins utilisés", null);
            var userStatsHealUsed: Dynamic = pr.Game.ME.user.userStats.healUsed;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_10, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsHealUsed) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_11: String = GetText.inlineL113(Lang.t, "Malédictions survécues", null);
            var userStatsCurseSurvived: Dynamic = pr.Game.ME.user.userStats.curseSurvived;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_11, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(userStatsCurseSurvived) + "@PE}"), null, true, flow);
        }
    }

    public function showExploration(): Void {
        {
            var inlineL113: String = GetText.inlineL113(Lang.t, "Coffres normaux ouverts", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.normalChestOpened;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_2: String = GetText.inlineL113(Lang.t, "Coffres maudits ouverts", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.cursedChestOpened;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_2, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        {
            var zzSmooth: Null<Bool> = null;
            var fContent: h2d.Object = this.fContent;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (fContent != null) {
                fContent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
            var pixelScale: Float = this.get_pixelScale();
            hSprite.scaleY = pixelScale;
            var rpGuiKey7 = "co_alphaLine";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
            }
            hSprite.alpha = cast(v08, Float);
        }
        {
            var inlineL113_3: String = GetText.inlineL113(Lang.t, "Portails secrets ouverts", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.secretPortalOpened;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_3, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        var total = pr.Game.ME.user.userStats.challengeSucceded + pr.Game.ME.user.userStats.challengeFailed;
        var suc: Float;
        if (total == 0) {
            suc = 0.0;
        } else {
            var value: Float = pr.Game.ME.user.userStats.challengeSucceded / total * 100.0;
            var precision: Null<Int> = 1;
            if (precision == null) precision = 2;
            var digits = cast(precision,Int);
            if (0 >= digits) {
                var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                var value3: Float = value2;
                suc = value3;
            } else {
                var value4: Float = Math.pow(10.0, digits);
                var value5: Float = value * value4;
                var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                var value6: Float = value2;
                suc = value6 / value4;
            }
        }
        {
            var inlineL113_4: String = GetText.inlineL113(Lang.t, "Défis de portail secret réussis", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.challengeSucceded + " (" + suc + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_4, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        var fail: Float;
        if (total == 0) {
            fail = 0.0;
        } else {
            var value: Float = pr.Game.ME.user.userStats.challengeFailed / total * 100.0;
            var precision: Null<Int> = 1;
            if (precision == null) precision = 2;
            var digits = cast(precision,Int);
            if (0 >= digits) {
                var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                var value3: Float = value2;
                fail = value3;
            } else {
                var value4: Float = Math.pow(10.0, digits);
                var value5: Float = value * value4;
                var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                var value6: Float = value2;
                fail = value6 / value4;
            }
        }
        {
            var inlineL113_5: String = GetText.inlineL113(Lang.t, "Défis de portail secret ratés", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.challengeFailed + " (" + fail + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_5, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        {
            var zzSmooth: Null<Bool> = null;
            var fContent: h2d.Object = this.fContent;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (fContent != null) {
                fContent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
            var pixelScale: Float = this.get_pixelScale();
            hSprite.scaleY = pixelScale;
            var rpGuiKey7 = "co_alphaLine";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
            }
            hSprite.alpha = cast(v08, Float);
        }
        var total = pr.Game.ME.user.userStats.timedDoorChallSucceeded + pr.Game.ME.user.userStats.timedDoorChallFailed;
        var suc: Float;
        if (total == 0) {
            suc = 0.0;
        } else {
            var value: Float = pr.Game.ME.user.userStats.timedDoorChallSucceeded / total * 100.0;
            var precision: Null<Int> = 1;
            if (precision == null) precision = 2;
            var digits = cast(precision,Int);
            if (0 >= digits) {
                var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                var value3: Float = value2;
                suc = value3;
            } else {
                var value4: Float = Math.pow(10.0, digits);
                var value5: Float = value * value4;
                var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                var value6: Float = value2;
                suc = value6 / value4;
            }
        }
        var fail: Float;
        if (total == 0) {
            fail = 0.0;
        } else {
            var value: Float = pr.Game.ME.user.userStats.timedDoorChallFailed / total * 100.0;
            var precision: Null<Int> = 1;
            if (precision == null) precision = 2;
            var digits = cast(precision,Int);
            if (0 >= digits) {
                var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                var value3: Float = value2;
                fail = value3;
            } else {
                var value4: Float = Math.pow(10.0, digits);
                var value5: Float = value * value4;
                var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                var value6: Float = value2;
                fail = value6 / value4;
            }
        }
        {
            var inlineL113_6: String = GetText.inlineL113(Lang.t, "Défis de porte chronométré réussis", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.timedDoorChallSucceeded + " (" + suc + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_6, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_7: String = GetText.inlineL113(Lang.t, "Défis de porte chronométré ratés", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.timedDoorChallFailed + " (" + fail + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_7, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        {
            var zzSmooth: Null<Bool> = null;
            var fContent: h2d.Object = this.fContent;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (fContent != null) {
                fContent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
            var pixelScale: Float = this.get_pixelScale();
            hSprite.scaleY = pixelScale;
            var rpGuiKey7 = "co_alphaLine";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
            }
            hSprite.alpha = cast(v08, Float);
        }
        var total = pr.Game.ME.user.userStats.perfectKillsChallSucceeded + pr.Game.ME.user.userStats.perfectKillsChallFailed;
        var suc: Float;
        if (total == 0) {
            suc = 0.0;
        } else {
            var value: Float = pr.Game.ME.user.userStats.perfectKillsChallSucceeded / total * 100.0;
            var precision: Null<Int> = 1;
            if (precision == null) precision = 2;
            var digits = cast(precision,Int);
            if (0 >= digits) {
                var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                var value3: Float = value2;
                suc = value3;
            } else {
                var value4: Float = Math.pow(10.0, digits);
                var value5: Float = value * value4;
                var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                var value6: Float = value2;
                suc = value6 / value4;
            }
        }
        var fail: Float;
        if (total == 0) {
            fail = 0.0;
        } else {
            var value: Float = pr.Game.ME.user.userStats.perfectKillsChallFailed / total * 100.0;
            var precision: Null<Int> = 1;
            if (precision == null) precision = 2;
            var digits = cast(precision,Int);
            if (0 >= digits) {
                var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                var value3: Float = value2;
                fail = value3;
            } else {
                var value4: Float = Math.pow(10.0, digits);
                var value5: Float = value * value4;
                var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                var value6: Float = value2;
                fail = value6 / value4;
            }
        }
        {
            var inlineL113_8: String = GetText.inlineL113(Lang.t, "Défis de porte de perfection réussis", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.perfectKillsChallSucceeded + " (" + suc + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_8, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        {
            var inlineL113_9: String = GetText.inlineL113(Lang.t, "Défis de porte de perfection ratés", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.perfectKillsChallFailed + " (" + fail + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(inlineL113_9, null, true, flow);
            var n2: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n2;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
    }

    public function showBiomes(): Void {
        for (b in pr.Game.ME.user.userStats.biomes) {
            var l: Rows.LevelRow2;
            l = Data.level.byId.get(b.id);
            if (l == null) {
                continue;
            }
            if (l.group != 0) {
                continue;
            }
            var name: String = Lang.t.get((cast Data.level.byId.get(b.id) : Rows.LevelRow2).name, null);
            var bReached: Dynamic = b.reached;
            var flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var v02: Null<Float> = (cast Data.gui.byId.get("st_counterReducing") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "st_counterReducing";
                }
                var n: Int = Std.int(this.get_pixelScale() * cast(v02, Float));
                this.fContent.getProperties(flow).paddingTop = -n;
            }
            var makeText: Text = Assets.makeText(name, null, true, flow);
            var minWidth: Null<Int> = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties = flow.getProperties(makeText);
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(bReached) + "@PE}"), null, true, flow);
        }
    }

    public function showMonster(): Void {
        var layoutKey: String;
        var hSprite3: HSprite = null;
        var hSprite: HSprite = null;
        var pivot2: SpritePivot = null;
        var n: Int = 0;
        for (m1 in pr.Game.ME.user.userStats.monsters) {
            n += m1.killed;
        }
        {
        var totalLabel: String = GetText.inlineL113(Lang.t, "Total de monstres occis", null);
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            layoutKey = "st_counterReducing";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            this.fContent.getProperties(flow).paddingTop = -(Std.int(this.get_pixelScale() * cast(v02, Float)));
        }
        var makeText2: Text = Assets.makeText(totalLabel, null, true, flow);
        var maxWidthWanted: Float;
        maxWidthWanted = flow.getProperties(makeText2).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText2.maxWidthWanted = maxWidthWanted;
        makeText2.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(n) + "@PE}"), null, true, flow);
        }
        {
        var eliteLabel: String = GetText.inlineL113(Lang.t, "Total de monstres élites occis", null);
        var n2: Int = 0;
        for (monster in pr.Game.ME.user.userStats.monsters) {
            n2 += monster.elites;
        }
        var flow3: h2d.Flow = new h2d.Flow(this.fContent);
        if (this.fContent.children.length > 1) {
            layoutKey = "st_counterReducing";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            this.fContent.getProperties(flow3).paddingTop = -(Std.int(this.get_pixelScale() * cast(v03, Float)));
        }
        var makeText3: Text = Assets.makeText(eliteLabel, null, true, flow3);
        var maxWidthWanted2: Float;
        maxWidthWanted2 = flow3.getProperties(makeText3).minWidth = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
        makeText3.maxWidthWanted = maxWidthWanted2;
        makeText3.onResize();
        Assets.makeText(Lang.t.untranslated("{" + Std.string(n2) + "@PE}"), null, true, flow3);
        }
        var rtIterator2629Rows = (cast (cast (Data.mob.all)) : Array<Rows.MobRow>);
        var rtIterator2629Index: Int = 0;
        while (rtIterator2629Index < rtIterator2629Rows.length) {
            var m = rtIterator2629Rows[rtIterator2629Index++];
            if (m.active) {
                for (ms in pr.Game.ME.user.userStats.monsters) {
                    if (ms.id == m.id && !cast(m.props.hideInStatPanel, Bool) && !tool.DLC.mobIsPressHidden(m.id)) {
                        var msId: String = ms.id;
                        var msKilled: Int = ms.killed;
                        var msKilledBy: Int = ms.killedBy;
                        hSprite3 = null;
                        try {
                            var zzSmooth17: Null<Bool> = null;
                            hSprite = new HSprite(Assets.lib.get("atlas/monsters.atlas"), msId, 0);
                            var zzParent: h2d.Object = null;
                            if (zzParent != null) {
                                zzParent.addChild(hSprite);
                            }
                            pivot2 = hSprite.pivot;
                            pivot2.centerFactorX = 0.0;
                            pivot2.centerFactorY = 0.0;
                            pivot2.usingFactor = true;
                            pivot2.isUndefined = false;
                            if (zzSmooth17 != null) {
                                hSprite.smooth = zzSmooth17;
                            }
                            hSprite3 = hSprite;
                        } catch (n2:Dynamic) {
                        }
                        var zzSmooth18: Null<Bool> = null;
                        var fContent: h2d.Object = this.fContent;
                        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
                        if (fContent != null) {
                            fContent.addChild(hSprite2);
                        }
                        var pivot3: SpritePivot = hSprite2.pivot;
                        pivot3.centerFactorX = 0.0;
                        pivot3.centerFactorY = 0.0;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                        if (zzSmooth18 != null) {
                            hSprite2.smooth = zzSmooth18;
                        }
                        hSprite2.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
                        var pixelScale: Float = this.get_pixelScale();
                        hSprite2.scaleY = pixelScale;
                        layoutKey = "co_alphaLine";
                        var v04: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v04 == null) {
                            throw "Castle - GUI : there is no float value for " + layoutKey;
                        }
                        hSprite2.alpha = cast(v04, Float);
                        var flow4: h2d.Flow = new h2d.Flow(this.fContent);
                        flow4.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        var flow5: h2d.Flow = new h2d.Flow(flow4);
                        flow5.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
                        flow5.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        if (hSprite3 != null) {
                            var scaleX: Float = this.get_pixelScale() * 0.5;
                            hSprite3.scaleX = scaleX;
                            hSprite3.scaleY = scaleX;
                            flow5.addChild(hSprite3);
                        }
                        flow5.set_minWidth(flow5.set_maxWidth(Std.int(cast(this.fContent.minWidth, Int) * 0.25)));
                        flow5.set_minHeight(Std.int(this.get_pixelScale()));
                        flow5.reflow();
                        var flow6: h2d.Flow = new h2d.Flow(flow4);
                        flow6.set_isVertical(true);
                        flow6.set_verticalSpacing(Std.int(this.get_pixelScale() * 3.0));
                        Assets.makeText(Lang.t.get((cast Data.mob.byId.get(msId) : Rows.MobRow).name, null), Text.COLORS.get("MO"), true, flow6);
                        var get2: String = Lang.t.get("Que vous avez tué", null);
                        var minWidth2: Int = cast(flow5.minWidth, Int);
                        var flow2: h2d.Flow = new h2d.Flow((flow6 != null ? flow6 : this.fContent));
                        var makeText4: Text = Assets.makeText(get2, null, true, flow2);
                        var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75 - minWidth2);
                        var properties3: h2d.Flow.FlowProperties = flow2.getProperties(makeText4);
                        var minWidth: Null<Int> = n3;
                        properties3.minWidth = minWidth;
                        makeText4.maxWidthWanted = cast(minWidth, Int);
                        makeText4.onResize();
                        Assets.makeText(Lang.t.untranslated("{" + Std.string(msKilled) + "@PE}"), null, true, flow2);
                        var get3: String = Lang.t.get("Qui vous ont tué", null);
                        var minWidth3: Int = cast(flow5.minWidth, Int);
                        var flow7: h2d.Flow = new h2d.Flow((flow6 != null ? flow6 : this.fContent));
                        var makeText5: Text = Assets.makeText(get3, null, true, flow7);
                        var n4: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75 - minWidth3);
                        var properties4: h2d.Flow.FlowProperties = flow7.getProperties(makeText5);
                        var minWidth4: Null<Int> = n4;
                        properties4.minWidth = minWidth4;
                        makeText5.maxWidthWanted = cast(minWidth4, Int);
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
        {
            var inlineL113: String = GetText.inlineL113(Lang.t, "Morts", null);
            var rpValue: Int = ({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; });
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        var n = 0; for (mob in pr.Game.ME.user.userStats.monsters) n += mob.killedBy;
        var prct: Float;
        var value = (({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; }) == 0 ? 0.0 : n / ({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; })) * 100.0;
        var precision: Null<Int> = 1;
        if (precision == null) precision = 2;
        var digits = cast(precision,Int);
        if (0 >= digits) {
            var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var value3: Float = value2;
            prct = value3;
        } else {
            var value4: Float = Math.pow(10.0, digits);
            var value5: Float = value * value4;
            var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
            var value6: Float = value2;
            prct = value6 / value4;
        }
        {
            var inlineL113_2: String = GetText.inlineL113(Lang.t, "Morts par un ennemi", null);
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_2, null, true, flow);
            { var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
                var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
                var minWidth: Null<Int> = n3;
                properties.minWidth = minWidth;
                makeText.maxWidthWanted = cast(minWidth, Int);
                makeText.onResize(); }
            Assets.makeText(Lang.t.untranslated("{" + Std.string(n + " (" + prct + "%)") + "@PE}"), null, true, flow);
        }
        var prct: Float;
        var value = (({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; }) == 0 ? 0.0 : pr.Game.ME.user.userStats.deathByTrap / ({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; })) * 100.0;
        var precision: Null<Int> = 1;
        if (precision == null) precision = 2;
        var digits = cast(precision,Int);
        if (0 >= digits) {
            var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var value3: Float = value2;
            prct = value3;
        } else {
            var value4: Float = Math.pow(10.0, digits);
            var value5: Float = value * value4;
            var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
            var value6: Float = value2;
            prct = value6 / value4;
        }
        {
            var inlineL113_3: String = GetText.inlineL113(Lang.t, "Morts par un piège", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.deathByTrap + " (" + prct + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_3, null, true, flow);
            { var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
                var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
                var minWidth: Null<Int> = n3;
                properties.minWidth = minWidth;
                makeText.maxWidthWanted = cast(minWidth, Int);
                makeText.onResize(); }
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        var prct: Float;
        var value = (({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; }) == 0 ? 0.0 : pr.Game.ME.user.userStats.deathByTrapCL / ({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; })) * 100.0;
        var precision: Null<Int> = 1;
        if (precision == null) precision = 2;
        var digits = cast(precision,Int);
        if (0 >= digits) {
            var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var value3: Float = value2;
            prct = value3;
        } else {
            var value4: Float = Math.pow(10.0, digits);
            var value5: Float = value * value4;
            var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
            var value6: Float = value2;
            prct = value6 / value4;
        }
        {
            var inlineL113_4: String = GetText.inlineL113(Lang.t, "Morts dans une salle de Défi", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.deathByTrapCL + " (" + prct + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_4, null, true, flow);
            { var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
                var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
                var minWidth: Null<Int> = n3;
                properties.minWidth = minWidth;
                makeText.maxWidthWanted = cast(minWidth, Int);
                makeText.onResize(); }
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        var prct: Float;
        var value = (({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; }) == 0 ? 0.0 : pr.Game.ME.user.userStats.deathByFatalFall / ({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; })) * 100.0;
        var precision: Null<Int> = 1;
        if (precision == null) precision = 2;
        var digits = cast(precision,Int);
        if (0 >= digits) {
            var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var value3: Float = value2;
            prct = value3;
        } else {
            var value4: Float = Math.pow(10.0, digits);
            var value5: Float = value * value4;
            var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
            var value6: Float = value2;
            prct = value6 / value4;
        }
        {
            var inlineL113_5: String = GetText.inlineL113(Lang.t, "Morts par chute mortelle", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.deathByFatalFall + " (" + prct + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_5, null, true, flow);
            { var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
                var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
                var minWidth: Null<Int> = n3;
                properties.minWidth = minWidth;
                makeText.maxWidthWanted = cast(minWidth, Int);
                makeText.onResize(); }
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        var prct: Float;
        var value = pr.Game.ME.user.userStats.deathByInfection / ({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; }) * 100.0;
        var precision: Null<Int> = 1;
        if (precision == null) precision = 2;
        var digits = cast(precision,Int);
        if (0 >= digits) {
            var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var value3: Float = value2;
            prct = value3;
        } else {
            var value4: Float = Math.pow(10.0, digits);
            var value5: Float = value * value4;
            var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
            var value6: Float = value2;
            prct = value6 / value4;
        }
        {
            var inlineL113_6: String = GetText.inlineL113(Lang.t, "Morts par infection", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.deathByInfection + " (" + prct + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_6, null, true, flow);
            { var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
                var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
                var minWidth: Null<Int> = n3;
                properties.minWidth = minWidth;
                makeText.maxWidthWanted = cast(minWidth, Int);
                makeText.onResize(); }
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        var prct: Float;
        var value = (({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; }) == 0 ? 0.0 : pr.Game.ME.user.userStats.deathBySuicide / ({ var userUserStats: UserStats = pr.Game.ME.user.userStats; var deaths = 0; deaths += userUserStats.deathByTrapCL; deaths +=  userUserStats.deathByTrap; deaths += userUserStats.deathByFatalFall; deaths += userUserStats.deathByInfection; deaths += userUserStats.deathBySuicide; for (mob in userUserStats.monsters) deaths += mob.killedBy; deaths; })) * 100.0;
        var precision: Null<Int> = 1;
        if (precision == null) precision = 2;
        var digits = cast(precision,Int);
        if (0 >= digits) {
            var value2 = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var value3: Float = value2;
            prct = value3;
        } else {
            var value4: Float = Math.pow(10.0, digits);
            var value5: Float = value * value4;
            var value2 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
            var value6: Float = value2;
            prct = value6 / value4;
        }
        {
            var inlineL113_7: String = GetText.inlineL113(Lang.t, "Morts par suicide", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.deathBySuicide + " (" + prct + "%)";
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_7, null, true, flow);
            { var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
                var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
                var minWidth: Null<Int> = n3;
                properties.minWidth = minWidth;
                makeText.maxWidthWanted = cast(minWidth, Int);
                makeText.onResize(); }
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
        {
            var zzSmooth: Null<Bool> = null;
            var fContent: h2d.Object = this.fContent;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            if (fContent != null) {
                fContent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
            var pixelScale: Float = this.get_pixelScale();
            hSprite.scaleY = pixelScale;
            var rpGuiKey7 = "co_alphaLine";
            var v08: Null<Float> = (cast Data.gui.byId.get(rpGuiKey7) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v08 == null) {
                throw "Castle - GUI : there is no float value for " + rpGuiKey7;
            }
            hSprite.alpha = cast(v08, Float);
        }
        {
            var inlineL113_8: String = GetText.inlineL113(Lang.t, "Cellules perdus", null);
            var rpValue: Dynamic = pr.Game.ME.user.userStats.cellsLost;
            var flow: h2d.Flow = new h2d.Flow(this.fContent);
            if (this.fContent.children.length > 1) {
                var rpGuiKey12 = "st_counterReducing";
                var v013: Null<Float> = (cast Data.gui.byId.get(rpGuiKey12) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v013 == null) {
                    throw "Castle - GUI : there is no float value for " + rpGuiKey12;
                }
                var n2: Int = Std.int(this.get_pixelScale() * cast(v013, Float));
                this.fContent.getProperties(flow).paddingTop = -n2;
            }
            var makeText: Text = Assets.makeText(inlineL113_8, null, true, flow);
            var n3: Int = Std.int(cast(this.fContent.minWidth, Int) * 0.75);
            var properties: h2d.Flow.FlowProperties = flow.getProperties(makeText);
            var minWidth: Null<Int> = n3;
            properties.minWidth = minWidth;
            makeText.maxWidthWanted = cast(minWidth, Int);
            makeText.onResize();
            Assets.makeText(Lang.t.untranslated("{" + Std.string(rpValue) + "@PE}"), null, true, flow);
        }
    }

    public function showAchievements(): Void {
        {
        var biomeReachedCourtyard: EAchievement = EAchievement.BIOME_REACHED_COURTYARD;
        var hasAchievement2: Bool = Achievements.hasAchievement(biomeReachedCourtyard);
        var flow: h2d.Flow = new h2d.Flow(this.fContent);
        flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile: h2d.Tile;
        switch (biomeReachedCourtyard) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement2 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement2 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement2 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile = Assets.achievements.getTile((hasAchievement2 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement2 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile = Assets.achievements.getTile(Std.string(biomeReachedCourtyard) + (hasAchievement2 ? "" : "Off"));
        }
        var bitmap: h2d.Bitmap = new h2d.Bitmap(tile, flow);
        var scaleX: Float = this.get_pixelScale() * 0.5;
        bitmap.scaleX = scaleX;
        bitmap.scaleY = scaleX;
        var flow2: h2d.Flow = new h2d.Flow(flow);
        flow2.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow2.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow2.set_isVertical(true);
        var maxWidthWanted = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap.tile.width * bitmap.scaleX - flow.horizontalSpacing);
        var str: String = (!hasAchievement2 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedCourtyard));
        var makeText2: Text = Assets.makeText(str, null, true, flow2);
        makeText2.maxWidthWanted = maxWidthWanted;
        makeText2.onResize();
        var str2: String = (!hasAchievement2 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedCourtyard));
        var makeText3: Text = Assets.makeText(str2, Text.COLORS.get("ST"), false, flow2);
        makeText3.maxWidthWanted = maxWidthWanted;
        makeText3.onResize();
        if (!hasAchievement2) {
            flow2.alpha = 0.5;
        }
        }
        {
        var biomeReachedPrisonroof: EAchievement = EAchievement.BIOME_REACHED_PRISONROOF;
        var hasAchievement3: Bool = Achievements.hasAchievement(biomeReachedPrisonroof);
        var flow3: h2d.Flow = new h2d.Flow(this.fContent);
        flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow3.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile2: h2d.Tile;
        switch (biomeReachedPrisonroof) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile2 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement3 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile2 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement3 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile2 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement3 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile2 = Assets.achievements.getTile((hasAchievement3 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement3 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile2 = Assets.achievements.getTile(Std.string(biomeReachedPrisonroof) + (hasAchievement3 ? "" : "Off"));
        }
        var bitmap2: h2d.Bitmap = new h2d.Bitmap(tile2, flow3);
        var scaleX2: Float = this.get_pixelScale() * 0.5;
        bitmap2.scaleX = scaleX2;
        bitmap2.scaleY = scaleX2;
        var flow4: h2d.Flow = new h2d.Flow(flow3);
        flow4.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow4.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow4.set_isVertical(true);
        var maxWidthWanted4 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap2.tile.width * bitmap2.scaleX - flow3.horizontalSpacing);
        var str3: String = (!hasAchievement3 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedPrisonroof));
        var makeText4: Text = Assets.makeText(str3, null, true, flow4);
        makeText4.maxWidthWanted = maxWidthWanted4;
        makeText4.onResize();
        var str4: String = (!hasAchievement3 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedPrisonroof));
        var makeText5: Text = Assets.makeText(str4, Text.COLORS.get("ST"), false, flow4);
        makeText5.maxWidthWanted = maxWidthWanted4;
        makeText5.onResize();
        if (!hasAchievement3) {
            flow4.alpha = 0.5;
        }
        }
        {
        var biomeReachedBridge: EAchievement = EAchievement.BIOME_REACHED_BRIDGE;
        var hasAchievement4: Bool = Achievements.hasAchievement(biomeReachedBridge);
        var flow5: h2d.Flow = new h2d.Flow(this.fContent);
        flow5.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow5.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile3: h2d.Tile;
        switch (biomeReachedBridge) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile3 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement4 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile3 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement4 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile3 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement4 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile3 = Assets.achievements.getTile((hasAchievement4 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement4 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile3 = Assets.achievements.getTile(Std.string(biomeReachedBridge) + (hasAchievement4 ? "" : "Off"));
        }
        var bitmap3: h2d.Bitmap = new h2d.Bitmap(tile3, flow5);
        var scaleX3: Float = this.get_pixelScale() * 0.5;
        bitmap3.scaleX = scaleX3;
        bitmap3.scaleY = scaleX3;
        var flow6: h2d.Flow = new h2d.Flow(flow5);
        flow6.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow6.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow6.set_isVertical(true);
        var maxWidthWanted5 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap3.tile.width * bitmap3.scaleX - flow5.horizontalSpacing);
        var str5: String = (!hasAchievement4 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedBridge));
        var makeText6: Text = Assets.makeText(str5, null, true, flow6);
        makeText6.maxWidthWanted = maxWidthWanted5;
        makeText6.onResize();
        var str6: String = (!hasAchievement4 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedBridge));
        var makeText7: Text = Assets.makeText(str6, Text.COLORS.get("ST"), false, flow6);
        makeText7.maxWidthWanted = maxWidthWanted5;
        makeText7.onResize();
        if (!hasAchievement4) {
            flow6.alpha = 0.5;
        }
        }
        {
        var biomeReachedOssuary: EAchievement = EAchievement.BIOME_REACHED_OSSUARY;
        var hasAchievement5: Bool = Achievements.hasAchievement(biomeReachedOssuary);
        var flow7: h2d.Flow = new h2d.Flow(this.fContent);
        flow7.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow7.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile4: h2d.Tile;
        switch (biomeReachedOssuary) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile4 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement5 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile4 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement5 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile4 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement5 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile4 = Assets.achievements.getTile((hasAchievement5 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement5 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile4 = Assets.achievements.getTile(Std.string(biomeReachedOssuary) + (hasAchievement5 ? "" : "Off"));
        }
        var bitmap4: h2d.Bitmap = new h2d.Bitmap(tile4, flow7);
        var scaleX4: Float = this.get_pixelScale() * 0.5;
        bitmap4.scaleX = scaleX4;
        bitmap4.scaleY = scaleX4;
        var flow8: h2d.Flow = new h2d.Flow(flow7);
        flow8.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow8.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow8.set_isVertical(true);
        var maxWidthWanted7 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap4.tile.width * bitmap4.scaleX - flow7.horizontalSpacing);
        var str7: String = (!hasAchievement5 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedOssuary));
        var makeText8: Text = Assets.makeText(str7, null, true, flow8);
        makeText8.maxWidthWanted = maxWidthWanted7;
        makeText8.onResize();
        var str8: String = (!hasAchievement5 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedOssuary));
        var makeText9: Text = Assets.makeText(str8, Text.COLORS.get("ST"), false, flow8);
        makeText9.maxWidthWanted = maxWidthWanted7;
        makeText9.onResize();
        if (!hasAchievement5) {
            flow8.alpha = 0.5;
        }
        }
        {
        var biomeReachedSewers: EAchievement = EAchievement.BIOME_REACHED_SEWERS;
        var hasAchievement6: Bool = Achievements.hasAchievement(biomeReachedSewers);
        var flow9: h2d.Flow = new h2d.Flow(this.fContent);
        flow9.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow9.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile5: h2d.Tile;
        switch (biomeReachedSewers) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile5 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement6 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile5 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement6 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile5 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement6 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile5 = Assets.achievements.getTile((hasAchievement6 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement6 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile5 = Assets.achievements.getTile(Std.string(biomeReachedSewers) + (hasAchievement6 ? "" : "Off"));
        }
        var bitmap5: h2d.Bitmap = new h2d.Bitmap(tile5, flow9);
        var scaleX5: Float = this.get_pixelScale() * 0.5;
        bitmap5.scaleX = scaleX5;
        bitmap5.scaleY = scaleX5;
        var flow10: h2d.Flow = new h2d.Flow(flow9);
        flow10.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow10.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow10.set_isVertical(true);
        var maxWidthWanted9 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap5.tile.width * bitmap5.scaleX - flow9.horizontalSpacing);
        var str9: String = (!hasAchievement6 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedSewers));
        var makeText10: Text = Assets.makeText(str9, null, true, flow10);
        makeText10.maxWidthWanted = maxWidthWanted9;
        makeText10.onResize();
        var str10: String = (!hasAchievement6 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedSewers));
        var makeText11: Text = Assets.makeText(str10, Text.COLORS.get("ST"), false, flow10);
        makeText11.maxWidthWanted = maxWidthWanted9;
        makeText11.onResize();
        if (!hasAchievement6) {
            flow10.alpha = 0.5;
        }
        }
        {
        var biomeReachedSewersdepth: EAchievement = EAchievement.BIOME_REACHED_SEWERSDEPTH;
        var hasAchievement7: Bool = Achievements.hasAchievement(biomeReachedSewersdepth);
        var flow11: h2d.Flow = new h2d.Flow(this.fContent);
        flow11.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow11.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile6: h2d.Tile;
        switch (biomeReachedSewersdepth) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile6 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement7 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile6 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement7 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile6 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement7 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile6 = Assets.achievements.getTile((hasAchievement7 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement7 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile6 = Assets.achievements.getTile(Std.string(biomeReachedSewersdepth) + (hasAchievement7 ? "" : "Off"));
        }
        var bitmap6: h2d.Bitmap = new h2d.Bitmap(tile6, flow11);
        var scaleX6: Float = this.get_pixelScale() * 0.5;
        bitmap6.scaleX = scaleX6;
        bitmap6.scaleY = scaleX6;
        var flow12: h2d.Flow = new h2d.Flow(flow11);
        flow12.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow12.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow12.set_isVertical(true);
        var maxWidthWanted2 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap6.tile.width * bitmap6.scaleX - flow11.horizontalSpacing);
        var str11: String = (!hasAchievement7 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedSewersdepth));
        var makeText12: Text = Assets.makeText(str11, null, true, flow12);
        makeText12.maxWidthWanted = maxWidthWanted2;
        makeText12.onResize();
        var str12: String = (!hasAchievement7 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedSewersdepth));
        var makeText13: Text = Assets.makeText(str12, Text.COLORS.get("ST"), false, flow12);
        makeText13.maxWidthWanted = maxWidthWanted2;
        makeText13.onResize();
        if (!hasAchievement7) {
            flow12.alpha = 0.5;
        }
        }
        {
        var biomeReachedBeholderpit: EAchievement = EAchievement.BIOME_REACHED_BEHOLDERPIT;
        var hasAchievement8: Bool = Achievements.hasAchievement(biomeReachedBeholderpit);
        var flow13: h2d.Flow = new h2d.Flow(this.fContent);
        flow13.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow13.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile7: h2d.Tile;
        switch (biomeReachedBeholderpit) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile7 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement8 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile7 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement8 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile7 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement8 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile7 = Assets.achievements.getTile((hasAchievement8 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement8 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile7 = Assets.achievements.getTile(Std.string(biomeReachedBeholderpit) + (hasAchievement8 ? "" : "Off"));
        }
        var bitmap7: h2d.Bitmap = new h2d.Bitmap(tile7, flow13);
        var scaleX7: Float = this.get_pixelScale() * 0.5;
        bitmap7.scaleX = scaleX7;
        bitmap7.scaleY = scaleX7;
        var flow14: h2d.Flow = new h2d.Flow(flow13);
        flow14.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow14.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow14.set_isVertical(true);
        var maxWidthWanted3 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap7.tile.width * bitmap7.scaleX - flow13.horizontalSpacing);
        var str13: String = (!hasAchievement8 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedBeholderpit));
        var makeText14: Text = Assets.makeText(str13, null, true, flow14);
        makeText14.maxWidthWanted = maxWidthWanted3;
        makeText14.onResize();
        var str14: String = (!hasAchievement8 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedBeholderpit));
        var makeText15: Text = Assets.makeText(str14, Text.COLORS.get("ST"), false, flow14);
        makeText15.maxWidthWanted = maxWidthWanted3;
        makeText15.onResize();
        if (!hasAchievement8) {
            flow14.alpha = 0.5;
        }
        }
        {
        var biomeReachedGreenhouse: EAchievement = EAchievement.BIOME_REACHED_GREENHOUSE;
        var hasAchievement9: Bool = Achievements.hasAchievement(biomeReachedGreenhouse);
        var flow15: h2d.Flow = new h2d.Flow(this.fContent);
        flow15.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow15.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile8: h2d.Tile;
        switch (biomeReachedGreenhouse) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile8 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement9 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile8 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement9 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile8 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement9 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile8 = Assets.achievements.getTile((hasAchievement9 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement9 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile8 = Assets.achievements.getTile(Std.string(biomeReachedGreenhouse) + (hasAchievement9 ? "" : "Off"));
        }
        var bitmap8: h2d.Bitmap = new h2d.Bitmap(tile8, flow15);
        var scaleX8: Float = this.get_pixelScale() * 0.5;
        bitmap8.scaleX = scaleX8;
        bitmap8.scaleY = scaleX8;
        var flow16: h2d.Flow = new h2d.Flow(flow15);
        flow16.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow16.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow16.set_isVertical(true);
        var maxWidthWanted15 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap8.tile.width * bitmap8.scaleX - flow15.horizontalSpacing);
        var str15: String = (!hasAchievement9 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedGreenhouse));
        var makeText16: Text = Assets.makeText(str15, null, true, flow16);
        makeText16.maxWidthWanted = maxWidthWanted15;
        makeText16.onResize();
        var str16: String = (!hasAchievement9 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedGreenhouse));
        var makeText17: Text = Assets.makeText(str16, Text.COLORS.get("ST"), false, flow16);
        makeText17.maxWidthWanted = maxWidthWanted15;
        makeText17.onResize();
        if (!hasAchievement9) {
            flow16.alpha = 0.5;
        }
        }
        {
        var biomeReachedSwamp: EAchievement = EAchievement.BIOME_REACHED_SWAMP;
        var hasAchievement10: Bool = Achievements.hasAchievement(biomeReachedSwamp);
        var flow17: h2d.Flow = new h2d.Flow(this.fContent);
        flow17.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow17.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile9: h2d.Tile;
        switch (biomeReachedSwamp) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile9 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement10 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile9 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement10 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile9 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement10 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile9 = Assets.achievements.getTile((hasAchievement10 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement10 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile9 = Assets.achievements.getTile(Std.string(biomeReachedSwamp) + (hasAchievement10 ? "" : "Off"));
        }
        var bitmap9: h2d.Bitmap = new h2d.Bitmap(tile9, flow17);
        var scaleX9: Float = this.get_pixelScale() * 0.5;
        bitmap9.scaleX = scaleX9;
        bitmap9.scaleY = scaleX9;
        var flow18: h2d.Flow = new h2d.Flow(flow17);
        flow18.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow18.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow18.set_isVertical(true);
        var maxWidthWanted17 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap9.tile.width * bitmap9.scaleX - flow17.horizontalSpacing);
        var str17: String = (!hasAchievement10 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedSwamp));
        var makeText18: Text = Assets.makeText(str17, null, true, flow18);
        makeText18.maxWidthWanted = maxWidthWanted17;
        makeText18.onResize();
        var str18: String = (!hasAchievement10 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedSwamp));
        var makeText19: Text = Assets.makeText(str18, Text.COLORS.get("ST"), false, flow18);
        makeText19.maxWidthWanted = maxWidthWanted17;
        makeText19.onResize();
        if (!hasAchievement10) {
            flow18.alpha = 0.5;
        }
        }
        {
        var biomeReachedSwampheart: EAchievement = EAchievement.BIOME_REACHED_SWAMPHEART;
        var hasAchievement11: Bool = Achievements.hasAchievement(biomeReachedSwampheart);
        var flow19: h2d.Flow = new h2d.Flow(this.fContent);
        flow19.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow19.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile10: h2d.Tile;
        switch (biomeReachedSwampheart) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile10 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement11 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile10 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement11 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile10 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement11 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile10 = Assets.achievements.getTile((hasAchievement11 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement11 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile10 = Assets.achievements.getTile(Std.string(biomeReachedSwampheart) + (hasAchievement11 ? "" : "Off"));
        }
        var bitmap10: h2d.Bitmap = new h2d.Bitmap(tile10, flow19);
        var scaleX10: Float = this.get_pixelScale() * 0.5;
        bitmap10.scaleX = scaleX10;
        bitmap10.scaleY = scaleX10;
        var flow20: h2d.Flow = new h2d.Flow(flow19);
        flow20.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow20.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow20.set_isVertical(true);
        var maxWidthWanted20 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap10.tile.width * bitmap10.scaleX - flow19.horizontalSpacing);
        var str19: String = (!hasAchievement11 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedSwampheart));
        var makeText20: Text = Assets.makeText(str19, null, true, flow20);
        makeText20.maxWidthWanted = maxWidthWanted20;
        makeText20.onResize();
        var str20: String = (!hasAchievement11 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedSwampheart));
        var makeText21: Text = Assets.makeText(str20, Text.COLORS.get("ST"), false, flow20);
        makeText21.maxWidthWanted = maxWidthWanted20;
        makeText21.onResize();
        if (!hasAchievement11) {
            flow20.alpha = 0.5;
        }
        }
        {
        var biomeReachedTumulus: EAchievement = EAchievement.BIOME_REACHED_TUMULUS;
        var hasAchievement12: Bool = Achievements.hasAchievement(biomeReachedTumulus);
        var flow21: h2d.Flow = new h2d.Flow(this.fContent);
        flow21.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow21.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile11: h2d.Tile;
        switch (biomeReachedTumulus) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile11 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement12 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile11 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement12 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile11 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement12 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile11 = Assets.achievements.getTile((hasAchievement12 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement12 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile11 = Assets.achievements.getTile(Std.string(biomeReachedTumulus) + (hasAchievement12 ? "" : "Off"));
        }
        var bitmap11: h2d.Bitmap = new h2d.Bitmap(tile11, flow21);
        var scaleX11: Float = this.get_pixelScale() * 0.5;
        bitmap11.scaleX = scaleX11;
        bitmap11.scaleY = scaleX11;
        var flow22: h2d.Flow = new h2d.Flow(flow21);
        flow22.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow22.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow22.set_isVertical(true);
        var maxWidthWanted21 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap11.tile.width * bitmap11.scaleX - flow21.horizontalSpacing);
        var str21: String = (!hasAchievement12 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedTumulus));
        var makeText22: Text = Assets.makeText(str21, null, true, flow22);
        makeText22.maxWidthWanted = maxWidthWanted21;
        makeText22.onResize();
        var str22: String = (!hasAchievement12 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedTumulus));
        var makeText23: Text = Assets.makeText(str22, Text.COLORS.get("ST"), false, flow22);
        makeText23.maxWidthWanted = maxWidthWanted21;
        makeText23.onResize();
        if (!hasAchievement12) {
            flow22.alpha = 0.5;
        }
        }
        {
        var biomeReachedCliff: EAchievement = EAchievement.BIOME_REACHED_CLIFF;
        var hasAchievement13: Bool = Achievements.hasAchievement(biomeReachedCliff);
        var flow23: h2d.Flow = new h2d.Flow(this.fContent);
        flow23.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow23.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile12: h2d.Tile;
        switch (biomeReachedCliff) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile12 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement13 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile12 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement13 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile12 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement13 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile12 = Assets.achievements.getTile((hasAchievement13 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement13 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile12 = Assets.achievements.getTile(Std.string(biomeReachedCliff) + (hasAchievement13 ? "" : "Off"));
        }
        var bitmap12: h2d.Bitmap = new h2d.Bitmap(tile12, flow23);
        var scaleX12: Float = this.get_pixelScale() * 0.5;
        bitmap12.scaleX = scaleX12;
        bitmap12.scaleY = scaleX12;
        var flow24: h2d.Flow = new h2d.Flow(flow23);
        flow24.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow24.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow24.set_isVertical(true);
        var maxWidthWanted23 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap12.tile.width * bitmap12.scaleX - flow23.horizontalSpacing);
        var str23: String = (!hasAchievement13 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedCliff));
        var makeText24: Text = Assets.makeText(str23, null, true, flow24);
        makeText24.maxWidthWanted = maxWidthWanted23;
        makeText24.onResize();
        var str24: String = (!hasAchievement13 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedCliff));
        var makeText25: Text = Assets.makeText(str24, Text.COLORS.get("ST"), false, flow24);
        makeText25.maxWidthWanted = maxWidthWanted23;
        makeText25.onResize();
        if (!hasAchievement13) {
            flow24.alpha = 0.5;
        }
        }
        {
        var biomeReachedGardener: EAchievement = EAchievement.BIOME_REACHED_GARDENER;
        var hasAchievement14: Bool = Achievements.hasAchievement(biomeReachedGardener);
        var flow25: h2d.Flow = new h2d.Flow(this.fContent);
        flow25.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow25.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile13: h2d.Tile;
        switch (biomeReachedGardener) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile13 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement14 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile13 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement14 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile13 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement14 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile13 = Assets.achievements.getTile((hasAchievement14 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement14 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile13 = Assets.achievements.getTile(Std.string(biomeReachedGardener) + (hasAchievement14 ? "" : "Off"));
        }
        var bitmap13: h2d.Bitmap = new h2d.Bitmap(tile13, flow25);
        var scaleX13: Float = this.get_pixelScale() * 0.5;
        bitmap13.scaleX = scaleX13;
        bitmap13.scaleY = scaleX13;
        var flow26: h2d.Flow = new h2d.Flow(flow25);
        flow26.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow26.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow26.set_isVertical(true);
        var maxWidthWanted6 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap13.tile.width * bitmap13.scaleX - flow25.horizontalSpacing);
        var str25: String = (!hasAchievement14 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedGardener));
        var makeText26: Text = Assets.makeText(str25, null, true, flow26);
        makeText26.maxWidthWanted = maxWidthWanted6;
        makeText26.onResize();
        var str26: String = (!hasAchievement14 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedGardener));
        var makeText27: Text = Assets.makeText(str26, Text.COLORS.get("ST"), false, flow26);
        makeText27.maxWidthWanted = maxWidthWanted6;
        makeText27.onResize();
        if (!hasAchievement14) {
            flow26.alpha = 0.5;
        }
        }
        {
        var biomeReachedStiltvillage: EAchievement = EAchievement.BIOME_REACHED_STILTVILLAGE;
        var hasAchievement15: Bool = Achievements.hasAchievement(biomeReachedStiltvillage);
        var flow27: h2d.Flow = new h2d.Flow(this.fContent);
        flow27.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow27.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile14: h2d.Tile;
        switch (biomeReachedStiltvillage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile14 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement15 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile14 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement15 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile14 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement15 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile14 = Assets.achievements.getTile((hasAchievement15 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement15 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile14 = Assets.achievements.getTile(Std.string(biomeReachedStiltvillage) + (hasAchievement15 ? "" : "Off"));
        }
        var bitmap14: h2d.Bitmap = new h2d.Bitmap(tile14, flow27);
        var scaleX14: Float = this.get_pixelScale() * 0.5;
        bitmap14.scaleX = scaleX14;
        bitmap14.scaleY = scaleX14;
        var flow28: h2d.Flow = new h2d.Flow(flow27);
        flow28.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow28.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow28.set_isVertical(true);
        var maxWidthWanted8 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap14.tile.width * bitmap14.scaleX - flow27.horizontalSpacing);
        var str27: String = (!hasAchievement15 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedStiltvillage));
        var makeText28: Text = Assets.makeText(str27, null, true, flow28);
        makeText28.maxWidthWanted = maxWidthWanted8;
        makeText28.onResize();
        var str28: String = (!hasAchievement15 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedStiltvillage));
        var makeText29: Text = Assets.makeText(str28, Text.COLORS.get("ST"), false, flow28);
        makeText29.maxWidthWanted = maxWidthWanted8;
        makeText29.onResize();
        if (!hasAchievement15) {
            flow28.alpha = 0.5;
        }
        }
        {
        var biomeReachedCemetery: EAchievement = EAchievement.BIOME_REACHED_CEMETERY;
        var hasAchievement16: Bool = Achievements.hasAchievement(biomeReachedCemetery);
        var flow29: h2d.Flow = new h2d.Flow(this.fContent);
        flow29.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow29.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile15: h2d.Tile;
        switch (biomeReachedCemetery) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile15 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement16 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile15 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement16 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile15 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement16 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile15 = Assets.achievements.getTile((hasAchievement16 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement16 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile15 = Assets.achievements.getTile(Std.string(biomeReachedCemetery) + (hasAchievement16 ? "" : "Off"));
        }
        var bitmap15: h2d.Bitmap = new h2d.Bitmap(tile15, flow29);
        var scaleX15: Float = this.get_pixelScale() * 0.5;
        bitmap15.scaleX = scaleX15;
        bitmap15.scaleY = scaleX15;
        var flow30: h2d.Flow = new h2d.Flow(flow29);
        flow30.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow30.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow30.set_isVertical(true);
        var maxWidthWanted29 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap15.tile.width * bitmap15.scaleX - flow29.horizontalSpacing);
        var str29: String = (!hasAchievement16 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedCemetery));
        var makeText30: Text = Assets.makeText(str29, null, true, flow30);
        makeText30.maxWidthWanted = maxWidthWanted29;
        makeText30.onResize();
        var str30: String = (!hasAchievement16 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedCemetery));
        var makeText31: Text = Assets.makeText(str30, Text.COLORS.get("ST"), false, flow30);
        makeText31.maxWidthWanted = maxWidthWanted29;
        makeText31.onResize();
        if (!hasAchievement16) {
            flow30.alpha = 0.5;
        }
        }
        {
        var biomeReachedAncienttemple: EAchievement = EAchievement.BIOME_REACHED_ANCIENTTEMPLE;
        var hasAchievement17: Bool = Achievements.hasAchievement(biomeReachedAncienttemple);
        var flow31: h2d.Flow = new h2d.Flow(this.fContent);
        flow31.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow31.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile16: h2d.Tile;
        switch (biomeReachedAncienttemple) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile16 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement17 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile16 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement17 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile16 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement17 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile16 = Assets.achievements.getTile((hasAchievement17 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement17 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile16 = Assets.achievements.getTile(Std.string(biomeReachedAncienttemple) + (hasAchievement17 ? "" : "Off"));
        }
        var bitmap16: h2d.Bitmap = new h2d.Bitmap(tile16, flow31);
        var scaleX16: Float = this.get_pixelScale() * 0.5;
        bitmap16.scaleX = scaleX16;
        bitmap16.scaleY = scaleX16;
        var flow32: h2d.Flow = new h2d.Flow(flow31);
        flow32.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow32.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow32.set_isVertical(true);
        var maxWidthWanted31 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap16.tile.width * bitmap16.scaleX - flow31.horizontalSpacing);
        var str31: String = (!hasAchievement17 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedAncienttemple));
        var makeText32: Text = Assets.makeText(str31, null, true, flow32);
        makeText32.maxWidthWanted = maxWidthWanted31;
        makeText32.onResize();
        var str32: String = (!hasAchievement17 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedAncienttemple));
        var makeText33: Text = Assets.makeText(str32, Text.COLORS.get("ST"), false, flow32);
        makeText33.maxWidthWanted = maxWidthWanted31;
        makeText33.onResize();
        if (!hasAchievement17) {
            flow32.alpha = 0.5;
        }
        }
        {
        var biomeReachedCrypt: EAchievement = EAchievement.BIOME_REACHED_CRYPT;
        var hasAchievement18: Bool = Achievements.hasAchievement(biomeReachedCrypt);
        var flow33: h2d.Flow = new h2d.Flow(this.fContent);
        flow33.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow33.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile17: h2d.Tile;
        switch (biomeReachedCrypt) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile17 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement18 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile17 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement18 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile17 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement18 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile17 = Assets.achievements.getTile((hasAchievement18 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement18 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile17 = Assets.achievements.getTile(Std.string(biomeReachedCrypt) + (hasAchievement18 ? "" : "Off"));
        }
        var bitmap17: h2d.Bitmap = new h2d.Bitmap(tile17, flow33);
        var scaleX17: Float = this.get_pixelScale() * 0.5;
        bitmap17.scaleX = scaleX17;
        bitmap17.scaleY = scaleX17;
        var flow34: h2d.Flow = new h2d.Flow(flow33);
        flow34.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow34.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow34.set_isVertical(true);
        var maxWidthWanted10 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap17.tile.width * bitmap17.scaleX - flow33.horizontalSpacing);
        var str33: String = (!hasAchievement18 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedCrypt));
        var makeText34: Text = Assets.makeText(str33, null, true, flow34);
        makeText34.maxWidthWanted = maxWidthWanted10;
        makeText34.onResize();
        var str34: String = (!hasAchievement18 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedCrypt));
        var makeText35: Text = Assets.makeText(str34, Text.COLORS.get("ST"), false, flow34);
        makeText35.maxWidthWanted = maxWidthWanted10;
        makeText35.onResize();
        if (!hasAchievement18) {
            flow34.alpha = 0.5;
        }
        }
        {
        var biomeReachedPrisondepth: EAchievement = EAchievement.BIOME_REACHED_PRISONDEPTH;
        var hasAchievement19: Bool = Achievements.hasAchievement(biomeReachedPrisondepth);
        var flow35: h2d.Flow = new h2d.Flow(this.fContent);
        flow35.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow35.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile18: h2d.Tile;
        switch (biomeReachedPrisondepth) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile18 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement19 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile18 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement19 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile18 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement19 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile18 = Assets.achievements.getTile((hasAchievement19 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement19 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile18 = Assets.achievements.getTile(Std.string(biomeReachedPrisondepth) + (hasAchievement19 ? "" : "Off"));
        }
        var bitmap18: h2d.Bitmap = new h2d.Bitmap(tile18, flow35);
        var scaleX18: Float = this.get_pixelScale() * 0.5;
        bitmap18.scaleX = scaleX18;
        bitmap18.scaleY = scaleX18;
        var flow36: h2d.Flow = new h2d.Flow(flow35);
        flow36.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow36.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow36.set_isVertical(true);
        var maxWidthWanted33 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap18.tile.width * bitmap18.scaleX - flow35.horizontalSpacing);
        var str35: String = (!hasAchievement19 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedPrisondepth));
        var makeText36: Text = Assets.makeText(str35, null, true, flow36);
        makeText36.maxWidthWanted = maxWidthWanted33;
        makeText36.onResize();
        var str36: String = (!hasAchievement19 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedPrisondepth));
        var makeText37: Text = Assets.makeText(str36, Text.COLORS.get("ST"), false, flow36);
        makeText37.maxWidthWanted = maxWidthWanted33;
        makeText37.onResize();
        if (!hasAchievement19) {
            flow36.alpha = 0.5;
        }
        }
        {
        var biomeReachedPrisoncorrupt: EAchievement = EAchievement.BIOME_REACHED_PRISONCORRUPT;
        var hasAchievement20: Bool = Achievements.hasAchievement(biomeReachedPrisoncorrupt);
        var flow37: h2d.Flow = new h2d.Flow(this.fContent);
        flow37.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow37.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile19: h2d.Tile;
        switch (biomeReachedPrisoncorrupt) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile19 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement20 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile19 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement20 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile19 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement20 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile19 = Assets.achievements.getTile((hasAchievement20 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement20 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile19 = Assets.achievements.getTile(Std.string(biomeReachedPrisoncorrupt) + (hasAchievement20 ? "" : "Off"));
        }
        var bitmap19: h2d.Bitmap = new h2d.Bitmap(tile19, flow37);
        var scaleX19: Float = this.get_pixelScale() * 0.5;
        bitmap19.scaleX = scaleX19;
        bitmap19.scaleY = scaleX19;
        var flow38: h2d.Flow = new h2d.Flow(flow37);
        flow38.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow38.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow38.set_isVertical(true);
        var maxWidthWanted11 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap19.tile.width * bitmap19.scaleX - flow37.horizontalSpacing);
        var str37: String = (!hasAchievement20 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedPrisoncorrupt));
        var makeText38: Text = Assets.makeText(str37, null, true, flow38);
        makeText38.maxWidthWanted = maxWidthWanted11;
        makeText38.onResize();
        var str38: String = (!hasAchievement20 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedPrisoncorrupt));
        var makeText39: Text = Assets.makeText(str38, Text.COLORS.get("ST"), false, flow38);
        makeText39.maxWidthWanted = maxWidthWanted11;
        makeText39.onResize();
        if (!hasAchievement20) {
            flow38.alpha = 0.5;
        }
        }
        {
        var biomeReachedClocktower: EAchievement = EAchievement.BIOME_REACHED_CLOCKTOWER;
        var hasAchievement21: Bool = Achievements.hasAchievement(biomeReachedClocktower);
        var flow39: h2d.Flow = new h2d.Flow(this.fContent);
        flow39.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow39.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile20: h2d.Tile;
        switch (biomeReachedClocktower) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile20 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement21 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile20 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement21 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile20 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement21 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile20 = Assets.achievements.getTile((hasAchievement21 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement21 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile20 = Assets.achievements.getTile(Std.string(biomeReachedClocktower) + (hasAchievement21 ? "" : "Off"));
        }
        var bitmap20: h2d.Bitmap = new h2d.Bitmap(tile20, flow39);
        var scaleX20: Float = this.get_pixelScale() * 0.5;
        bitmap20.scaleX = scaleX20;
        bitmap20.scaleY = scaleX20;
        var flow40: h2d.Flow = new h2d.Flow(flow39);
        flow40.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow40.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow40.set_isVertical(true);
        var maxWidthWanted12 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap20.tile.width * bitmap20.scaleX - flow39.horizontalSpacing);
        var str39: String = (!hasAchievement21 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedClocktower));
        var makeText40: Text = Assets.makeText(str39, null, true, flow40);
        makeText40.maxWidthWanted = maxWidthWanted12;
        makeText40.onResize();
        var str40: String = (!hasAchievement21 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedClocktower));
        var makeText41: Text = Assets.makeText(str40, Text.COLORS.get("ST"), false, flow40);
        makeText41.maxWidthWanted = maxWidthWanted12;
        makeText41.onResize();
        if (!hasAchievement21) {
            flow40.alpha = 0.5;
        }
        }
        {
        var biomeReachedTopclocktower: EAchievement = EAchievement.BIOME_REACHED_TOPCLOCKTOWER;
        var hasAchievement22: Bool = Achievements.hasAchievement(biomeReachedTopclocktower);
        var flow41: h2d.Flow = new h2d.Flow(this.fContent);
        flow41.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow41.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile21: h2d.Tile;
        switch (biomeReachedTopclocktower) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile21 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement22 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile21 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement22 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile21 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement22 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile21 = Assets.achievements.getTile((hasAchievement22 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement22 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile21 = Assets.achievements.getTile(Std.string(biomeReachedTopclocktower) + (hasAchievement22 ? "" : "Off"));
        }
        var bitmap21: h2d.Bitmap = new h2d.Bitmap(tile21, flow41);
        var scaleX21: Float = this.get_pixelScale() * 0.5;
        bitmap21.scaleX = scaleX21;
        bitmap21.scaleY = scaleX21;
        var flow42: h2d.Flow = new h2d.Flow(flow41);
        flow42.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow42.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow42.set_isVertical(true);
        var maxWidthWanted13 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap21.tile.width * bitmap21.scaleX - flow41.horizontalSpacing);
        var str41: String = (!hasAchievement22 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedTopclocktower));
        var makeText42: Text = Assets.makeText(str41, null, true, flow42);
        makeText42.maxWidthWanted = maxWidthWanted13;
        makeText42.onResize();
        var str42: String = (!hasAchievement22 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedTopclocktower));
        var makeText43: Text = Assets.makeText(str42, Text.COLORS.get("ST"), false, flow42);
        makeText43.maxWidthWanted = maxWidthWanted13;
        makeText43.onResize();
        if (!hasAchievement22) {
            flow42.alpha = 0.5;
        }
        }
        {
        var biomeReachedCavern: EAchievement = EAchievement.BIOME_REACHED_CAVERN;
        var hasAchievement23: Bool = Achievements.hasAchievement(biomeReachedCavern);
        var flow43: h2d.Flow = new h2d.Flow(this.fContent);
        flow43.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow43.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile22: h2d.Tile;
        switch (biomeReachedCavern) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile22 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement23 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile22 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement23 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile22 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement23 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile22 = Assets.achievements.getTile((hasAchievement23 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement23 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile22 = Assets.achievements.getTile(Std.string(biomeReachedCavern) + (hasAchievement23 ? "" : "Off"));
        }
        var bitmap22: h2d.Bitmap = new h2d.Bitmap(tile22, flow43);
        var scaleX22: Float = this.get_pixelScale() * 0.5;
        bitmap22.scaleX = scaleX22;
        bitmap22.scaleY = scaleX22;
        var flow44: h2d.Flow = new h2d.Flow(flow43);
        flow44.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow44.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow44.set_isVertical(true);
        var maxWidthWanted14 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap22.tile.width * bitmap22.scaleX - flow43.horizontalSpacing);
        var str43: String = (!hasAchievement23 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedCavern));
        var makeText44: Text = Assets.makeText(str43, null, true, flow44);
        makeText44.maxWidthWanted = maxWidthWanted14;
        makeText44.onResize();
        var str44: String = (!hasAchievement23 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedCavern));
        var makeText45: Text = Assets.makeText(str44, Text.COLORS.get("ST"), false, flow44);
        makeText45.maxWidthWanted = maxWidthWanted14;
        makeText45.onResize();
        if (!hasAchievement23) {
            flow44.alpha = 0.5;
        }
        }
        {
        var biomeReachedGiant: EAchievement = EAchievement.BIOME_REACHED_GIANT;
        var hasAchievement24: Bool = Achievements.hasAchievement(biomeReachedGiant);
        var flow45: h2d.Flow = new h2d.Flow(this.fContent);
        flow45.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow45.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile23: h2d.Tile;
        switch (biomeReachedGiant) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile23 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement24 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile23 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement24 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile23 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement24 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile23 = Assets.achievements.getTile((hasAchievement24 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement24 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile23 = Assets.achievements.getTile(Std.string(biomeReachedGiant) + (hasAchievement24 ? "" : "Off"));
        }
        var bitmap23: h2d.Bitmap = new h2d.Bitmap(tile23, flow45);
        var scaleX23: Float = this.get_pixelScale() * 0.5;
        bitmap23.scaleX = scaleX23;
        bitmap23.scaleY = scaleX23;
        var flow46: h2d.Flow = new h2d.Flow(flow45);
        flow46.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow46.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow46.set_isVertical(true);
        var maxWidthWanted36 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap23.tile.width * bitmap23.scaleX - flow45.horizontalSpacing);
        var str45: String = (!hasAchievement24 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedGiant));
        var makeText46: Text = Assets.makeText(str45, null, true, flow46);
        makeText46.maxWidthWanted = maxWidthWanted36;
        makeText46.onResize();
        var str46: String = (!hasAchievement24 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedGiant));
        var makeText47: Text = Assets.makeText(str46, Text.COLORS.get("ST"), false, flow46);
        makeText47.maxWidthWanted = maxWidthWanted36;
        makeText47.onResize();
        if (!hasAchievement24) {
            flow46.alpha = 0.5;
        }
        }
        {
        var biomeReachedDistillery: EAchievement = EAchievement.BIOME_REACHED_DISTILLERY;
        var hasAchievement25: Bool = Achievements.hasAchievement(biomeReachedDistillery);
        var flow47: h2d.Flow = new h2d.Flow(this.fContent);
        flow47.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow47.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile24: h2d.Tile;
        switch (biomeReachedDistillery) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile24 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement25 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile24 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement25 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile24 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement25 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile24 = Assets.achievements.getTile((hasAchievement25 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement25 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile24 = Assets.achievements.getTile(Std.string(biomeReachedDistillery) + (hasAchievement25 ? "" : "Off"));
        }
        var bitmap24: h2d.Bitmap = new h2d.Bitmap(tile24, flow47);
        var scaleX24: Float = this.get_pixelScale() * 0.5;
        bitmap24.scaleX = scaleX24;
        bitmap24.scaleY = scaleX24;
        var flow48: h2d.Flow = new h2d.Flow(flow47);
        flow48.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow48.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow48.set_isVertical(true);
        var maxWidthWanted38 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap24.tile.width * bitmap24.scaleX - flow47.horizontalSpacing);
        var str47: String = (!hasAchievement25 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedDistillery));
        var makeText48: Text = Assets.makeText(str47, null, true, flow48);
        makeText48.maxWidthWanted = maxWidthWanted38;
        makeText48.onResize();
        var str48: String = (!hasAchievement25 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedDistillery));
        var makeText49: Text = Assets.makeText(str48, Text.COLORS.get("ST"), false, flow48);
        makeText49.maxWidthWanted = maxWidthWanted38;
        makeText49.onResize();
        if (!hasAchievement25) {
            flow48.alpha = 0.5;
        }
        }
        {
        var biomeReachedCastle: EAchievement = EAchievement.BIOME_REACHED_CASTLE;
        var hasAchievement26: Bool = Achievements.hasAchievement(biomeReachedCastle);
        var flow49: h2d.Flow = new h2d.Flow(this.fContent);
        flow49.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow49.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile25: h2d.Tile;
        switch (biomeReachedCastle) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile25 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement26 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile25 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement26 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile25 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement26 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile25 = Assets.achievements.getTile((hasAchievement26 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement26 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile25 = Assets.achievements.getTile(Std.string(biomeReachedCastle) + (hasAchievement26 ? "" : "Off"));
        }
        var bitmap25: h2d.Bitmap = new h2d.Bitmap(tile25, flow49);
        var scaleX25: Float = this.get_pixelScale() * 0.5;
        bitmap25.scaleX = scaleX25;
        bitmap25.scaleY = scaleX25;
        var flow50: h2d.Flow = new h2d.Flow(flow49);
        flow50.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow50.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow50.set_isVertical(true);
        var maxWidthWanted16 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap25.tile.width * bitmap25.scaleX - flow49.horizontalSpacing);
        var str49: String = (!hasAchievement26 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedCastle));
        var makeText50: Text = Assets.makeText(str49, null, true, flow50);
        makeText50.maxWidthWanted = maxWidthWanted16;
        makeText50.onResize();
        var str50: String = (!hasAchievement26 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedCastle));
        var makeText51: Text = Assets.makeText(str50, Text.COLORS.get("ST"), false, flow50);
        makeText51.maxWidthWanted = maxWidthWanted16;
        makeText51.onResize();
        if (!hasAchievement26) {
            flow50.alpha = 0.5;
        }
        }
        {
        var biomeReachedThrone: EAchievement = EAchievement.BIOME_REACHED_THRONE;
        var hasAchievement27: Bool = Achievements.hasAchievement(biomeReachedThrone);
        var flow51: h2d.Flow = new h2d.Flow(this.fContent);
        flow51.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow51.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile26: h2d.Tile;
        switch (biomeReachedThrone) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile26 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement27 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile26 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement27 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile26 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement27 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile26 = Assets.achievements.getTile((hasAchievement27 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement27 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile26 = Assets.achievements.getTile(Std.string(biomeReachedThrone) + (hasAchievement27 ? "" : "Off"));
        }
        var bitmap26: h2d.Bitmap = new h2d.Bitmap(tile26, flow51);
        var scaleX26: Float = this.get_pixelScale() * 0.5;
        bitmap26.scaleX = scaleX26;
        bitmap26.scaleY = scaleX26;
        var flow52: h2d.Flow = new h2d.Flow(flow51);
        flow52.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow52.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow52.set_isVertical(true);
        var maxWidthWanted43 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap26.tile.width * bitmap26.scaleX - flow51.horizontalSpacing);
        var str51: String = (!hasAchievement27 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedThrone));
        var makeText52: Text = Assets.makeText(str51, null, true, flow52);
        makeText52.maxWidthWanted = maxWidthWanted43;
        makeText52.onResize();
        var str52: String = (!hasAchievement27 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedThrone));
        var makeText53: Text = Assets.makeText(str52, Text.COLORS.get("ST"), false, flow52);
        makeText53.maxWidthWanted = maxWidthWanted43;
        makeText53.onResize();
        if (!hasAchievement27) {
            flow52.alpha = 0.5;
        }
        }
        {
        var biomeReachedAstrolab: EAchievement = EAchievement.BIOME_REACHED_ASTROLAB;
        var hasAchievement28: Bool = Achievements.hasAchievement(biomeReachedAstrolab);
        var flow53: h2d.Flow = new h2d.Flow(this.fContent);
        flow53.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow53.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile27: h2d.Tile;
        switch (biomeReachedAstrolab) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile27 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement28 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile27 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement28 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile27 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement28 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile27 = Assets.achievements.getTile((hasAchievement28 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement28 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile27 = Assets.achievements.getTile(Std.string(biomeReachedAstrolab) + (hasAchievement28 ? "" : "Off"));
        }
        var bitmap27: h2d.Bitmap = new h2d.Bitmap(tile27, flow53);
        var scaleX27: Float = this.get_pixelScale() * 0.5;
        bitmap27.scaleX = scaleX27;
        bitmap27.scaleY = scaleX27;
        var flow54: h2d.Flow = new h2d.Flow(flow53);
        flow54.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow54.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow54.set_isVertical(true);
        var maxWidthWanted18 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap27.tile.width * bitmap27.scaleX - flow53.horizontalSpacing);
        var str53: String = (!hasAchievement28 ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedAstrolab));
        var makeText54: Text = Assets.makeText(str53, null, true, flow54);
        makeText54.maxWidthWanted = maxWidthWanted18;
        makeText54.onResize();
        var str54: String = (!hasAchievement28 ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedAstrolab));
        var makeText55: Text = Assets.makeText(str54, Text.COLORS.get("ST"), false, flow54);
        makeText55.maxWidthWanted = maxWidthWanted18;
        makeText55.onResize();
        if (!hasAchievement28) {
            flow54.alpha = 0.5;
        }
        }
        {
        var biomeReachedObservatory: EAchievement = EAchievement.BIOME_REACHED_OBSERVATORY;
        var hasAchievement29: Bool = Achievements.hasAchievement(biomeReachedObservatory);
        var flow55: h2d.Flow = new h2d.Flow(this.fContent);
        flow55.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow55.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile28: h2d.Tile;
        switch (biomeReachedObservatory) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile28 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement29 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile28 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement29 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile28 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement29 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile28 = Assets.achievements.getTile((hasAchievement29 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement29 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile28 = Assets.achievements.getTile(Std.string(biomeReachedObservatory) + (hasAchievement29 ? "" : "Off"));
        }
        var bitmap28: h2d.Bitmap = new h2d.Bitmap(tile28, flow55);
        var scaleX28: Float = this.get_pixelScale() * 0.5;
        bitmap28.scaleX = scaleX28;
        bitmap28.scaleY = scaleX28;
        var flow56: h2d.Flow = new h2d.Flow(flow55);
        flow56.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow56.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow56.set_isVertical(true);
        var maxWidthWanted19 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap28.tile.width * bitmap28.scaleX - flow55.horizontalSpacing);
        var str55: String = (!hasAchievement29 ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedObservatory));
        var makeText56: Text = Assets.makeText(str55, null, true, flow56);
        makeText56.maxWidthWanted = maxWidthWanted19;
        makeText56.onResize();
        var str56: String = (!hasAchievement29 ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedObservatory));
        var makeText57: Text = Assets.makeText(str56, Text.COLORS.get("ST"), false, flow56);
        makeText57.maxWidthWanted = maxWidthWanted19;
        makeText57.onResize();
        if (!hasAchievement29) {
            flow56.alpha = 0.5;
        }
        }
        {
        var biomeReachedShipwreck: EAchievement = EAchievement.BIOME_REACHED_SHIPWRECK;
        var hasAchievement30: Bool = Achievements.hasAchievement(biomeReachedShipwreck);
        var flow57: h2d.Flow = new h2d.Flow(this.fContent);
        flow57.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow57.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile29: h2d.Tile;
        switch (biomeReachedShipwreck) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile29 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement30 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile29 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement30 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile29 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement30 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile29 = Assets.achievements.getTile((hasAchievement30 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement30 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile29 = Assets.achievements.getTile(Std.string(biomeReachedShipwreck) + (hasAchievement30 ? "" : "Off"));
        }
        var bitmap29: h2d.Bitmap = new h2d.Bitmap(tile29, flow57);
        var scaleX29: Float = this.get_pixelScale() * 0.5;
        bitmap29.scaleX = scaleX29;
        bitmap29.scaleY = scaleX29;
        var flow58: h2d.Flow = new h2d.Flow(flow57);
        flow58.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow58.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow58.set_isVertical(true);
        var maxWidthWanted48 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap29.tile.width * bitmap29.scaleX - flow57.horizontalSpacing);
        var str57: String = (!hasAchievement30 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedShipwreck));
        var makeText58: Text = Assets.makeText(str57, null, true, flow58);
        makeText58.maxWidthWanted = maxWidthWanted48;
        makeText58.onResize();
        var str58: String = (!hasAchievement30 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedShipwreck));
        var makeText59: Text = Assets.makeText(str58, Text.COLORS.get("ST"), false, flow58);
        makeText59.maxWidthWanted = maxWidthWanted48;
        makeText59.onResize();
        if (!hasAchievement30) {
            flow58.alpha = 0.5;
        }
        }
        {
        var biomeReachedLighthouse: EAchievement = EAchievement.BIOME_REACHED_LIGHTHOUSE;
        var hasAchievement31: Bool = Achievements.hasAchievement(biomeReachedLighthouse);
        var flow59: h2d.Flow = new h2d.Flow(this.fContent);
        flow59.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow59.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile30: h2d.Tile;
        switch (biomeReachedLighthouse) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile30 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement31 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile30 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement31 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile30 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement31 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile30 = Assets.achievements.getTile((hasAchievement31 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement31 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile30 = Assets.achievements.getTile(Std.string(biomeReachedLighthouse) + (hasAchievement31 ? "" : "Off"));
        }
        var bitmap30: h2d.Bitmap = new h2d.Bitmap(tile30, flow59);
        var scaleX30: Float = this.get_pixelScale() * 0.5;
        bitmap30.scaleX = scaleX30;
        bitmap30.scaleY = scaleX30;
        var flow60: h2d.Flow = new h2d.Flow(flow59);
        flow60.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow60.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow60.set_isVertical(true);
        var maxWidthWanted51 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap30.tile.width * bitmap30.scaleX - flow59.horizontalSpacing);
        var str59: String = (!hasAchievement31 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedLighthouse));
        var makeText60: Text = Assets.makeText(str59, null, true, flow60);
        makeText60.maxWidthWanted = maxWidthWanted51;
        makeText60.onResize();
        var str60: String = (!hasAchievement31 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedLighthouse));
        var makeText61: Text = Assets.makeText(str60, Text.COLORS.get("ST"), false, flow60);
        makeText61.maxWidthWanted = maxWidthWanted51;
        makeText61.onResize();
        if (!hasAchievement31) {
            flow60.alpha = 0.5;
        }
        }
        {
        var biomeReachedQueenarena: EAchievement = EAchievement.BIOME_REACHED_QUEENARENA;
        var hasAchievement32: Bool = Achievements.hasAchievement(biomeReachedQueenarena);
        var flow61: h2d.Flow = new h2d.Flow(this.fContent);
        flow61.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow61.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile31: h2d.Tile;
        switch (biomeReachedQueenarena) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile31 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement32 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile31 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement32 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile31 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement32 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile31 = Assets.achievements.getTile((hasAchievement32 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement32 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile31 = Assets.achievements.getTile(Std.string(biomeReachedQueenarena) + (hasAchievement32 ? "" : "Off"));
        }
        var bitmap31: h2d.Bitmap = new h2d.Bitmap(tile31, flow61);
        var scaleX31: Float = this.get_pixelScale() * 0.5;
        bitmap31.scaleX = scaleX31;
        bitmap31.scaleY = scaleX31;
        var flow62: h2d.Flow = new h2d.Flow(flow61);
        flow62.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow62.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow62.set_isVertical(true);
        var maxWidthWanted53 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap31.tile.width * bitmap31.scaleX - flow61.horizontalSpacing);
        var str61: String = (!hasAchievement32 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedQueenarena));
        var makeText62: Text = Assets.makeText(str61, null, true, flow62);
        makeText62.maxWidthWanted = maxWidthWanted53;
        makeText62.onResize();
        var str62: String = (!hasAchievement32 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedQueenarena));
        var makeText63: Text = Assets.makeText(str62, Text.COLORS.get("ST"), false, flow62);
        makeText63.maxWidthWanted = maxWidthWanted53;
        makeText63.onResize();
        if (!hasAchievement32) {
            flow62.alpha = 0.5;
        }
        }
        {
        var biomeReachedBank: EAchievement = EAchievement.BIOME_REACHED_BANK;
        var hasAchievement33: Bool = Achievements.hasAchievement(biomeReachedBank);
        var flow63: h2d.Flow = new h2d.Flow(this.fContent);
        flow63.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow63.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile32: h2d.Tile;
        switch (biomeReachedBank) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile32 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement33 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile32 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement33 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile32 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement33 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile32 = Assets.achievements.getTile((hasAchievement33 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement33 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile32 = Assets.achievements.getTile(Std.string(biomeReachedBank) + (hasAchievement33 ? "" : "Off"));
        }
        var bitmap32: h2d.Bitmap = new h2d.Bitmap(tile32, flow63);
        var scaleX32: Float = this.get_pixelScale() * 0.5;
        bitmap32.scaleX = scaleX32;
        bitmap32.scaleY = scaleX32;
        var flow64: h2d.Flow = new h2d.Flow(flow63);
        flow64.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow64.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow64.set_isVertical(true);
        var maxWidthWanted56 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap32.tile.width * bitmap32.scaleX - flow63.horizontalSpacing);
        var str63: String = (!hasAchievement33 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedBank));
        var makeText64: Text = Assets.makeText(str63, null, true, flow64);
        makeText64.maxWidthWanted = maxWidthWanted56;
        makeText64.onResize();
        var str64: String = (!hasAchievement33 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedBank));
        var makeText65: Text = Assets.makeText(str64, Text.COLORS.get("ST"), false, flow64);
        makeText65.maxWidthWanted = maxWidthWanted56;
        makeText65.onResize();
        if (!hasAchievement33) {
            flow64.alpha = 0.5;
        }
        }
        {
        var featDebt: EAchievement = EAchievement.FEAT_DEBT;
        var hasAchievement34: Bool = Achievements.hasAchievement(featDebt);
        var flow65: h2d.Flow = new h2d.Flow(this.fContent);
        flow65.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow65.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile33: h2d.Tile;
        switch (featDebt) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile33 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement34 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile33 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement34 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile33 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement34 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile33 = Assets.achievements.getTile((hasAchievement34 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement34 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile33 = Assets.achievements.getTile(Std.string(featDebt) + (hasAchievement34 ? "" : "Off"));
        }
        var bitmap33: h2d.Bitmap = new h2d.Bitmap(tile33, flow65);
        var scaleX33: Float = this.get_pixelScale() * 0.5;
        bitmap33.scaleX = scaleX33;
        bitmap33.scaleY = scaleX33;
        var flow66: h2d.Flow = new h2d.Flow(flow65);
        flow66.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow66.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow66.set_isVertical(true);
        var maxWidthWanted58 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap33.tile.width * bitmap33.scaleX - flow65.horizontalSpacing);
        var str65: String = (!hasAchievement34 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featDebt));
        var makeText66: Text = Assets.makeText(str65, null, true, flow66);
        makeText66.maxWidthWanted = maxWidthWanted58;
        makeText66.onResize();
        var str66: String = (!hasAchievement34 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featDebt));
        var makeText67: Text = Assets.makeText(str66, Text.COLORS.get("ST"), false, flow66);
        makeText67.maxWidthWanted = maxWidthWanted58;
        makeText67.onResize();
        if (!hasAchievement34) {
            flow66.alpha = 0.5;
        }
        }
        {
        var fightBeatMimic: EAchievement = EAchievement.FIGHT_BEAT_MIMIC;
        var hasAchievement35: Bool = Achievements.hasAchievement(fightBeatMimic);
        var flow67: h2d.Flow = new h2d.Flow(this.fContent);
        flow67.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow67.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile34: h2d.Tile;
        switch (fightBeatMimic) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile34 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement35 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile34 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement35 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile34 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement35 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile34 = Assets.achievements.getTile((hasAchievement35 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement35 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile34 = Assets.achievements.getTile(Std.string(fightBeatMimic) + (hasAchievement35 ? "" : "Off"));
        }
        var bitmap34: h2d.Bitmap = new h2d.Bitmap(tile34, flow67);
        var scaleX34: Float = this.get_pixelScale() * 0.5;
        bitmap34.scaleX = scaleX34;
        bitmap34.scaleY = scaleX34;
        var flow68: h2d.Flow = new h2d.Flow(flow67);
        flow68.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow68.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow68.set_isVertical(true);
        var maxWidthWanted22 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap34.tile.width * bitmap34.scaleX - flow67.horizontalSpacing);
        var str67: String = (!hasAchievement35 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatMimic));
        var makeText68: Text = Assets.makeText(str67, null, true, flow68);
        makeText68.maxWidthWanted = maxWidthWanted22;
        makeText68.onResize();
        var str68: String = (!hasAchievement35 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatMimic));
        var makeText69: Text = Assets.makeText(str68, Text.COLORS.get("ST"), false, flow68);
        makeText69.maxWidthWanted = maxWidthWanted22;
        makeText69.onResize();
        if (!hasAchievement35) {
            flow68.alpha = 0.5;
        }
        }
        {
        var biomeReachedPgarden: EAchievement = EAchievement.BIOME_REACHED_PGARDEN;
        var hasAchievement36: Bool = Achievements.hasAchievement(biomeReachedPgarden);
        var flow69: h2d.Flow = new h2d.Flow(this.fContent);
        flow69.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow69.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile35: h2d.Tile;
        switch (biomeReachedPgarden) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile35 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement36 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile35 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement36 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile35 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement36 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile35 = Assets.achievements.getTile((hasAchievement36 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement36 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile35 = Assets.achievements.getTile(Std.string(biomeReachedPgarden) + (hasAchievement36 ? "" : "Off"));
        }
        var bitmap35: h2d.Bitmap = new h2d.Bitmap(tile35, flow69);
        var scaleX35: Float = this.get_pixelScale() * 0.5;
        bitmap35.scaleX = scaleX35;
        bitmap35.scaleY = scaleX35;
        var flow70: h2d.Flow = new h2d.Flow(flow69);
        flow70.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow70.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow70.set_isVertical(true);
        var maxWidthWanted24 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap35.tile.width * bitmap35.scaleX - flow69.horizontalSpacing);
        var str69: String = (!hasAchievement36 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedPgarden));
        var makeText70: Text = Assets.makeText(str69, null, true, flow70);
        makeText70.maxWidthWanted = maxWidthWanted24;
        makeText70.onResize();
        var str70: String = (!hasAchievement36 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedPgarden));
        var makeText71: Text = Assets.makeText(str70, Text.COLORS.get("ST"), false, flow70);
        makeText71.maxWidthWanted = maxWidthWanted24;
        makeText71.onResize();
        if (!hasAchievement36) {
            flow70.alpha = 0.5;
        }
        }
        {
        var biomeReachedPcastle: EAchievement = EAchievement.BIOME_REACHED_PCASTLE;
        var hasAchievement37: Bool = Achievements.hasAchievement(biomeReachedPcastle);
        var flow71: h2d.Flow = new h2d.Flow(this.fContent);
        flow71.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow71.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile36: h2d.Tile;
        switch (biomeReachedPcastle) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile36 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement37 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile36 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement37 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile36 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement37 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile36 = Assets.achievements.getTile((hasAchievement37 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement37 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile36 = Assets.achievements.getTile(Std.string(biomeReachedPcastle) + (hasAchievement37 ? "" : "Off"));
        }
        var bitmap36: h2d.Bitmap = new h2d.Bitmap(tile36, flow71);
        var scaleX36: Float = this.get_pixelScale() * 0.5;
        bitmap36.scaleX = scaleX36;
        bitmap36.scaleY = scaleX36;
        var flow72: h2d.Flow = new h2d.Flow(flow71);
        flow72.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow72.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow72.set_isVertical(true);
        var maxWidthWanted62 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap36.tile.width * bitmap36.scaleX - flow71.horizontalSpacing);
        var str71: String = (!hasAchievement37 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedPcastle));
        var makeText72: Text = Assets.makeText(str71, null, true, flow72);
        makeText72.maxWidthWanted = maxWidthWanted62;
        makeText72.onResize();
        var str72: String = (!hasAchievement37 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedPcastle));
        var makeText73: Text = Assets.makeText(str72, Text.COLORS.get("ST"), false, flow72);
        makeText73.maxWidthWanted = maxWidthWanted62;
        makeText73.onResize();
        if (!hasAchievement37) {
            flow72.alpha = 0.5;
        }
        }
        {
        var biomeReachedDeath: EAchievement = EAchievement.BIOME_REACHED_DEATH;
        var hasAchievement38: Bool = Achievements.hasAchievement(biomeReachedDeath);
        var flow73: h2d.Flow = new h2d.Flow(this.fContent);
        flow73.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow73.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile37: h2d.Tile;
        switch (biomeReachedDeath) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile37 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement38 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile37 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement38 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile37 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement38 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile37 = Assets.achievements.getTile((hasAchievement38 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement38 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile37 = Assets.achievements.getTile(Std.string(biomeReachedDeath) + (hasAchievement38 ? "" : "Off"));
        }
        var bitmap37: h2d.Bitmap = new h2d.Bitmap(tile37, flow73);
        var scaleX37: Float = this.get_pixelScale() * 0.5;
        bitmap37.scaleX = scaleX37;
        bitmap37.scaleY = scaleX37;
        var flow74: h2d.Flow = new h2d.Flow(flow73);
        flow74.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow74.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow74.set_isVertical(true);
        var maxWidthWanted64 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap37.tile.width * bitmap37.scaleX - flow73.horizontalSpacing);
        var str73: String = (!hasAchievement38 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedDeath));
        var makeText74: Text = Assets.makeText(str73, null, true, flow74);
        makeText74.maxWidthWanted = maxWidthWanted64;
        makeText74.onResize();
        var str74: String = (!hasAchievement38 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedDeath));
        var makeText75: Text = Assets.makeText(str74, Text.COLORS.get("ST"), false, flow74);
        makeText75.maxWidthWanted = maxWidthWanted64;
        makeText75.onResize();
        if (!hasAchievement38) {
            flow74.alpha = 0.5;
        }
        }
        {
        var biomeReachedDooku: EAchievement = EAchievement.BIOME_REACHED_DOOKU;
        var hasAchievement39: Bool = Achievements.hasAchievement(biomeReachedDooku);
        var flow75: h2d.Flow = new h2d.Flow(this.fContent);
        flow75.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow75.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile38: h2d.Tile;
        switch (biomeReachedDooku) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile38 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement39 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile38 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement39 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile38 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement39 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile38 = Assets.achievements.getTile((hasAchievement39 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement39 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile38 = Assets.achievements.getTile(Std.string(biomeReachedDooku) + (hasAchievement39 ? "" : "Off"));
        }
        var bitmap38: h2d.Bitmap = new h2d.Bitmap(tile38, flow75);
        var scaleX38: Float = this.get_pixelScale() * 0.5;
        bitmap38.scaleX = scaleX38;
        bitmap38.scaleY = scaleX38;
        var flow76: h2d.Flow = new h2d.Flow(flow75);
        flow76.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow76.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow76.set_isVertical(true);
        var maxWidthWanted25 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap38.tile.width * bitmap38.scaleX - flow75.horizontalSpacing);
        var str75: String = (!hasAchievement39 && false ? Lang.t.get("???", null) : Lang.getAchievementName(biomeReachedDooku));
        var makeText76: Text = Assets.makeText(str75, null, true, flow76);
        makeText76.maxWidthWanted = maxWidthWanted25;
        makeText76.onResize();
        var str76: String = (!hasAchievement39 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(biomeReachedDooku));
        var makeText77: Text = Assets.makeText(str76, Text.COLORS.get("ST"), false, flow76);
        makeText77.maxWidthWanted = maxWidthWanted25;
        makeText77.onResize();
        if (!hasAchievement39) {
            flow76.alpha = 0.5;
        }
        }
        {
        var fightBeatDeath: EAchievement = EAchievement.FIGHT_BEAT_DEATH;
        var hasAchievement40: Bool = Achievements.hasAchievement(fightBeatDeath);
        var flow77: h2d.Flow = new h2d.Flow(this.fContent);
        flow77.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow77.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile39: h2d.Tile;
        switch (fightBeatDeath) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile39 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement40 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile39 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement40 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile39 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement40 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile39 = Assets.achievements.getTile((hasAchievement40 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement40 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile39 = Assets.achievements.getTile(Std.string(fightBeatDeath) + (hasAchievement40 ? "" : "Off"));
        }
        var bitmap39: h2d.Bitmap = new h2d.Bitmap(tile39, flow77);
        var scaleX39: Float = this.get_pixelScale() * 0.5;
        bitmap39.scaleX = scaleX39;
        bitmap39.scaleY = scaleX39;
        var flow78: h2d.Flow = new h2d.Flow(flow77);
        flow78.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow78.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow78.set_isVertical(true);
        var maxWidthWanted67 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap39.tile.width * bitmap39.scaleX - flow77.horizontalSpacing);
        var str77: String = (!hasAchievement40 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatDeath));
        var makeText78: Text = Assets.makeText(str77, null, true, flow78);
        makeText78.maxWidthWanted = maxWidthWanted67;
        makeText78.onResize();
        var str78: String = (!hasAchievement40 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatDeath));
        var makeText79: Text = Assets.makeText(str78, Text.COLORS.get("ST"), false, flow78);
        makeText79.maxWidthWanted = maxWidthWanted67;
        makeText79.onResize();
        if (!hasAchievement40) {
            flow78.alpha = 0.5;
        }
        }
        {
        var fightBeatDeathNodamage: EAchievement = EAchievement.FIGHT_BEAT_DEATH_NODAMAGE;
        var hasAchievement41: Bool = Achievements.hasAchievement(fightBeatDeathNodamage);
        var flow79: h2d.Flow = new h2d.Flow(this.fContent);
        flow79.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow79.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile40: h2d.Tile;
        switch (fightBeatDeathNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile40 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement41 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile40 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement41 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile40 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement41 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile40 = Assets.achievements.getTile((hasAchievement41 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement41 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile40 = Assets.achievements.getTile(Std.string(fightBeatDeathNodamage) + (hasAchievement41 ? "" : "Off"));
        }
        var bitmap40: h2d.Bitmap = new h2d.Bitmap(tile40, flow79);
        var scaleX40: Float = this.get_pixelScale() * 0.5;
        bitmap40.scaleX = scaleX40;
        bitmap40.scaleY = scaleX40;
        var flow80: h2d.Flow = new h2d.Flow(flow79);
        flow80.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow80.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow80.set_isVertical(true);
        var maxWidthWanted26 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap40.tile.width * bitmap40.scaleX - flow79.horizontalSpacing);
        var str79: String = (!hasAchievement41 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatDeathNodamage));
        var makeText80: Text = Assets.makeText(str79, null, true, flow80);
        makeText80.maxWidthWanted = maxWidthWanted26;
        makeText80.onResize();
        var str80: String = (!hasAchievement41 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatDeathNodamage));
        var makeText81: Text = Assets.makeText(str80, Text.COLORS.get("ST"), false, flow80);
        makeText81.maxWidthWanted = maxWidthWanted26;
        makeText81.onResize();
        if (!hasAchievement41) {
            flow80.alpha = 0.5;
        }
        }
        {
        var fightBeatDooku: EAchievement = EAchievement.FIGHT_BEAT_DOOKU;
        var hasAchievement42: Bool = Achievements.hasAchievement(fightBeatDooku);
        var flow81: h2d.Flow = new h2d.Flow(this.fContent);
        flow81.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow81.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile41: h2d.Tile;
        switch (fightBeatDooku) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile41 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement42 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile41 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement42 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile41 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement42 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile41 = Assets.achievements.getTile((hasAchievement42 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement42 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile41 = Assets.achievements.getTile(Std.string(fightBeatDooku) + (hasAchievement42 ? "" : "Off"));
        }
        var bitmap41: h2d.Bitmap = new h2d.Bitmap(tile41, flow81);
        var scaleX41: Float = this.get_pixelScale() * 0.5;
        bitmap41.scaleX = scaleX41;
        bitmap41.scaleY = scaleX41;
        var flow82: h2d.Flow = new h2d.Flow(flow81);
        flow82.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow82.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow82.set_isVertical(true);
        var maxWidthWanted27 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap41.tile.width * bitmap41.scaleX - flow81.horizontalSpacing);
        var str81: String = (!hasAchievement42 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatDooku));
        var makeText82: Text = Assets.makeText(str81, null, true, flow82);
        makeText82.maxWidthWanted = maxWidthWanted27;
        makeText82.onResize();
        var str82: String = (!hasAchievement42 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatDooku));
        var makeText83: Text = Assets.makeText(str82, Text.COLORS.get("ST"), false, flow82);
        makeText83.maxWidthWanted = maxWidthWanted27;
        makeText83.onResize();
        if (!hasAchievement42) {
            flow82.alpha = 0.5;
        }
        }
        {
        var fightBeatDookuBeast: EAchievement = EAchievement.FIGHT_BEAT_DOOKU_BEAST;
        var hasAchievement43: Bool = Achievements.hasAchievement(fightBeatDookuBeast);
        var flow83: h2d.Flow = new h2d.Flow(this.fContent);
        flow83.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow83.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile42: h2d.Tile;
        switch (fightBeatDookuBeast) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile42 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement43 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile42 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement43 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile42 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement43 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile42 = Assets.achievements.getTile((hasAchievement43 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement43 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile42 = Assets.achievements.getTile(Std.string(fightBeatDookuBeast) + (hasAchievement43 ? "" : "Off"));
        }
        var bitmap42: h2d.Bitmap = new h2d.Bitmap(tile42, flow83);
        var scaleX42: Float = this.get_pixelScale() * 0.5;
        bitmap42.scaleX = scaleX42;
        bitmap42.scaleY = scaleX42;
        var flow84: h2d.Flow = new h2d.Flow(flow83);
        flow84.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow84.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow84.set_isVertical(true);
        var maxWidthWanted28 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap42.tile.width * bitmap42.scaleX - flow83.horizontalSpacing);
        var str83: String = (!hasAchievement43 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatDookuBeast));
        var makeText84: Text = Assets.makeText(str83, null, true, flow84);
        makeText84.maxWidthWanted = maxWidthWanted28;
        makeText84.onResize();
        var str84: String = (!hasAchievement43 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatDookuBeast));
        var makeText85: Text = Assets.makeText(str84, Text.COLORS.get("ST"), false, flow84);
        makeText85.maxWidthWanted = maxWidthWanted28;
        makeText85.onResize();
        if (!hasAchievement43) {
            flow84.alpha = 0.5;
        }
        }
        {
        var fightBeatDookuNodamage: EAchievement = EAchievement.FIGHT_BEAT_DOOKU_NODAMAGE;
        var hasAchievement44: Bool = Achievements.hasAchievement(fightBeatDookuNodamage);
        var flow85: h2d.Flow = new h2d.Flow(this.fContent);
        flow85.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow85.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile43: h2d.Tile;
        switch (fightBeatDookuNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile43 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement44 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile43 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement44 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile43 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement44 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile43 = Assets.achievements.getTile((hasAchievement44 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement44 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile43 = Assets.achievements.getTile(Std.string(fightBeatDookuNodamage) + (hasAchievement44 ? "" : "Off"));
        }
        var bitmap43: h2d.Bitmap = new h2d.Bitmap(tile43, flow85);
        var scaleX43: Float = this.get_pixelScale() * 0.5;
        bitmap43.scaleX = scaleX43;
        bitmap43.scaleY = scaleX43;
        var flow86: h2d.Flow = new h2d.Flow(flow85);
        flow86.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow86.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow86.set_isVertical(true);
        var maxWidthWanted30 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap43.tile.width * bitmap43.scaleX - flow85.horizontalSpacing);
        var str85: String = (!hasAchievement44 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatDookuNodamage));
        var makeText86: Text = Assets.makeText(str85, null, true, flow86);
        makeText86.maxWidthWanted = maxWidthWanted30;
        makeText86.onResize();
        var str86: String = (!hasAchievement44 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatDookuNodamage));
        var makeText87: Text = Assets.makeText(str86, Text.COLORS.get("ST"), false, flow86);
        makeText87.maxWidthWanted = maxWidthWanted30;
        makeText87.onResize();
        if (!hasAchievement44) {
            flow86.alpha = 0.5;
        }
        }
        {
        var featCatKillDeath: EAchievement = EAchievement.FEAT_CAT_KILL_DEATH;
        var hasAchievement45: Bool = Achievements.hasAchievement(featCatKillDeath);
        var flow87: h2d.Flow = new h2d.Flow(this.fContent);
        flow87.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow87.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile44: h2d.Tile;
        switch (featCatKillDeath) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile44 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement45 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile44 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement45 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile44 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement45 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile44 = Assets.achievements.getTile((hasAchievement45 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement45 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile44 = Assets.achievements.getTile(Std.string(featCatKillDeath) + (hasAchievement45 ? "" : "Off"));
        }
        var bitmap44: h2d.Bitmap = new h2d.Bitmap(tile44, flow87);
        var scaleX44: Float = this.get_pixelScale() * 0.5;
        bitmap44.scaleX = scaleX44;
        bitmap44.scaleY = scaleX44;
        var flow88: h2d.Flow = new h2d.Flow(flow87);
        flow88.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow88.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow88.set_isVertical(true);
        var maxWidthWanted75 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap44.tile.width * bitmap44.scaleX - flow87.horizontalSpacing);
        var str87: String = (!hasAchievement45 ? Lang.t.get("???", null) : Lang.getAchievementName(featCatKillDeath));
        var makeText88: Text = Assets.makeText(str87, null, true, flow88);
        makeText88.maxWidthWanted = maxWidthWanted75;
        makeText88.onResize();
        var str88: String = (!hasAchievement45 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featCatKillDeath));
        var makeText89: Text = Assets.makeText(str88, Text.COLORS.get("ST"), false, flow88);
        makeText89.maxWidthWanted = maxWidthWanted75;
        makeText89.onResize();
        if (!hasAchievement45) {
            flow88.alpha = 0.5;
        }
        }
        {
        var featAxeKillWwolf: EAchievement = EAchievement.FEAT_AXE_KILL_WWOLF;
        var hasAchievement46: Bool = Achievements.hasAchievement(featAxeKillWwolf);
        var flow89: h2d.Flow = new h2d.Flow(this.fContent);
        flow89.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow89.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile45: h2d.Tile;
        switch (featAxeKillWwolf) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile45 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement46 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile45 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement46 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile45 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement46 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile45 = Assets.achievements.getTile((hasAchievement46 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement46 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile45 = Assets.achievements.getTile(Std.string(featAxeKillWwolf) + (hasAchievement46 ? "" : "Off"));
        }
        var bitmap45: h2d.Bitmap = new h2d.Bitmap(tile45, flow89);
        var scaleX45: Float = this.get_pixelScale() * 0.5;
        bitmap45.scaleX = scaleX45;
        bitmap45.scaleY = scaleX45;
        var flow90: h2d.Flow = new h2d.Flow(flow89);
        flow90.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow90.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow90.set_isVertical(true);
        var maxWidthWanted77 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap45.tile.width * bitmap45.scaleX - flow89.horizontalSpacing);
        var str89: String = (!hasAchievement46 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featAxeKillWwolf));
        var makeText90: Text = Assets.makeText(str89, null, true, flow90);
        makeText90.maxWidthWanted = maxWidthWanted77;
        makeText90.onResize();
        var str90: String = (!hasAchievement46 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featAxeKillWwolf));
        var makeText91: Text = Assets.makeText(str90, Text.COLORS.get("ST"), false, flow90);
        makeText91.maxWidthWanted = maxWidthWanted77;
        makeText91.onResize();
        if (!hasAchievement46) {
            flow90.alpha = 0.5;
        }
        }
        {
        var featVkillerKillDooku: EAchievement = EAchievement.FEAT_VKILLER_KILL_DOOKU;
        var hasAchievement47: Bool = Achievements.hasAchievement(featVkillerKillDooku);
        var flow91: h2d.Flow = new h2d.Flow(this.fContent);
        flow91.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow91.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile46: h2d.Tile;
        switch (featVkillerKillDooku) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile46 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement47 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile46 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement47 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile46 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement47 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile46 = Assets.achievements.getTile((hasAchievement47 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement47 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile46 = Assets.achievements.getTile(Std.string(featVkillerKillDooku) + (hasAchievement47 ? "" : "Off"));
        }
        var bitmap46: h2d.Bitmap = new h2d.Bitmap(tile46, flow91);
        var scaleX46: Float = this.get_pixelScale() * 0.5;
        bitmap46.scaleX = scaleX46;
        bitmap46.scaleY = scaleX46;
        var flow92: h2d.Flow = new h2d.Flow(flow91);
        flow92.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow92.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow92.set_isVertical(true);
        var maxWidthWanted32 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap46.tile.width * bitmap46.scaleX - flow91.horizontalSpacing);
        var str91: String = (!hasAchievement47 ? Lang.t.get("???", null) : Lang.getAchievementName(featVkillerKillDooku));
        var makeText92: Text = Assets.makeText(str91, null, true, flow92);
        makeText92.maxWidthWanted = maxWidthWanted32;
        makeText92.onResize();
        var str92: String = (!hasAchievement47 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featVkillerKillDooku));
        var makeText93: Text = Assets.makeText(str92, Text.COLORS.get("ST"), false, flow92);
        makeText93.maxWidthWanted = maxWidthWanted32;
        makeText93.onResize();
        if (!hasAchievement47) {
            flow92.alpha = 0.5;
        }
        }
        {
        var featBibleMultiHit: EAchievement = EAchievement.FEAT_BIBLE_MULTI_HIT;
        var hasAchievement48: Bool = Achievements.hasAchievement(featBibleMultiHit);
        var flow93: h2d.Flow = new h2d.Flow(this.fContent);
        flow93.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow93.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile47: h2d.Tile;
        switch (featBibleMultiHit) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile47 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement48 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile47 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement48 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile47 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement48 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile47 = Assets.achievements.getTile((hasAchievement48 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement48 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile47 = Assets.achievements.getTile(Std.string(featBibleMultiHit) + (hasAchievement48 ? "" : "Off"));
        }
        var bitmap47: h2d.Bitmap = new h2d.Bitmap(tile47, flow93);
        var scaleX47: Float = this.get_pixelScale() * 0.5;
        bitmap47.scaleX = scaleX47;
        bitmap47.scaleY = scaleX47;
        var flow94: h2d.Flow = new h2d.Flow(flow93);
        flow94.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow94.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow94.set_isVertical(true);
        var maxWidthWanted80 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap47.tile.width * bitmap47.scaleX - flow93.horizontalSpacing);
        var str93: String = (!hasAchievement48 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featBibleMultiHit));
        var makeText94: Text = Assets.makeText(str93, null, true, flow94);
        makeText94.maxWidthWanted = maxWidthWanted80;
        makeText94.onResize();
        var str94: String = (!hasAchievement48 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featBibleMultiHit));
        var makeText95: Text = Assets.makeText(str94, Text.COLORS.get("ST"), false, flow94);
        makeText95.maxWidthWanted = maxWidthWanted80;
        makeText95.onResize();
        if (!hasAchievement48) {
            flow94.alpha = 0.5;
        }
        }
        {
        var zzSmooth20: Null<Bool> = null;
        var fContent2: h2d.Object = this.fContent;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent2 != null) {
            fContent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth20 != null) {
            hSprite.smooth = zzSmooth20;
        }
        hSprite.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale: Float = this.get_pixelScale();
        hSprite.scaleY = pixelScale;
        var rpGuiKey = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(rpGuiKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey;
        }
        hSprite.alpha = cast(v02, Float);
        }
        {
        var exploGetruneVine: EAchievement = EAchievement.EXPLO_GETRUNE_VINE;
        var hasAchievement49: Bool = Achievements.hasAchievement(exploGetruneVine);
        var flow95: h2d.Flow = new h2d.Flow(this.fContent);
        flow95.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow95.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile48: h2d.Tile;
        switch (exploGetruneVine) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile48 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement49 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile48 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement49 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile48 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement49 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile48 = Assets.achievements.getTile((hasAchievement49 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement49 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile48 = Assets.achievements.getTile(Std.string(exploGetruneVine) + (hasAchievement49 ? "" : "Off"));
        }
        var bitmap48: h2d.Bitmap = new h2d.Bitmap(tile48, flow95);
        var scaleX48: Float = this.get_pixelScale() * 0.5;
        bitmap48.scaleX = scaleX48;
        bitmap48.scaleY = scaleX48;
        var flow96: h2d.Flow = new h2d.Flow(flow95);
        flow96.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow96.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow96.set_isVertical(true);
        var maxWidthWanted81 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap48.tile.width * bitmap48.scaleX - flow95.horizontalSpacing);
        var str95: String = (!hasAchievement49 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetruneVine));
        var makeText96: Text = Assets.makeText(str95, null, true, flow96);
        makeText96.maxWidthWanted = maxWidthWanted81;
        makeText96.onResize();
        var str96: String = (!hasAchievement49 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetruneVine));
        var makeText97: Text = Assets.makeText(str96, Text.COLORS.get("ST"), false, flow96);
        makeText97.maxWidthWanted = maxWidthWanted81;
        makeText97.onResize();
        if (!hasAchievement49) {
            flow96.alpha = 0.5;
        }
        }
        {
        var exploGetruneTeleport: EAchievement = EAchievement.EXPLO_GETRUNE_TELEPORT;
        var hasAchievement50: Bool = Achievements.hasAchievement(exploGetruneTeleport);
        var flow97: h2d.Flow = new h2d.Flow(this.fContent);
        flow97.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow97.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile49: h2d.Tile;
        switch (exploGetruneTeleport) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile49 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement50 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile49 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement50 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile49 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement50 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile49 = Assets.achievements.getTile((hasAchievement50 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement50 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile49 = Assets.achievements.getTile(Std.string(exploGetruneTeleport) + (hasAchievement50 ? "" : "Off"));
        }
        var bitmap49: h2d.Bitmap = new h2d.Bitmap(tile49, flow97);
        var scaleX49: Float = this.get_pixelScale() * 0.5;
        bitmap49.scaleX = scaleX49;
        bitmap49.scaleY = scaleX49;
        var flow98: h2d.Flow = new h2d.Flow(flow97);
        flow98.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow98.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow98.set_isVertical(true);
        var maxWidthWanted82 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap49.tile.width * bitmap49.scaleX - flow97.horizontalSpacing);
        var str97: String = (!hasAchievement50 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetruneTeleport));
        var makeText98: Text = Assets.makeText(str97, null, true, flow98);
        makeText98.maxWidthWanted = maxWidthWanted82;
        makeText98.onResize();
        var str98: String = (!hasAchievement50 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetruneTeleport));
        var makeText99: Text = Assets.makeText(str98, Text.COLORS.get("ST"), false, flow98);
        makeText99.maxWidthWanted = maxWidthWanted82;
        makeText99.onResize();
        if (!hasAchievement50) {
            flow98.alpha = 0.5;
        }
        }
        {
        var exploGetruneScoring: EAchievement = EAchievement.EXPLO_GETRUNE_SCORING;
        var hasAchievement51: Bool = Achievements.hasAchievement(exploGetruneScoring);
        var flow99: h2d.Flow = new h2d.Flow(this.fContent);
        flow99.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow99.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile50: h2d.Tile;
        switch (exploGetruneScoring) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile50 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement51 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile50 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement51 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile50 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement51 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile50 = Assets.achievements.getTile((hasAchievement51 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement51 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile50 = Assets.achievements.getTile(Std.string(exploGetruneScoring) + (hasAchievement51 ? "" : "Off"));
        }
        var bitmap50: h2d.Bitmap = new h2d.Bitmap(tile50, flow99);
        var scaleX50: Float = this.get_pixelScale() * 0.5;
        bitmap50.scaleX = scaleX50;
        bitmap50.scaleY = scaleX50;
        var flow100: h2d.Flow = new h2d.Flow(flow99);
        flow100.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow100.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow100.set_isVertical(true);
        var maxWidthWanted83 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap50.tile.width * bitmap50.scaleX - flow99.horizontalSpacing);
        var str99: String = (!hasAchievement51 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetruneScoring));
        var makeText100: Text = Assets.makeText(str99, null, true, flow100);
        makeText100.maxWidthWanted = maxWidthWanted83;
        makeText100.onResize();
        var str100: String = (!hasAchievement51 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetruneScoring));
        var makeText101: Text = Assets.makeText(str100, Text.COLORS.get("ST"), false, flow100);
        makeText101.maxWidthWanted = maxWidthWanted83;
        makeText101.onResize();
        if (!hasAchievement51) {
            flow100.alpha = 0.5;
        }
        }
        {
        var exploGetruneWallgrab: EAchievement = EAchievement.EXPLO_GETRUNE_WALLGRAB;
        var hasAchievement52: Bool = Achievements.hasAchievement(exploGetruneWallgrab);
        var flow101: h2d.Flow = new h2d.Flow(this.fContent);
        flow101.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow101.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile51: h2d.Tile;
        switch (exploGetruneWallgrab) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile51 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement52 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile51 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement52 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile51 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement52 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile51 = Assets.achievements.getTile((hasAchievement52 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement52 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile51 = Assets.achievements.getTile(Std.string(exploGetruneWallgrab) + (hasAchievement52 ? "" : "Off"));
        }
        var bitmap51: h2d.Bitmap = new h2d.Bitmap(tile51, flow101);
        var scaleX51: Float = this.get_pixelScale() * 0.5;
        bitmap51.scaleX = scaleX51;
        bitmap51.scaleY = scaleX51;
        var flow102: h2d.Flow = new h2d.Flow(flow101);
        flow102.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow102.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow102.set_isVertical(true);
        var maxWidthWanted84 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap51.tile.width * bitmap51.scaleX - flow101.horizontalSpacing);
        var str101: String = (!hasAchievement52 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetruneWallgrab));
        var makeText102: Text = Assets.makeText(str101, null, true, flow102);
        makeText102.maxWidthWanted = maxWidthWanted84;
        makeText102.onResize();
        var str102: String = (!hasAchievement52 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetruneWallgrab));
        var makeText103: Text = Assets.makeText(str102, Text.COLORS.get("ST"), false, flow102);
        makeText103.maxWidthWanted = maxWidthWanted84;
        makeText103.onResize();
        if (!hasAchievement52) {
            flow102.alpha = 0.5;
        }
        }
        {
        var exploGetruneBreakground: EAchievement = EAchievement.EXPLO_GETRUNE_BREAKGROUND;
        var hasAchievement53: Bool = Achievements.hasAchievement(exploGetruneBreakground);
        var flow103: h2d.Flow = new h2d.Flow(this.fContent);
        flow103.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow103.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile52: h2d.Tile;
        switch (exploGetruneBreakground) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile52 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement53 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile52 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement53 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile52 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement53 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile52 = Assets.achievements.getTile((hasAchievement53 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement53 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile52 = Assets.achievements.getTile(Std.string(exploGetruneBreakground) + (hasAchievement53 ? "" : "Off"));
        }
        var bitmap52: h2d.Bitmap = new h2d.Bitmap(tile52, flow103);
        var scaleX52: Float = this.get_pixelScale() * 0.5;
        bitmap52.scaleX = scaleX52;
        bitmap52.scaleY = scaleX52;
        var flow104: h2d.Flow = new h2d.Flow(flow103);
        flow104.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow104.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow104.set_isVertical(true);
        var maxWidthWanted85 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap52.tile.width * bitmap52.scaleX - flow103.horizontalSpacing);
        var str103: String = (!hasAchievement53 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetruneBreakground));
        var makeText104: Text = Assets.makeText(str103, null, true, flow104);
        makeText104.maxWidthWanted = maxWidthWanted85;
        makeText104.onResize();
        var str104: String = (!hasAchievement53 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetruneBreakground));
        var makeText105: Text = Assets.makeText(str104, Text.COLORS.get("ST"), false, flow104);
        makeText105.maxWidthWanted = maxWidthWanted85;
        makeText105.onResize();
        if (!hasAchievement53) {
            flow104.alpha = 0.5;
        }
        }
        {
        var zzSmooth21: Null<Bool> = null;
        var fContent3: h2d.Object = this.fContent;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent3 != null) {
            fContent3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth21 != null) {
            hSprite2.smooth = zzSmooth21;
        }
        hSprite2.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale2: Float = this.get_pixelScale();
        hSprite2.scaleY = pixelScale2;
        var rpGuiKey2 = "co_alphaLine";
        var v03: Null<Float> = (cast Data.gui.byId.get(rpGuiKey2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey2;
        }
        hSprite2.alpha = cast(v03, Float);
        }
        {
        var fightBeatBehemoth: EAchievement = EAchievement.FIGHT_BEAT_BEHEMOTH;
        var hasAchievement54: Bool = Achievements.hasAchievement(fightBeatBehemoth);
        var flow105: h2d.Flow = new h2d.Flow(this.fContent);
        flow105.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow105.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile53: h2d.Tile;
        switch (fightBeatBehemoth) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile53 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement54 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile53 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement54 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile53 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement54 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile53 = Assets.achievements.getTile((hasAchievement54 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement54 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile53 = Assets.achievements.getTile(Std.string(fightBeatBehemoth) + (hasAchievement54 ? "" : "Off"));
        }
        var bitmap53: h2d.Bitmap = new h2d.Bitmap(tile53, flow105);
        var scaleX53: Float = this.get_pixelScale() * 0.5;
        bitmap53.scaleX = scaleX53;
        bitmap53.scaleY = scaleX53;
        var flow106: h2d.Flow = new h2d.Flow(flow105);
        flow106.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow106.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow106.set_isVertical(true);
        var maxWidthWanted86 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap53.tile.width * bitmap53.scaleX - flow105.horizontalSpacing);
        var str105: String = (!hasAchievement54 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatBehemoth));
        var makeText106: Text = Assets.makeText(str105, null, true, flow106);
        makeText106.maxWidthWanted = maxWidthWanted86;
        makeText106.onResize();
        var str106: String = (!hasAchievement54 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatBehemoth));
        var makeText107: Text = Assets.makeText(str106, Text.COLORS.get("ST"), false, flow106);
        makeText107.maxWidthWanted = maxWidthWanted86;
        makeText107.onResize();
        if (!hasAchievement54) {
            flow106.alpha = 0.5;
        }
        }
        {
        var fightBeatBehemothNodamage: EAchievement = EAchievement.FIGHT_BEAT_BEHEMOTH_NODAMAGE;
        var hasAchievement55: Bool = Achievements.hasAchievement(fightBeatBehemothNodamage);
        var flow107: h2d.Flow = new h2d.Flow(this.fContent);
        flow107.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow107.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile54: h2d.Tile;
        switch (fightBeatBehemothNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile54 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement55 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile54 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement55 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile54 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement55 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile54 = Assets.achievements.getTile((hasAchievement55 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement55 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile54 = Assets.achievements.getTile(Std.string(fightBeatBehemothNodamage) + (hasAchievement55 ? "" : "Off"));
        }
        var bitmap54: h2d.Bitmap = new h2d.Bitmap(tile54, flow107);
        var scaleX54: Float = this.get_pixelScale() * 0.5;
        bitmap54.scaleX = scaleX54;
        bitmap54.scaleY = scaleX54;
        var flow108: h2d.Flow = new h2d.Flow(flow107);
        flow108.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow108.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow108.set_isVertical(true);
        var maxWidthWanted87 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap54.tile.width * bitmap54.scaleX - flow107.horizontalSpacing);
        var str107: String = (!hasAchievement55 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatBehemothNodamage));
        var makeText108: Text = Assets.makeText(str107, null, true, flow108);
        makeText108.maxWidthWanted = maxWidthWanted87;
        makeText108.onResize();
        var str108: String = (!hasAchievement55 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatBehemothNodamage));
        var makeText109: Text = Assets.makeText(str108, Text.COLORS.get("ST"), false, flow108);
        makeText109.maxWidthWanted = maxWidthWanted87;
        makeText109.onResize();
        if (!hasAchievement55) {
            flow108.alpha = 0.5;
        }
        }
        {
        var fightBeatMamatick: EAchievement = EAchievement.FIGHT_BEAT_MAMATICK;
        var hasAchievement56: Bool = Achievements.hasAchievement(fightBeatMamatick);
        var flow109: h2d.Flow = new h2d.Flow(this.fContent);
        flow109.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow109.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile55: h2d.Tile;
        switch (fightBeatMamatick) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile55 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement56 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile55 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement56 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile55 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement56 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile55 = Assets.achievements.getTile((hasAchievement56 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement56 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile55 = Assets.achievements.getTile(Std.string(fightBeatMamatick) + (hasAchievement56 ? "" : "Off"));
        }
        var bitmap55: h2d.Bitmap = new h2d.Bitmap(tile55, flow109);
        var scaleX55: Float = this.get_pixelScale() * 0.5;
        bitmap55.scaleX = scaleX55;
        bitmap55.scaleY = scaleX55;
        var flow110: h2d.Flow = new h2d.Flow(flow109);
        flow110.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow110.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow110.set_isVertical(true);
        var maxWidthWanted88 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap55.tile.width * bitmap55.scaleX - flow109.horizontalSpacing);
        var str109: String = (!hasAchievement56 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatMamatick));
        var makeText110: Text = Assets.makeText(str109, null, true, flow110);
        makeText110.maxWidthWanted = maxWidthWanted88;
        makeText110.onResize();
        var str110: String = (!hasAchievement56 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatMamatick));
        var makeText111: Text = Assets.makeText(str110, Text.COLORS.get("ST"), false, flow110);
        makeText111.maxWidthWanted = maxWidthWanted88;
        makeText111.onResize();
        if (!hasAchievement56) {
            flow110.alpha = 0.5;
        }
        }
        {
        var fightBeatMamatickNodamage: EAchievement = EAchievement.FIGHT_BEAT_MAMATICK_NODAMAGE;
        var hasAchievement57: Bool = Achievements.hasAchievement(fightBeatMamatickNodamage);
        var flow111: h2d.Flow = new h2d.Flow(this.fContent);
        flow111.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow111.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile56: h2d.Tile;
        switch (fightBeatMamatickNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile56 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement57 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile56 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement57 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile56 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement57 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile56 = Assets.achievements.getTile((hasAchievement57 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement57 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile56 = Assets.achievements.getTile(Std.string(fightBeatMamatickNodamage) + (hasAchievement57 ? "" : "Off"));
        }
        var bitmap56: h2d.Bitmap = new h2d.Bitmap(tile56, flow111);
        var scaleX56: Float = this.get_pixelScale() * 0.5;
        bitmap56.scaleX = scaleX56;
        bitmap56.scaleY = scaleX56;
        var flow112: h2d.Flow = new h2d.Flow(flow111);
        flow112.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow112.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow112.set_isVertical(true);
        var maxWidthWanted89 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap56.tile.width * bitmap56.scaleX - flow111.horizontalSpacing);
        var str111: String = (!hasAchievement57 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatMamatickNodamage));
        var makeText112: Text = Assets.makeText(str111, null, true, flow112);
        makeText112.maxWidthWanted = maxWidthWanted89;
        makeText112.onResize();
        var str112: String = (!hasAchievement57 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatMamatickNodamage));
        var makeText113: Text = Assets.makeText(str112, Text.COLORS.get("ST"), false, flow112);
        makeText113.maxWidthWanted = maxWidthWanted89;
        makeText113.onResize();
        if (!hasAchievement57) {
            flow112.alpha = 0.5;
        }
        }
        {
        var fightBeatGardener: EAchievement = EAchievement.FIGHT_BEAT_GARDENER;
        var hasAchievement58: Bool = Achievements.hasAchievement(fightBeatGardener);
        var flow113: h2d.Flow = new h2d.Flow(this.fContent);
        flow113.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow113.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile57: h2d.Tile;
        switch (fightBeatGardener) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile57 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement58 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile57 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement58 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile57 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement58 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile57 = Assets.achievements.getTile((hasAchievement58 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement58 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile57 = Assets.achievements.getTile(Std.string(fightBeatGardener) + (hasAchievement58 ? "" : "Off"));
        }
        var bitmap57: h2d.Bitmap = new h2d.Bitmap(tile57, flow113);
        var scaleX57: Float = this.get_pixelScale() * 0.5;
        bitmap57.scaleX = scaleX57;
        bitmap57.scaleY = scaleX57;
        var flow114: h2d.Flow = new h2d.Flow(flow113);
        flow114.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow114.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow114.set_isVertical(true);
        var maxWidthWanted90 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap57.tile.width * bitmap57.scaleX - flow113.horizontalSpacing);
        var str113: String = (!hasAchievement58 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatGardener));
        var makeText114: Text = Assets.makeText(str113, null, true, flow114);
        makeText114.maxWidthWanted = maxWidthWanted90;
        makeText114.onResize();
        var str114: String = (!hasAchievement58 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatGardener));
        var makeText115: Text = Assets.makeText(str114, Text.COLORS.get("ST"), false, flow114);
        makeText115.maxWidthWanted = maxWidthWanted90;
        makeText115.onResize();
        if (!hasAchievement58) {
            flow114.alpha = 0.5;
        }
        }
        {
        var fightBeatGardenerNodamage: EAchievement = EAchievement.FIGHT_BEAT_GARDENER_NODAMAGE;
        var hasAchievement59: Bool = Achievements.hasAchievement(fightBeatGardenerNodamage);
        var flow115: h2d.Flow = new h2d.Flow(this.fContent);
        flow115.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow115.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile58: h2d.Tile;
        switch (fightBeatGardenerNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile58 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement59 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile58 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement59 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile58 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement59 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile58 = Assets.achievements.getTile((hasAchievement59 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement59 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile58 = Assets.achievements.getTile(Std.string(fightBeatGardenerNodamage) + (hasAchievement59 ? "" : "Off"));
        }
        var bitmap58: h2d.Bitmap = new h2d.Bitmap(tile58, flow115);
        var scaleX58: Float = this.get_pixelScale() * 0.5;
        bitmap58.scaleX = scaleX58;
        bitmap58.scaleY = scaleX58;
        var flow116: h2d.Flow = new h2d.Flow(flow115);
        flow116.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow116.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow116.set_isVertical(true);
        var maxWidthWanted34 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap58.tile.width * bitmap58.scaleX - flow115.horizontalSpacing);
        var str115: String = (!hasAchievement59 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatGardenerNodamage));
        var makeText116: Text = Assets.makeText(str115, null, true, flow116);
        makeText116.maxWidthWanted = maxWidthWanted34;
        makeText116.onResize();
        var str116: String = (!hasAchievement59 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatGardenerNodamage));
        var makeText117: Text = Assets.makeText(str116, Text.COLORS.get("ST"), false, flow116);
        makeText117.maxWidthWanted = maxWidthWanted34;
        makeText117.onResize();
        if (!hasAchievement59) {
            flow116.alpha = 0.5;
        }
        }
        {
        var fightBeatGardenerNobounce: EAchievement = EAchievement.FIGHT_BEAT_GARDENER_NOBOUNCE;
        var hasAchievement60: Bool = Achievements.hasAchievement(fightBeatGardenerNobounce);
        var flow117: h2d.Flow = new h2d.Flow(this.fContent);
        flow117.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow117.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile59: h2d.Tile;
        switch (fightBeatGardenerNobounce) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile59 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement60 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile59 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement60 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile59 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement60 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile59 = Assets.achievements.getTile((hasAchievement60 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement60 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile59 = Assets.achievements.getTile(Std.string(fightBeatGardenerNobounce) + (hasAchievement60 ? "" : "Off"));
        }
        var bitmap59: h2d.Bitmap = new h2d.Bitmap(tile59, flow117);
        var scaleX59: Float = this.get_pixelScale() * 0.5;
        bitmap59.scaleX = scaleX59;
        bitmap59.scaleY = scaleX59;
        var flow118: h2d.Flow = new h2d.Flow(flow117);
        flow118.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow118.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow118.set_isVertical(true);
        var maxWidthWanted35 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap59.tile.width * bitmap59.scaleX - flow117.horizontalSpacing);
        var str117: String = (!hasAchievement60 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatGardenerNobounce));
        var makeText118: Text = Assets.makeText(str117, null, true, flow118);
        makeText118.maxWidthWanted = maxWidthWanted35;
        makeText118.onResize();
        var str118: String = (!hasAchievement60 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatGardenerNobounce));
        var makeText119: Text = Assets.makeText(str118, Text.COLORS.get("ST"), false, flow118);
        makeText119.maxWidthWanted = maxWidthWanted35;
        makeText119.onResize();
        if (!hasAchievement60) {
            flow118.alpha = 0.5;
        }
        }
        {
        var fightBeatBeholder: EAchievement = EAchievement.FIGHT_BEAT_BEHOLDER;
        var hasAchievement61: Bool = Achievements.hasAchievement(fightBeatBeholder);
        var flow119: h2d.Flow = new h2d.Flow(this.fContent);
        flow119.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow119.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile60: h2d.Tile;
        switch (fightBeatBeholder) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile60 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement61 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile60 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement61 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile60 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement61 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile60 = Assets.achievements.getTile((hasAchievement61 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement61 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile60 = Assets.achievements.getTile(Std.string(fightBeatBeholder) + (hasAchievement61 ? "" : "Off"));
        }
        var bitmap60: h2d.Bitmap = new h2d.Bitmap(tile60, flow119);
        var scaleX60: Float = this.get_pixelScale() * 0.5;
        bitmap60.scaleX = scaleX60;
        bitmap60.scaleY = scaleX60;
        var flow120: h2d.Flow = new h2d.Flow(flow119);
        flow120.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow120.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow120.set_isVertical(true);
        var maxWidthWanted91 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap60.tile.width * bitmap60.scaleX - flow119.horizontalSpacing);
        var str119: String = (!hasAchievement61 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatBeholder));
        var makeText120: Text = Assets.makeText(str119, null, true, flow120);
        makeText120.maxWidthWanted = maxWidthWanted91;
        makeText120.onResize();
        var str120: String = (!hasAchievement61 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatBeholder));
        var makeText121: Text = Assets.makeText(str120, Text.COLORS.get("ST"), false, flow120);
        makeText121.maxWidthWanted = maxWidthWanted91;
        makeText121.onResize();
        if (!hasAchievement61) {
            flow120.alpha = 0.5;
        }
        }
        {
        var fightBeatBeholderNodamage: EAchievement = EAchievement.FIGHT_BEAT_BEHOLDER_NODAMAGE;
        var hasAchievement62: Bool = Achievements.hasAchievement(fightBeatBeholderNodamage);
        var flow121: h2d.Flow = new h2d.Flow(this.fContent);
        flow121.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow121.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile61: h2d.Tile;
        switch (fightBeatBeholderNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile61 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement62 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile61 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement62 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile61 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement62 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile61 = Assets.achievements.getTile((hasAchievement62 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement62 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile61 = Assets.achievements.getTile(Std.string(fightBeatBeholderNodamage) + (hasAchievement62 ? "" : "Off"));
        }
        var bitmap61: h2d.Bitmap = new h2d.Bitmap(tile61, flow121);
        var scaleX61: Float = this.get_pixelScale() * 0.5;
        bitmap61.scaleX = scaleX61;
        bitmap61.scaleY = scaleX61;
        var flow122: h2d.Flow = new h2d.Flow(flow121);
        flow122.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow122.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow122.set_isVertical(true);
        var maxWidthWanted92 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap61.tile.width * bitmap61.scaleX - flow121.horizontalSpacing);
        var str121: String = (!hasAchievement62 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatBeholderNodamage));
        var makeText122: Text = Assets.makeText(str121, null, true, flow122);
        makeText122.maxWidthWanted = maxWidthWanted92;
        makeText122.onResize();
        var str122: String = (!hasAchievement62 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatBeholderNodamage));
        var makeText123: Text = Assets.makeText(str122, Text.COLORS.get("ST"), false, flow122);
        makeText123.maxWidthWanted = maxWidthWanted92;
        makeText123.onResize();
        if (!hasAchievement62) {
            flow122.alpha = 0.5;
        }
        }
        {
        var fightBeatBerserk: EAchievement = EAchievement.FIGHT_BEAT_BERSERK;
        var hasAchievement63: Bool = Achievements.hasAchievement(fightBeatBerserk);
        var flow123: h2d.Flow = new h2d.Flow(this.fContent);
        flow123.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow123.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile62: h2d.Tile;
        switch (fightBeatBerserk) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile62 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement63 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile62 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement63 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile62 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement63 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile62 = Assets.achievements.getTile((hasAchievement63 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement63 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile62 = Assets.achievements.getTile(Std.string(fightBeatBerserk) + (hasAchievement63 ? "" : "Off"));
        }
        var bitmap62: h2d.Bitmap = new h2d.Bitmap(tile62, flow123);
        var scaleX62: Float = this.get_pixelScale() * 0.5;
        bitmap62.scaleX = scaleX62;
        bitmap62.scaleY = scaleX62;
        var flow124: h2d.Flow = new h2d.Flow(flow123);
        flow124.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow124.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow124.set_isVertical(true);
        var maxWidthWanted37 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap62.tile.width * bitmap62.scaleX - flow123.horizontalSpacing);
        var str123: String = (!hasAchievement63 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatBerserk));
        var makeText124: Text = Assets.makeText(str123, null, true, flow124);
        makeText124.maxWidthWanted = maxWidthWanted37;
        makeText124.onResize();
        var str124: String = (!hasAchievement63 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatBerserk));
        var makeText125: Text = Assets.makeText(str124, Text.COLORS.get("ST"), false, flow124);
        makeText125.maxWidthWanted = maxWidthWanted37;
        makeText125.onResize();
        if (!hasAchievement63) {
            flow124.alpha = 0.5;
        }
        }
        {
        var fightBeatBerserkNodamage: EAchievement = EAchievement.FIGHT_BEAT_BERSERK_NODAMAGE;
        var hasAchievement64: Bool = Achievements.hasAchievement(fightBeatBerserkNodamage);
        var flow125: h2d.Flow = new h2d.Flow(this.fContent);
        flow125.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow125.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile63: h2d.Tile;
        switch (fightBeatBerserkNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile63 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement64 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile63 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement64 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile63 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement64 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile63 = Assets.achievements.getTile((hasAchievement64 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement64 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile63 = Assets.achievements.getTile(Std.string(fightBeatBerserkNodamage) + (hasAchievement64 ? "" : "Off"));
        }
        var bitmap63: h2d.Bitmap = new h2d.Bitmap(tile63, flow125);
        var scaleX63: Float = this.get_pixelScale() * 0.5;
        bitmap63.scaleX = scaleX63;
        bitmap63.scaleY = scaleX63;
        var flow126: h2d.Flow = new h2d.Flow(flow125);
        flow126.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow126.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow126.set_isVertical(true);
        var maxWidthWanted93 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap63.tile.width * bitmap63.scaleX - flow125.horizontalSpacing);
        var str125: String = (!hasAchievement64 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatBerserkNodamage));
        var makeText126: Text = Assets.makeText(str125, null, true, flow126);
        makeText126.maxWidthWanted = maxWidthWanted93;
        makeText126.onResize();
        var str126: String = (!hasAchievement64 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatBerserkNodamage));
        var makeText127: Text = Assets.makeText(str126, Text.COLORS.get("ST"), false, flow126);
        makeText127.maxWidthWanted = maxWidthWanted93;
        makeText127.onResize();
        if (!hasAchievement64) {
            flow126.alpha = 0.5;
        }
        }
        {
        var fightBeatGiant: EAchievement = EAchievement.FIGHT_BEAT_GIANT;
        var hasAchievement65: Bool = Achievements.hasAchievement(fightBeatGiant);
        var flow127: h2d.Flow = new h2d.Flow(this.fContent);
        flow127.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow127.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile64: h2d.Tile;
        switch (fightBeatGiant) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile64 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement65 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile64 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement65 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile64 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement65 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile64 = Assets.achievements.getTile((hasAchievement65 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement65 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile64 = Assets.achievements.getTile(Std.string(fightBeatGiant) + (hasAchievement65 ? "" : "Off"));
        }
        var bitmap64: h2d.Bitmap = new h2d.Bitmap(tile64, flow127);
        var scaleX64: Float = this.get_pixelScale() * 0.5;
        bitmap64.scaleX = scaleX64;
        bitmap64.scaleY = scaleX64;
        var flow128: h2d.Flow = new h2d.Flow(flow127);
        flow128.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow128.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow128.set_isVertical(true);
        var maxWidthWanted39 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap64.tile.width * bitmap64.scaleX - flow127.horizontalSpacing);
        var str127: String = (!hasAchievement65 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatGiant));
        var makeText128: Text = Assets.makeText(str127, null, true, flow128);
        makeText128.maxWidthWanted = maxWidthWanted39;
        makeText128.onResize();
        var str128: String = (!hasAchievement65 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatGiant));
        var makeText129: Text = Assets.makeText(str128, Text.COLORS.get("ST"), false, flow128);
        makeText129.maxWidthWanted = maxWidthWanted39;
        makeText129.onResize();
        if (!hasAchievement65) {
            flow128.alpha = 0.5;
        }
        }
        {
        var fightBeatGiantNodamage: EAchievement = EAchievement.FIGHT_BEAT_GIANT_NODAMAGE;
        var hasAchievement66: Bool = Achievements.hasAchievement(fightBeatGiantNodamage);
        var flow129: h2d.Flow = new h2d.Flow(this.fContent);
        flow129.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow129.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile65: h2d.Tile;
        switch (fightBeatGiantNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile65 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement66 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile65 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement66 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile65 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement66 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile65 = Assets.achievements.getTile((hasAchievement66 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement66 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile65 = Assets.achievements.getTile(Std.string(fightBeatGiantNodamage) + (hasAchievement66 ? "" : "Off"));
        }
        var bitmap65: h2d.Bitmap = new h2d.Bitmap(tile65, flow129);
        var scaleX65: Float = this.get_pixelScale() * 0.5;
        bitmap65.scaleX = scaleX65;
        bitmap65.scaleY = scaleX65;
        var flow130: h2d.Flow = new h2d.Flow(flow129);
        flow130.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow130.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow130.set_isVertical(true);
        var maxWidthWanted40 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap65.tile.width * bitmap65.scaleX - flow129.horizontalSpacing);
        var str129: String = (!hasAchievement66 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatGiantNodamage));
        var makeText130: Text = Assets.makeText(str129, null, true, flow130);
        makeText130.maxWidthWanted = maxWidthWanted40;
        makeText130.onResize();
        var str130: String = (!hasAchievement66 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatGiantNodamage));
        var makeText131: Text = Assets.makeText(str130, Text.COLORS.get("ST"), false, flow130);
        makeText131.maxWidthWanted = maxWidthWanted40;
        makeText131.onResize();
        if (!hasAchievement66) {
            flow130.alpha = 0.5;
        }
        }
        {
        var fightBeatKingshand: EAchievement = EAchievement.FIGHT_BEAT_KINGSHAND;
        var hasAchievement67: Bool = Achievements.hasAchievement(fightBeatKingshand);
        var flow131: h2d.Flow = new h2d.Flow(this.fContent);
        flow131.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow131.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile66: h2d.Tile;
        switch (fightBeatKingshand) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile66 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement67 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile66 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement67 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile66 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement67 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile66 = Assets.achievements.getTile((hasAchievement67 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement67 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile66 = Assets.achievements.getTile(Std.string(fightBeatKingshand) + (hasAchievement67 ? "" : "Off"));
        }
        var bitmap66: h2d.Bitmap = new h2d.Bitmap(tile66, flow131);
        var scaleX66: Float = this.get_pixelScale() * 0.5;
        bitmap66.scaleX = scaleX66;
        bitmap66.scaleY = scaleX66;
        var flow132: h2d.Flow = new h2d.Flow(flow131);
        flow132.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow132.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow132.set_isVertical(true);
        var maxWidthWanted41 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap66.tile.width * bitmap66.scaleX - flow131.horizontalSpacing);
        var str131: String = (!hasAchievement67 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatKingshand));
        var makeText132: Text = Assets.makeText(str131, null, true, flow132);
        makeText132.maxWidthWanted = maxWidthWanted41;
        makeText132.onResize();
        var str132: String = (!hasAchievement67 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatKingshand));
        var makeText133: Text = Assets.makeText(str132, Text.COLORS.get("ST"), false, flow132);
        makeText133.maxWidthWanted = maxWidthWanted41;
        makeText133.onResize();
        if (!hasAchievement67) {
            flow132.alpha = 0.5;
        }
        }
        {
        var fightBeatKingshandNodamage: EAchievement = EAchievement.FIGHT_BEAT_KINGSHAND_NODAMAGE;
        var hasAchievement68: Bool = Achievements.hasAchievement(fightBeatKingshandNodamage);
        var flow133: h2d.Flow = new h2d.Flow(this.fContent);
        flow133.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow133.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile67: h2d.Tile;
        switch (fightBeatKingshandNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile67 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement68 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile67 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement68 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile67 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement68 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile67 = Assets.achievements.getTile((hasAchievement68 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement68 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile67 = Assets.achievements.getTile(Std.string(fightBeatKingshandNodamage) + (hasAchievement68 ? "" : "Off"));
        }
        var bitmap67: h2d.Bitmap = new h2d.Bitmap(tile67, flow133);
        var scaleX67: Float = this.get_pixelScale() * 0.5;
        bitmap67.scaleX = scaleX67;
        bitmap67.scaleY = scaleX67;
        var flow134: h2d.Flow = new h2d.Flow(flow133);
        flow134.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow134.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow134.set_isVertical(true);
        var maxWidthWanted42 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap67.tile.width * bitmap67.scaleX - flow133.horizontalSpacing);
        var str133: String = (!hasAchievement68 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatKingshandNodamage));
        var makeText134: Text = Assets.makeText(str133, null, true, flow134);
        makeText134.maxWidthWanted = maxWidthWanted42;
        makeText134.onResize();
        var str134: String = (!hasAchievement68 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatKingshandNodamage));
        var makeText135: Text = Assets.makeText(str134, Text.COLORS.get("ST"), false, flow134);
        makeText135.maxWidthWanted = maxWidthWanted42;
        makeText135.onResize();
        if (!hasAchievement68) {
            flow134.alpha = 0.5;
        }
        }
        {
        var fightBeatCollector: EAchievement = EAchievement.FIGHT_BEAT_COLLECTOR;
        var hasAchievement69: Bool = Achievements.hasAchievement(fightBeatCollector);
        var flow135: h2d.Flow = new h2d.Flow(this.fContent);
        flow135.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow135.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile68: h2d.Tile;
        switch (fightBeatCollector) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile68 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement69 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile68 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement69 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile68 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement69 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile68 = Assets.achievements.getTile((hasAchievement69 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement69 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile68 = Assets.achievements.getTile(Std.string(fightBeatCollector) + (hasAchievement69 ? "" : "Off"));
        }
        var bitmap68: h2d.Bitmap = new h2d.Bitmap(tile68, flow135);
        var scaleX68: Float = this.get_pixelScale() * 0.5;
        bitmap68.scaleX = scaleX68;
        bitmap68.scaleY = scaleX68;
        var flow136: h2d.Flow = new h2d.Flow(flow135);
        flow136.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow136.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow136.set_isVertical(true);
        var maxWidthWanted94 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap68.tile.width * bitmap68.scaleX - flow135.horizontalSpacing);
        var str135: String = (!hasAchievement69 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatCollector));
        var makeText136: Text = Assets.makeText(str135, null, true, flow136);
        makeText136.maxWidthWanted = maxWidthWanted94;
        makeText136.onResize();
        var str136: String = (!hasAchievement69 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatCollector));
        var makeText137: Text = Assets.makeText(str136, Text.COLORS.get("ST"), false, flow136);
        makeText137.maxWidthWanted = maxWidthWanted94;
        makeText137.onResize();
        if (!hasAchievement69) {
            flow136.alpha = 0.5;
        }
        }
        {
        var fightBeatCollectorNodamage: EAchievement = EAchievement.FIGHT_BEAT_COLLECTOR_NODAMAGE;
        var hasAchievement70: Bool = Achievements.hasAchievement(fightBeatCollectorNodamage);
        var flow137: h2d.Flow = new h2d.Flow(this.fContent);
        flow137.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow137.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile69: h2d.Tile;
        switch (fightBeatCollectorNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile69 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement70 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile69 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement70 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile69 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement70 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile69 = Assets.achievements.getTile((hasAchievement70 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement70 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile69 = Assets.achievements.getTile(Std.string(fightBeatCollectorNodamage) + (hasAchievement70 ? "" : "Off"));
        }
        var bitmap69: h2d.Bitmap = new h2d.Bitmap(tile69, flow137);
        var scaleX69: Float = this.get_pixelScale() * 0.5;
        bitmap69.scaleX = scaleX69;
        bitmap69.scaleY = scaleX69;
        var flow138: h2d.Flow = new h2d.Flow(flow137);
        flow138.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow138.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow138.set_isVertical(true);
        var maxWidthWanted95 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap69.tile.width * bitmap69.scaleX - flow137.horizontalSpacing);
        var str137: String = (!hasAchievement70 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatCollectorNodamage));
        var makeText138: Text = Assets.makeText(str137, null, true, flow138);
        makeText138.maxWidthWanted = maxWidthWanted95;
        makeText138.onResize();
        var str138: String = (!hasAchievement70 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatCollectorNodamage));
        var makeText139: Text = Assets.makeText(str138, Text.COLORS.get("ST"), false, flow138);
        makeText139.maxWidthWanted = maxWidthWanted95;
        makeText139.onResize();
        if (!hasAchievement70) {
            flow138.alpha = 0.5;
        }
        }
        {
        var fightBeatQueen: EAchievement = EAchievement.FIGHT_BEAT_QUEEN;
        var hasAchievement71: Bool = Achievements.hasAchievement(fightBeatQueen);
        var flow139: h2d.Flow = new h2d.Flow(this.fContent);
        flow139.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow139.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile70: h2d.Tile;
        switch (fightBeatQueen) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile70 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement71 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile70 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement71 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile70 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement71 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile70 = Assets.achievements.getTile((hasAchievement71 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement71 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile70 = Assets.achievements.getTile(Std.string(fightBeatQueen) + (hasAchievement71 ? "" : "Off"));
        }
        var bitmap70: h2d.Bitmap = new h2d.Bitmap(tile70, flow139);
        var scaleX70: Float = this.get_pixelScale() * 0.5;
        bitmap70.scaleX = scaleX70;
        bitmap70.scaleY = scaleX70;
        var flow140: h2d.Flow = new h2d.Flow(flow139);
        flow140.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow140.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow140.set_isVertical(true);
        var maxWidthWanted44 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap70.tile.width * bitmap70.scaleX - flow139.horizontalSpacing);
        var str139: String = (!hasAchievement71 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatQueen));
        var makeText140: Text = Assets.makeText(str139, null, true, flow140);
        makeText140.maxWidthWanted = maxWidthWanted44;
        makeText140.onResize();
        var str140: String = (!hasAchievement71 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatQueen));
        var makeText141: Text = Assets.makeText(str140, Text.COLORS.get("ST"), false, flow140);
        makeText141.maxWidthWanted = maxWidthWanted44;
        makeText141.onResize();
        if (!hasAchievement71) {
            flow140.alpha = 0.5;
        }
        }
        {
        var fightBeatQueenNodamage: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_NODAMAGE;
        var hasAchievement72: Bool = Achievements.hasAchievement(fightBeatQueenNodamage);
        var flow141: h2d.Flow = new h2d.Flow(this.fContent);
        flow141.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow141.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile71: h2d.Tile;
        switch (fightBeatQueenNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile71 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement72 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile71 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement72 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile71 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement72 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile71 = Assets.achievements.getTile((hasAchievement72 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement72 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile71 = Assets.achievements.getTile(Std.string(fightBeatQueenNodamage) + (hasAchievement72 ? "" : "Off"));
        }
        var bitmap71: h2d.Bitmap = new h2d.Bitmap(tile71, flow141);
        var scaleX71: Float = this.get_pixelScale() * 0.5;
        bitmap71.scaleX = scaleX71;
        bitmap71.scaleY = scaleX71;
        var flow142: h2d.Flow = new h2d.Flow(flow141);
        flow142.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow142.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow142.set_isVertical(true);
        var maxWidthWanted96 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap71.tile.width * bitmap71.scaleX - flow141.horizontalSpacing);
        var str141: String = (!hasAchievement72 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatQueenNodamage));
        var makeText142: Text = Assets.makeText(str141, null, true, flow142);
        makeText142.maxWidthWanted = maxWidthWanted96;
        makeText142.onResize();
        var str142: String = (!hasAchievement72 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatQueenNodamage));
        var makeText143: Text = Assets.makeText(str142, Text.COLORS.get("ST"), false, flow142);
        makeText143.maxWidthWanted = maxWidthWanted96;
        makeText143.onResize();
        if (!hasAchievement72) {
            flow142.alpha = 0.5;
        }
        }
        {
        var fightBeatQueenFall: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_FALL;
        var hasAchievement73: Bool = Achievements.hasAchievement(fightBeatQueenFall);
        var flow143: h2d.Flow = new h2d.Flow(this.fContent);
        flow143.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow143.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile72: h2d.Tile;
        switch (fightBeatQueenFall) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile72 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement73 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile72 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement73 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile72 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement73 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile72 = Assets.achievements.getTile((hasAchievement73 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement73 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile72 = Assets.achievements.getTile(Std.string(fightBeatQueenFall) + (hasAchievement73 ? "" : "Off"));
        }
        var bitmap72: h2d.Bitmap = new h2d.Bitmap(tile72, flow143);
        var scaleX72: Float = this.get_pixelScale() * 0.5;
        bitmap72.scaleX = scaleX72;
        bitmap72.scaleY = scaleX72;
        var flow144: h2d.Flow = new h2d.Flow(flow143);
        flow144.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow144.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow144.set_isVertical(true);
        var maxWidthWanted45 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap72.tile.width * bitmap72.scaleX - flow143.horizontalSpacing);
        var str143: String = (!hasAchievement73 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatQueenFall));
        var makeText144: Text = Assets.makeText(str143, null, true, flow144);
        makeText144.maxWidthWanted = maxWidthWanted45;
        makeText144.onResize();
        var str144: String = (!hasAchievement73 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatQueenFall));
        var makeText145: Text = Assets.makeText(str144, Text.COLORS.get("ST"), false, flow144);
        makeText145.maxWidthWanted = maxWidthWanted45;
        makeText145.onResize();
        if (!hasAchievement73) {
            flow144.alpha = 0.5;
        }
        }
        {
        var fightBeatQueenCards: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_CARDS;
        var hasAchievement74: Bool = Achievements.hasAchievement(fightBeatQueenCards);
        var flow145: h2d.Flow = new h2d.Flow(this.fContent);
        flow145.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow145.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile73: h2d.Tile;
        switch (fightBeatQueenCards) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile73 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement74 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile73 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement74 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile73 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement74 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile73 = Assets.achievements.getTile((hasAchievement74 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement74 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile73 = Assets.achievements.getTile(Std.string(fightBeatQueenCards) + (hasAchievement74 ? "" : "Off"));
        }
        var bitmap73: h2d.Bitmap = new h2d.Bitmap(tile73, flow145);
        var scaleX73: Float = this.get_pixelScale() * 0.5;
        bitmap73.scaleX = scaleX73;
        bitmap73.scaleY = scaleX73;
        var flow146: h2d.Flow = new h2d.Flow(flow145);
        flow146.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow146.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow146.set_isVertical(true);
        var maxWidthWanted46 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap73.tile.width * bitmap73.scaleX - flow145.horizontalSpacing);
        var str145: String = (!hasAchievement74 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatQueenCards));
        var makeText146: Text = Assets.makeText(str145, null, true, flow146);
        makeText146.maxWidthWanted = maxWidthWanted46;
        makeText146.onResize();
        var str146: String = (!hasAchievement74 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatQueenCards));
        var makeText147: Text = Assets.makeText(str146, Text.COLORS.get("ST"), false, flow146);
        makeText147.maxWidthWanted = maxWidthWanted46;
        makeText147.onResize();
        if (!hasAchievement74) {
            flow146.alpha = 0.5;
        }
        }
        {
        var fightBeatQueenCostume: EAchievement = EAchievement.FIGHT_BEAT_QUEEN_COSTUME;
        var hasAchievement75: Bool = Achievements.hasAchievement(fightBeatQueenCostume);
        var flow147: h2d.Flow = new h2d.Flow(this.fContent);
        flow147.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow147.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile74: h2d.Tile;
        switch (fightBeatQueenCostume) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile74 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement75 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile74 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement75 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile74 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement75 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile74 = Assets.achievements.getTile((hasAchievement75 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement75 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile74 = Assets.achievements.getTile(Std.string(fightBeatQueenCostume) + (hasAchievement75 ? "" : "Off"));
        }
        var bitmap74: h2d.Bitmap = new h2d.Bitmap(tile74, flow147);
        var scaleX74: Float = this.get_pixelScale() * 0.5;
        bitmap74.scaleX = scaleX74;
        bitmap74.scaleY = scaleX74;
        var flow148: h2d.Flow = new h2d.Flow(flow147);
        flow148.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow148.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow148.set_isVertical(true);
        var maxWidthWanted97 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap74.tile.width * bitmap74.scaleX - flow147.horizontalSpacing);
        var str147: String = (!hasAchievement75 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatQueenCostume));
        var makeText148: Text = Assets.makeText(str147, null, true, flow148);
        makeText148.maxWidthWanted = maxWidthWanted97;
        makeText148.onResize();
        var str148: String = (!hasAchievement75 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatQueenCostume));
        var makeText149: Text = Assets.makeText(str148, Text.COLORS.get("ST"), false, flow148);
        makeText149.maxWidthWanted = maxWidthWanted97;
        makeText149.onResize();
        if (!hasAchievement75) {
            flow148.alpha = 0.5;
        }
        }
        {
        var fightBeatAmazons: EAchievement = EAchievement.FIGHT_BEAT_AMAZONS;
        var hasAchievement76: Bool = Achievements.hasAchievement(fightBeatAmazons);
        var flow149: h2d.Flow = new h2d.Flow(this.fContent);
        flow149.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow149.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile75: h2d.Tile;
        switch (fightBeatAmazons) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile75 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement76 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile75 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement76 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile75 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement76 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile75 = Assets.achievements.getTile((hasAchievement76 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement76 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile75 = Assets.achievements.getTile(Std.string(fightBeatAmazons) + (hasAchievement76 ? "" : "Off"));
        }
        var bitmap75: h2d.Bitmap = new h2d.Bitmap(tile75, flow149);
        var scaleX75: Float = this.get_pixelScale() * 0.5;
        bitmap75.scaleX = scaleX75;
        bitmap75.scaleY = scaleX75;
        var flow150: h2d.Flow = new h2d.Flow(flow149);
        flow150.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow150.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow150.set_isVertical(true);
        var maxWidthWanted47 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap75.tile.width * bitmap75.scaleX - flow149.horizontalSpacing);
        var str149: String = (!hasAchievement76 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatAmazons));
        var makeText150: Text = Assets.makeText(str149, null, true, flow150);
        makeText150.maxWidthWanted = maxWidthWanted47;
        makeText150.onResize();
        var str150: String = (!hasAchievement76 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatAmazons));
        var makeText151: Text = Assets.makeText(str150, Text.COLORS.get("ST"), false, flow150);
        makeText151.maxWidthWanted = maxWidthWanted47;
        makeText151.onResize();
        if (!hasAchievement76) {
            flow150.alpha = 0.5;
        }
        }
        {
        var fightBeatAmazonsNodamage: EAchievement = EAchievement.FIGHT_BEAT_AMAZONS_NODAMAGE;
        var hasAchievement77: Bool = Achievements.hasAchievement(fightBeatAmazonsNodamage);
        var flow151: h2d.Flow = new h2d.Flow(this.fContent);
        flow151.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow151.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile76: h2d.Tile;
        switch (fightBeatAmazonsNodamage) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile76 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement77 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile76 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement77 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile76 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement77 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile76 = Assets.achievements.getTile((hasAchievement77 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement77 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile76 = Assets.achievements.getTile(Std.string(fightBeatAmazonsNodamage) + (hasAchievement77 ? "" : "Off"));
        }
        var bitmap76: h2d.Bitmap = new h2d.Bitmap(tile76, flow151);
        var scaleX76: Float = this.get_pixelScale() * 0.5;
        bitmap76.scaleX = scaleX76;
        bitmap76.scaleY = scaleX76;
        var flow152: h2d.Flow = new h2d.Flow(flow151);
        flow152.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow152.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow152.set_isVertical(true);
        var maxWidthWanted98 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap76.tile.width * bitmap76.scaleX - flow151.horizontalSpacing);
        var str151: String = (!hasAchievement77 ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeatAmazonsNodamage));
        var makeText152: Text = Assets.makeText(str151, null, true, flow152);
        makeText152.maxWidthWanted = maxWidthWanted98;
        makeText152.onResize();
        var str152: String = (!hasAchievement77 ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeatAmazonsNodamage));
        var makeText153: Text = Assets.makeText(str152, Text.COLORS.get("ST"), false, flow152);
        makeText153.maxWidthWanted = maxWidthWanted98;
        makeText153.onResize();
        if (!hasAchievement77) {
            flow152.alpha = 0.5;
        }
        }
        {
        var fightBeat100Elites: EAchievement = EAchievement.FIGHT_BEAT_100_ELITES;
        var hasAchievement78: Bool = Achievements.hasAchievement(fightBeat100Elites);
        var flow153: h2d.Flow = new h2d.Flow(this.fContent);
        flow153.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow153.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile77: h2d.Tile;
        switch (fightBeat100Elites) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile77 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement78 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile77 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement78 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile77 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement78 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile77 = Assets.achievements.getTile((hasAchievement78 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement78 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile77 = Assets.achievements.getTile(Std.string(fightBeat100Elites) + (hasAchievement78 ? "" : "Off"));
        }
        var bitmap77: h2d.Bitmap = new h2d.Bitmap(tile77, flow153);
        var scaleX77: Float = this.get_pixelScale() * 0.5;
        bitmap77.scaleX = scaleX77;
        bitmap77.scaleY = scaleX77;
        var flow154: h2d.Flow = new h2d.Flow(flow153);
        flow154.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow154.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow154.set_isVertical(true);
        var maxWidthWanted49 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap77.tile.width * bitmap77.scaleX - flow153.horizontalSpacing);
        var str153: String = (!hasAchievement78 && false ? Lang.t.get("???", null) : Lang.getAchievementName(fightBeat100Elites));
        var makeText154: Text = Assets.makeText(str153, null, true, flow154);
        makeText154.maxWidthWanted = maxWidthWanted49;
        makeText154.onResize();
        var str154: String = (!hasAchievement78 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(fightBeat100Elites));
        var makeText155: Text = Assets.makeText(str154, Text.COLORS.get("ST"), false, flow154);
        makeText155.maxWidthWanted = maxWidthWanted49;
        makeText155.onResize();
        if (!hasAchievement78) {
            flow154.alpha = 0.5;
        }
        }
        {
        var zzSmooth22: Null<Bool> = null;
        var fContent4: h2d.Object = this.fContent;
        var hSprite3: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent4 != null) {
            fContent4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth22 != null) {
            hSprite3.smooth = zzSmooth22;
        }
        hSprite3.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale3: Float = this.get_pixelScale();
        hSprite3.scaleY = pixelScale3;
        var rpGuiKey3 = "co_alphaLine";
        var v04: Null<Float> = (cast Data.gui.byId.get(rpGuiKey3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey3;
        }
        hSprite3.alpha = cast(v04, Float);
        }
        {
        var equipUnlock10Weapons: EAchievement = EAchievement.EQUIP_UNLOCK_10_WEAPONS;
        var hasAchievement79: Bool = Achievements.hasAchievement(equipUnlock10Weapons);
        var flow155: h2d.Flow = new h2d.Flow(this.fContent);
        flow155.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow155.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile78: h2d.Tile;
        switch (equipUnlock10Weapons) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile78 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement79 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile78 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement79 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile78 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement79 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile78 = Assets.achievements.getTile((hasAchievement79 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement79 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile78 = Assets.achievements.getTile(Std.string(equipUnlock10Weapons) + (hasAchievement79 ? "" : "Off"));
        }
        var bitmap78: h2d.Bitmap = new h2d.Bitmap(tile78, flow155);
        var scaleX78: Float = this.get_pixelScale() * 0.5;
        bitmap78.scaleX = scaleX78;
        bitmap78.scaleY = scaleX78;
        var flow156: h2d.Flow = new h2d.Flow(flow155);
        flow156.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow156.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow156.set_isVertical(true);
        var maxWidthWanted50 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap78.tile.width * bitmap78.scaleX - flow155.horizontalSpacing);
        var str155: String = (!hasAchievement79 && false ? Lang.t.get("???", null) : Lang.getAchievementName(equipUnlock10Weapons));
        var makeText156: Text = Assets.makeText(str155, null, true, flow156);
        makeText156.maxWidthWanted = maxWidthWanted50;
        makeText156.onResize();
        var str156: String = (!hasAchievement79 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(equipUnlock10Weapons));
        var makeText157: Text = Assets.makeText(str156, Text.COLORS.get("ST"), false, flow156);
        makeText157.maxWidthWanted = maxWidthWanted50;
        makeText157.onResize();
        if (!hasAchievement79) {
            flow156.alpha = 0.5;
        }
        }
        {
        var equipUnlock10Actives: EAchievement = EAchievement.EQUIP_UNLOCK_10_ACTIVES;
        var hasAchievement80: Bool = Achievements.hasAchievement(equipUnlock10Actives);
        var flow157: h2d.Flow = new h2d.Flow(this.fContent);
        flow157.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow157.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile79: h2d.Tile;
        switch (equipUnlock10Actives) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile79 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement80 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile79 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement80 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile79 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement80 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile79 = Assets.achievements.getTile((hasAchievement80 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement80 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile79 = Assets.achievements.getTile(Std.string(equipUnlock10Actives) + (hasAchievement80 ? "" : "Off"));
        }
        var bitmap79: h2d.Bitmap = new h2d.Bitmap(tile79, flow157);
        var scaleX79: Float = this.get_pixelScale() * 0.5;
        bitmap79.scaleX = scaleX79;
        bitmap79.scaleY = scaleX79;
        var flow158: h2d.Flow = new h2d.Flow(flow157);
        flow158.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow158.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow158.set_isVertical(true);
        var maxWidthWanted99 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap79.tile.width * bitmap79.scaleX - flow157.horizontalSpacing);
        var str157: String = (!hasAchievement80 && false ? Lang.t.get("???", null) : Lang.getAchievementName(equipUnlock10Actives));
        var makeText158: Text = Assets.makeText(str157, null, true, flow158);
        makeText158.maxWidthWanted = maxWidthWanted99;
        makeText158.onResize();
        var str158: String = (!hasAchievement80 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(equipUnlock10Actives));
        var makeText159: Text = Assets.makeText(str158, Text.COLORS.get("ST"), false, flow158);
        makeText159.maxWidthWanted = maxWidthWanted99;
        makeText159.onResize();
        if (!hasAchievement80) {
            flow158.alpha = 0.5;
        }
        }
        {
        var equipEndgameYolo: EAchievement = EAchievement.EQUIP_ENDGAME_YOLO;
        var hasAchievement81: Bool = Achievements.hasAchievement(equipEndgameYolo);
        var flow159: h2d.Flow = new h2d.Flow(this.fContent);
        flow159.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow159.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile80: h2d.Tile;
        switch (equipEndgameYolo) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile80 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement81 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile80 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement81 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile80 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement81 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile80 = Assets.achievements.getTile((hasAchievement81 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement81 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile80 = Assets.achievements.getTile(Std.string(equipEndgameYolo) + (hasAchievement81 ? "" : "Off"));
        }
        var bitmap80: h2d.Bitmap = new h2d.Bitmap(tile80, flow159);
        var scaleX80: Float = this.get_pixelScale() * 0.5;
        bitmap80.scaleX = scaleX80;
        bitmap80.scaleY = scaleX80;
        var flow160: h2d.Flow = new h2d.Flow(flow159);
        flow160.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow160.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow160.set_isVertical(true);
        var maxWidthWanted52 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap80.tile.width * bitmap80.scaleX - flow159.horizontalSpacing);
        var str159: String = (!hasAchievement81 ? Lang.t.get("???", null) : Lang.getAchievementName(equipEndgameYolo));
        var makeText160: Text = Assets.makeText(str159, null, true, flow160);
        makeText160.maxWidthWanted = maxWidthWanted52;
        makeText160.onResize();
        var str160: String = (!hasAchievement81 ? Lang.t.get("???", null) : Lang.getAchievementDesc(equipEndgameYolo));
        var makeText161: Text = Assets.makeText(str160, Text.COLORS.get("ST"), false, flow160);
        makeText161.maxWidthWanted = maxWidthWanted52;
        makeText161.onResize();
        if (!hasAchievement81) {
            flow160.alpha = 0.5;
        }
        }
        {
        var equipEndgameCursedsword: EAchievement = EAchievement.EQUIP_ENDGAME_CURSEDSWORD;
        var hasAchievement82: Bool = Achievements.hasAchievement(equipEndgameCursedsword);
        var flow161: h2d.Flow = new h2d.Flow(this.fContent);
        flow161.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow161.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile81: h2d.Tile;
        switch (equipEndgameCursedsword) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile81 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement82 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile81 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement82 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile81 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement82 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile81 = Assets.achievements.getTile((hasAchievement82 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement82 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile81 = Assets.achievements.getTile(Std.string(equipEndgameCursedsword) + (hasAchievement82 ? "" : "Off"));
        }
        var bitmap81: h2d.Bitmap = new h2d.Bitmap(tile81, flow161);
        var scaleX81: Float = this.get_pixelScale() * 0.5;
        bitmap81.scaleX = scaleX81;
        bitmap81.scaleY = scaleX81;
        var flow162: h2d.Flow = new h2d.Flow(flow161);
        flow162.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow162.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow162.set_isVertical(true);
        var maxWidthWanted100 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap81.tile.width * bitmap81.scaleX - flow161.horizontalSpacing);
        var str161: String = (!hasAchievement82 ? Lang.t.get("???", null) : Lang.getAchievementName(equipEndgameCursedsword));
        var makeText162: Text = Assets.makeText(str161, null, true, flow162);
        makeText162.maxWidthWanted = maxWidthWanted100;
        makeText162.onResize();
        var str162: String = (!hasAchievement82 ? Lang.t.get("???", null) : Lang.getAchievementDesc(equipEndgameCursedsword));
        var makeText163: Text = Assets.makeText(str162, Text.COLORS.get("ST"), false, flow162);
        makeText163.maxWidthWanted = maxWidthWanted100;
        makeText163.onResize();
        if (!hasAchievement82) {
            flow162.alpha = 0.5;
        }
        }
        {
        var exploFirstTimeddoor: EAchievement = EAchievement.EXPLO_FIRST_TIMEDDOOR;
        var hasAchievement83: Bool = Achievements.hasAchievement(exploFirstTimeddoor);
        var flow163: h2d.Flow = new h2d.Flow(this.fContent);
        flow163.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow163.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile82: h2d.Tile;
        switch (exploFirstTimeddoor) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile82 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement83 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile82 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement83 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile82 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement83 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile82 = Assets.achievements.getTile((hasAchievement83 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement83 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile82 = Assets.achievements.getTile(Std.string(exploFirstTimeddoor) + (hasAchievement83 ? "" : "Off"));
        }
        var bitmap82: h2d.Bitmap = new h2d.Bitmap(tile82, flow163);
        var scaleX82: Float = this.get_pixelScale() * 0.5;
        bitmap82.scaleX = scaleX82;
        bitmap82.scaleY = scaleX82;
        var flow164: h2d.Flow = new h2d.Flow(flow163);
        flow164.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow164.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow164.set_isVertical(true);
        var maxWidthWanted54 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap82.tile.width * bitmap82.scaleX - flow163.horizontalSpacing);
        var str163: String = (!hasAchievement83 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploFirstTimeddoor));
        var makeText164: Text = Assets.makeText(str163, null, true, flow164);
        makeText164.maxWidthWanted = maxWidthWanted54;
        makeText164.onResize();
        var str164: String = (!hasAchievement83 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploFirstTimeddoor));
        var makeText165: Text = Assets.makeText(str164, Text.COLORS.get("ST"), false, flow164);
        makeText165.maxWidthWanted = maxWidthWanted54;
        makeText165.onResize();
        if (!hasAchievement83) {
            flow164.alpha = 0.5;
        }
        }
        {
        var exploFirstRiftchallenge: EAchievement = EAchievement.EXPLO_FIRST_RIFTCHALLENGE;
        var hasAchievement84: Bool = Achievements.hasAchievement(exploFirstRiftchallenge);
        var flow165: h2d.Flow = new h2d.Flow(this.fContent);
        flow165.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow165.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile83: h2d.Tile;
        switch (exploFirstRiftchallenge) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile83 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement84 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile83 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement84 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile83 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement84 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile83 = Assets.achievements.getTile((hasAchievement84 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement84 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile83 = Assets.achievements.getTile(Std.string(exploFirstRiftchallenge) + (hasAchievement84 ? "" : "Off"));
        }
        var bitmap83: h2d.Bitmap = new h2d.Bitmap(tile83, flow165);
        var scaleX83: Float = this.get_pixelScale() * 0.5;
        bitmap83.scaleX = scaleX83;
        bitmap83.scaleY = scaleX83;
        var flow166: h2d.Flow = new h2d.Flow(flow165);
        flow166.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow166.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow166.set_isVertical(true);
        var maxWidthWanted101 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap83.tile.width * bitmap83.scaleX - flow165.horizontalSpacing);
        var str165: String = (!hasAchievement84 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploFirstRiftchallenge));
        var makeText166: Text = Assets.makeText(str165, null, true, flow166);
        makeText166.maxWidthWanted = maxWidthWanted101;
        makeText166.onResize();
        var str166: String = (!hasAchievement84 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploFirstRiftchallenge));
        var makeText167: Text = Assets.makeText(str166, Text.COLORS.get("ST"), false, flow166);
        makeText167.maxWidthWanted = maxWidthWanted101;
        makeText167.onResize();
        if (!hasAchievement84) {
            flow166.alpha = 0.5;
        }
        }
        {
        var exploFirstSecretzone: EAchievement = EAchievement.EXPLO_FIRST_SECRETZONE;
        var hasAchievement85: Bool = Achievements.hasAchievement(exploFirstSecretzone);
        var flow167: h2d.Flow = new h2d.Flow(this.fContent);
        flow167.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow167.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile84: h2d.Tile;
        switch (exploFirstSecretzone) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile84 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement85 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile84 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement85 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile84 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement85 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile84 = Assets.achievements.getTile((hasAchievement85 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement85 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile84 = Assets.achievements.getTile(Std.string(exploFirstSecretzone) + (hasAchievement85 ? "" : "Off"));
        }
        var bitmap84: h2d.Bitmap = new h2d.Bitmap(tile84, flow167);
        var scaleX84: Float = this.get_pixelScale() * 0.5;
        bitmap84.scaleX = scaleX84;
        bitmap84.scaleY = scaleX84;
        var flow168: h2d.Flow = new h2d.Flow(flow167);
        flow168.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow168.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow168.set_isVertical(true);
        var maxWidthWanted55 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap84.tile.width * bitmap84.scaleX - flow167.horizontalSpacing);
        var str167: String = (!hasAchievement85 && false ? Lang.t.get("???", null) : Lang.getAchievementName(exploFirstSecretzone));
        var makeText168: Text = Assets.makeText(str167, null, true, flow168);
        makeText168.maxWidthWanted = maxWidthWanted55;
        makeText168.onResize();
        var str168: String = (!hasAchievement85 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploFirstSecretzone));
        var makeText169: Text = Assets.makeText(str168, Text.COLORS.get("ST"), false, flow168);
        makeText169.maxWidthWanted = maxWidthWanted55;
        makeText169.onResize();
        if (!hasAchievement85) {
            flow168.alpha = 0.5;
        }
        }
        {
        var exploGetbossruneFirst: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_FIRST;
        var hasAchievement86: Bool = Achievements.hasAchievement(exploGetbossruneFirst);
        var flow169: h2d.Flow = new h2d.Flow(this.fContent);
        flow169.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow169.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile85: h2d.Tile;
        switch (exploGetbossruneFirst) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile85 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement86 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile85 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement86 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile85 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement86 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile85 = Assets.achievements.getTile((hasAchievement86 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement86 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile85 = Assets.achievements.getTile(Std.string(exploGetbossruneFirst) + (hasAchievement86 ? "" : "Off"));
        }
        var bitmap85: h2d.Bitmap = new h2d.Bitmap(tile85, flow169);
        var scaleX85: Float = this.get_pixelScale() * 0.5;
        bitmap85.scaleX = scaleX85;
        bitmap85.scaleY = scaleX85;
        var flow170: h2d.Flow = new h2d.Flow(flow169);
        flow170.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow170.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow170.set_isVertical(true);
        var maxWidthWanted57 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap85.tile.width * bitmap85.scaleX - flow169.horizontalSpacing);
        var str169: String = (!hasAchievement86 ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetbossruneFirst));
        var makeText170: Text = Assets.makeText(str169, null, true, flow170);
        makeText170.maxWidthWanted = maxWidthWanted57;
        makeText170.onResize();
        var str170: String = (!hasAchievement86 ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetbossruneFirst));
        var makeText171: Text = Assets.makeText(str170, Text.COLORS.get("ST"), false, flow170);
        makeText171.maxWidthWanted = maxWidthWanted57;
        makeText171.onResize();
        if (!hasAchievement86) {
            flow170.alpha = 0.5;
        }
        }
        {
        var exploGetbossruneSecond: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_SECOND;
        var hasAchievement87: Bool = Achievements.hasAchievement(exploGetbossruneSecond);
        var flow171: h2d.Flow = new h2d.Flow(this.fContent);
        flow171.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow171.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile86: h2d.Tile;
        switch (exploGetbossruneSecond) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile86 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement87 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile86 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement87 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile86 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement87 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile86 = Assets.achievements.getTile((hasAchievement87 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement87 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile86 = Assets.achievements.getTile(Std.string(exploGetbossruneSecond) + (hasAchievement87 ? "" : "Off"));
        }
        var bitmap86: h2d.Bitmap = new h2d.Bitmap(tile86, flow171);
        var scaleX86: Float = this.get_pixelScale() * 0.5;
        bitmap86.scaleX = scaleX86;
        bitmap86.scaleY = scaleX86;
        var flow172: h2d.Flow = new h2d.Flow(flow171);
        flow172.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow172.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow172.set_isVertical(true);
        var maxWidthWanted102 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap86.tile.width * bitmap86.scaleX - flow171.horizontalSpacing);
        var str171: String = (!hasAchievement87 ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetbossruneSecond));
        var makeText172: Text = Assets.makeText(str171, null, true, flow172);
        makeText172.maxWidthWanted = maxWidthWanted102;
        makeText172.onResize();
        var str172: String = (!hasAchievement87 ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetbossruneSecond));
        var makeText173: Text = Assets.makeText(str172, Text.COLORS.get("ST"), false, flow172);
        makeText173.maxWidthWanted = maxWidthWanted102;
        makeText173.onResize();
        if (!hasAchievement87) {
            flow172.alpha = 0.5;
        }
        }
        {
        var exploGetbossruneThird: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_THIRD;
        var hasAchievement88: Bool = Achievements.hasAchievement(exploGetbossruneThird);
        var flow173: h2d.Flow = new h2d.Flow(this.fContent);
        flow173.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow173.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile87: h2d.Tile;
        switch (exploGetbossruneThird) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile87 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement88 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile87 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement88 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile87 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement88 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile87 = Assets.achievements.getTile((hasAchievement88 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement88 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile87 = Assets.achievements.getTile(Std.string(exploGetbossruneThird) + (hasAchievement88 ? "" : "Off"));
        }
        var bitmap87: h2d.Bitmap = new h2d.Bitmap(tile87, flow173);
        var scaleX87: Float = this.get_pixelScale() * 0.5;
        bitmap87.scaleX = scaleX87;
        bitmap87.scaleY = scaleX87;
        var flow174: h2d.Flow = new h2d.Flow(flow173);
        flow174.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow174.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow174.set_isVertical(true);
        var maxWidthWanted103 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap87.tile.width * bitmap87.scaleX - flow173.horizontalSpacing);
        var str173: String = (!hasAchievement88 ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetbossruneThird));
        var makeText174: Text = Assets.makeText(str173, null, true, flow174);
        makeText174.maxWidthWanted = maxWidthWanted103;
        makeText174.onResize();
        var str174: String = (!hasAchievement88 ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetbossruneThird));
        var makeText175: Text = Assets.makeText(str174, Text.COLORS.get("ST"), false, flow174);
        makeText175.maxWidthWanted = maxWidthWanted103;
        makeText175.onResize();
        if (!hasAchievement88) {
            flow174.alpha = 0.5;
        }
        }
        {
        var exploGetbossruneFourth: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_FOURTH;
        var hasAchievement89: Bool = Achievements.hasAchievement(exploGetbossruneFourth);
        var flow175: h2d.Flow = new h2d.Flow(this.fContent);
        flow175.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow175.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile88: h2d.Tile;
        switch (exploGetbossruneFourth) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile88 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement89 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile88 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement89 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile88 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement89 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile88 = Assets.achievements.getTile((hasAchievement89 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement89 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile88 = Assets.achievements.getTile(Std.string(exploGetbossruneFourth) + (hasAchievement89 ? "" : "Off"));
        }
        var bitmap88: h2d.Bitmap = new h2d.Bitmap(tile88, flow175);
        var scaleX88: Float = this.get_pixelScale() * 0.5;
        bitmap88.scaleX = scaleX88;
        bitmap88.scaleY = scaleX88;
        var flow176: h2d.Flow = new h2d.Flow(flow175);
        flow176.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow176.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow176.set_isVertical(true);
        var maxWidthWanted59 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap88.tile.width * bitmap88.scaleX - flow175.horizontalSpacing);
        var str175: String = (!hasAchievement89 ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetbossruneFourth));
        var makeText176: Text = Assets.makeText(str175, null, true, flow176);
        makeText176.maxWidthWanted = maxWidthWanted59;
        makeText176.onResize();
        var str176: String = (!hasAchievement89 ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetbossruneFourth));
        var makeText177: Text = Assets.makeText(str176, Text.COLORS.get("ST"), false, flow176);
        makeText177.maxWidthWanted = maxWidthWanted59;
        makeText177.onResize();
        if (!hasAchievement89) {
            flow176.alpha = 0.5;
        }
        }
        {
        var exploGetbossruneFifth: EAchievement = EAchievement.EXPLO_GETBOSSRUNE_FIFTH;
        var hasAchievement90: Bool = Achievements.hasAchievement(exploGetbossruneFifth);
        var flow177: h2d.Flow = new h2d.Flow(this.fContent);
        flow177.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow177.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile89: h2d.Tile;
        switch (exploGetbossruneFifth) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile89 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement90 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile89 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement90 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile89 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement90 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile89 = Assets.achievements.getTile((hasAchievement90 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement90 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile89 = Assets.achievements.getTile(Std.string(exploGetbossruneFifth) + (hasAchievement90 ? "" : "Off"));
        }
        var bitmap89: h2d.Bitmap = new h2d.Bitmap(tile89, flow177);
        var scaleX89: Float = this.get_pixelScale() * 0.5;
        bitmap89.scaleX = scaleX89;
        bitmap89.scaleY = scaleX89;
        var flow178: h2d.Flow = new h2d.Flow(flow177);
        flow178.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow178.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow178.set_isVertical(true);
        var maxWidthWanted104 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap89.tile.width * bitmap89.scaleX - flow177.horizontalSpacing);
        var str177: String = (!hasAchievement90 ? Lang.t.get("???", null) : Lang.getAchievementName(exploGetbossruneFifth));
        var makeText178: Text = Assets.makeText(str177, null, true, flow178);
        makeText178.maxWidthWanted = maxWidthWanted104;
        makeText178.onResize();
        var str178: String = (!hasAchievement90 ? Lang.t.get("???", null) : Lang.getAchievementDesc(exploGetbossruneFifth));
        var makeText179: Text = Assets.makeText(str178, Text.COLORS.get("ST"), false, flow178);
        makeText179.maxWidthWanted = maxWidthWanted104;
        makeText179.onResize();
        if (!hasAchievement90) {
            flow178.alpha = 0.5;
        }
        }
        {
        var zzSmooth23: Null<Bool> = null;
        var fContent5: h2d.Object = this.fContent;
        var hSprite4: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent5 != null) {
            fContent5.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth23 != null) {
            hSprite4.smooth = zzSmooth23;
        }
        hSprite4.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale4: Float = this.get_pixelScale();
        hSprite4.scaleY = pixelScale4;
        var rpGuiKey4 = "co_alphaLine";
        var v05: Null<Float> = (cast Data.gui.byId.get(rpGuiKey4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey4;
        }
        hSprite4.alpha = cast(v05, Float);
        }
        {
        var featEndgameBossrune: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_1;
        var hasAchievement91: Bool = Achievements.hasAchievement(featEndgameBossrune);
        var flow179: h2d.Flow = new h2d.Flow(this.fContent);
        flow179.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow179.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile90: h2d.Tile;
        switch (featEndgameBossrune) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile90 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement91 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile90 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement91 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile90 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement91 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile90 = Assets.achievements.getTile((hasAchievement91 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement91 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile90 = Assets.achievements.getTile(Std.string(featEndgameBossrune) + (hasAchievement91 ? "" : "Off"));
        }
        var bitmap90: h2d.Bitmap = new h2d.Bitmap(tile90, flow179);
        var scaleX90: Float = this.get_pixelScale() * 0.5;
        bitmap90.scaleX = scaleX90;
        bitmap90.scaleY = scaleX90;
        var flow180: h2d.Flow = new h2d.Flow(flow179);
        flow180.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow180.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow180.set_isVertical(true);
        var maxWidthWanted60 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap90.tile.width * bitmap90.scaleX - flow179.horizontalSpacing);
        var str179: String = (!hasAchievement91 ? Lang.t.get("???", null) : Lang.getAchievementName(featEndgameBossrune));
        var makeText180: Text = Assets.makeText(str179, null, true, flow180);
        makeText180.maxWidthWanted = maxWidthWanted60;
        makeText180.onResize();
        var str180: String = (!hasAchievement91 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featEndgameBossrune));
        var makeText181: Text = Assets.makeText(str180, Text.COLORS.get("ST"), false, flow180);
        makeText181.maxWidthWanted = maxWidthWanted60;
        makeText181.onResize();
        if (!hasAchievement91) {
            flow180.alpha = 0.5;
        }
        }
        {
        var featEndgameBossrune2: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_2;
        var hasAchievement92: Bool = Achievements.hasAchievement(featEndgameBossrune2);
        var flow181: h2d.Flow = new h2d.Flow(this.fContent);
        flow181.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow181.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile91: h2d.Tile;
        switch (featEndgameBossrune2) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile91 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement92 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile91 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement92 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile91 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement92 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile91 = Assets.achievements.getTile((hasAchievement92 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement92 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile91 = Assets.achievements.getTile(Std.string(featEndgameBossrune2) + (hasAchievement92 ? "" : "Off"));
        }
        var bitmap91: h2d.Bitmap = new h2d.Bitmap(tile91, flow181);
        var scaleX91: Float = this.get_pixelScale() * 0.5;
        bitmap91.scaleX = scaleX91;
        bitmap91.scaleY = scaleX91;
        var flow182: h2d.Flow = new h2d.Flow(flow181);
        flow182.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow182.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow182.set_isVertical(true);
        var maxWidthWanted105 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap91.tile.width * bitmap91.scaleX - flow181.horizontalSpacing);
        var str181: String = (!hasAchievement92 ? Lang.t.get("???", null) : Lang.getAchievementName(featEndgameBossrune2));
        var makeText182: Text = Assets.makeText(str181, null, true, flow182);
        makeText182.maxWidthWanted = maxWidthWanted105;
        makeText182.onResize();
        var str182: String = (!hasAchievement92 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featEndgameBossrune2));
        var makeText183: Text = Assets.makeText(str182, Text.COLORS.get("ST"), false, flow182);
        makeText183.maxWidthWanted = maxWidthWanted105;
        makeText183.onResize();
        if (!hasAchievement92) {
            flow182.alpha = 0.5;
        }
        }
        {
        var featEndgameBossrune3: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_3;
        var hasAchievement93: Bool = Achievements.hasAchievement(featEndgameBossrune3);
        var flow183: h2d.Flow = new h2d.Flow(this.fContent);
        flow183.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow183.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile92: h2d.Tile;
        switch (featEndgameBossrune3) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile92 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement93 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile92 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement93 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile92 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement93 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile92 = Assets.achievements.getTile((hasAchievement93 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement93 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile92 = Assets.achievements.getTile(Std.string(featEndgameBossrune3) + (hasAchievement93 ? "" : "Off"));
        }
        var bitmap92: h2d.Bitmap = new h2d.Bitmap(tile92, flow183);
        var scaleX92: Float = this.get_pixelScale() * 0.5;
        bitmap92.scaleX = scaleX92;
        bitmap92.scaleY = scaleX92;
        var flow184: h2d.Flow = new h2d.Flow(flow183);
        flow184.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow184.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow184.set_isVertical(true);
        var maxWidthWanted106 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap92.tile.width * bitmap92.scaleX - flow183.horizontalSpacing);
        var str183: String = (!hasAchievement93 ? Lang.t.get("???", null) : Lang.getAchievementName(featEndgameBossrune3));
        var makeText184: Text = Assets.makeText(str183, null, true, flow184);
        makeText184.maxWidthWanted = maxWidthWanted106;
        makeText184.onResize();
        var str184: String = (!hasAchievement93 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featEndgameBossrune3));
        var makeText185: Text = Assets.makeText(str184, Text.COLORS.get("ST"), false, flow184);
        makeText185.maxWidthWanted = maxWidthWanted106;
        makeText185.onResize();
        if (!hasAchievement93) {
            flow184.alpha = 0.5;
        }
        }
        {
        var featEndgameBossrune4: EAchievement = EAchievement.FEAT_ENDGAME_BOSSRUNE_4;
        var hasAchievement94: Bool = Achievements.hasAchievement(featEndgameBossrune4);
        var flow185: h2d.Flow = new h2d.Flow(this.fContent);
        flow185.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow185.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile93: h2d.Tile;
        switch (featEndgameBossrune4) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile93 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement94 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile93 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement94 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile93 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement94 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile93 = Assets.achievements.getTile((hasAchievement94 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement94 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile93 = Assets.achievements.getTile(Std.string(featEndgameBossrune4) + (hasAchievement94 ? "" : "Off"));
        }
        var bitmap93: h2d.Bitmap = new h2d.Bitmap(tile93, flow185);
        var scaleX93: Float = this.get_pixelScale() * 0.5;
        bitmap93.scaleX = scaleX93;
        bitmap93.scaleY = scaleX93;
        var flow186: h2d.Flow = new h2d.Flow(flow185);
        flow186.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow186.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow186.set_isVertical(true);
        var maxWidthWanted107 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap93.tile.width * bitmap93.scaleX - flow185.horizontalSpacing);
        var str185: String = (!hasAchievement94 ? Lang.t.get("???", null) : Lang.getAchievementName(featEndgameBossrune4));
        var makeText186: Text = Assets.makeText(str185, null, true, flow186);
        makeText186.maxWidthWanted = maxWidthWanted107;
        makeText186.onResize();
        var str186: String = (!hasAchievement94 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featEndgameBossrune4));
        var makeText187: Text = Assets.makeText(str186, Text.COLORS.get("ST"), false, flow186);
        makeText187.maxWidthWanted = maxWidthWanted107;
        makeText187.onResize();
        if (!hasAchievement94) {
            flow186.alpha = 0.5;
        }
        }
        {
        var zzSmooth24: Null<Bool> = null;
        var fContent6: h2d.Object = this.fContent;
        var hSprite5: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fContent6 != null) {
            fContent6.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth24 != null) {
            hSprite5.smooth = zzSmooth24;
        }
        hSprite5.scaleX = (cast(this.fContent.minWidth, Int) : Int) - this.fContent.paddingLeft * 2;
        var pixelScale5: Float = this.get_pixelScale();
        hSprite5.scaleY = pixelScale5;
        var rpGuiKey5 = "co_alphaLine";
        var v06: Null<Float> = (cast Data.gui.byId.get(rpGuiKey5) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v06 == null) {
            throw "Castle - GUI : there is no float value for " + rpGuiKey5;
        }
        hSprite5.alpha = cast(v06, Float);
        }
        {
        var featKillwithElevator: EAchievement = EAchievement.FEAT_KILLWITH_ELEVATOR;
        var hasAchievement95: Bool = Achievements.hasAchievement(featKillwithElevator);
        var flow187: h2d.Flow = new h2d.Flow(this.fContent);
        flow187.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow187.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile94: h2d.Tile;
        switch (featKillwithElevator) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile94 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement95 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile94 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement95 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile94 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement95 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile94 = Assets.achievements.getTile((hasAchievement95 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement95 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile94 = Assets.achievements.getTile(Std.string(featKillwithElevator) + (hasAchievement95 ? "" : "Off"));
        }
        var bitmap94: h2d.Bitmap = new h2d.Bitmap(tile94, flow187);
        var scaleX94: Float = this.get_pixelScale() * 0.5;
        bitmap94.scaleX = scaleX94;
        bitmap94.scaleY = scaleX94;
        var flow188: h2d.Flow = new h2d.Flow(flow187);
        flow188.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow188.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow188.set_isVertical(true);
        var maxWidthWanted61 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap94.tile.width * bitmap94.scaleX - flow187.horizontalSpacing);
        var str187: String = (!hasAchievement95 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featKillwithElevator));
        var makeText188: Text = Assets.makeText(str187, null, true, flow188);
        makeText188.maxWidthWanted = maxWidthWanted61;
        makeText188.onResize();
        var str188: String = (!hasAchievement95 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featKillwithElevator));
        var makeText189: Text = Assets.makeText(str188, Text.COLORS.get("ST"), false, flow188);
        makeText189.maxWidthWanted = maxWidthWanted61;
        makeText189.onResize();
        if (!hasAchievement95) {
            flow188.alpha = 0.5;
        }
        }
        {
        var featKillyourselfElevator: EAchievement = EAchievement.FEAT_KILLYOURSELF_ELEVATOR;
        var hasAchievement96: Bool = Achievements.hasAchievement(featKillyourselfElevator);
        var flow189: h2d.Flow = new h2d.Flow(this.fContent);
        flow189.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow189.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile95: h2d.Tile;
        switch (featKillyourselfElevator) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile95 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement96 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile95 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement96 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile95 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement96 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile95 = Assets.achievements.getTile((hasAchievement96 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement96 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile95 = Assets.achievements.getTile(Std.string(featKillyourselfElevator) + (hasAchievement96 ? "" : "Off"));
        }
        var bitmap95: h2d.Bitmap = new h2d.Bitmap(tile95, flow189);
        var scaleX95: Float = this.get_pixelScale() * 0.5;
        bitmap95.scaleX = scaleX95;
        bitmap95.scaleY = scaleX95;
        var flow190: h2d.Flow = new h2d.Flow(flow189);
        flow190.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow190.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow190.set_isVertical(true);
        var maxWidthWanted63 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap95.tile.width * bitmap95.scaleX - flow189.horizontalSpacing);
        var str189: String = (!hasAchievement96 ? Lang.t.get("???", null) : Lang.getAchievementName(featKillyourselfElevator));
        var makeText190: Text = Assets.makeText(str189, null, true, flow190);
        makeText190.maxWidthWanted = maxWidthWanted63;
        makeText190.onResize();
        var str190: String = (!hasAchievement96 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featKillyourselfElevator));
        var makeText191: Text = Assets.makeText(str190, Text.COLORS.get("ST"), false, flow190);
        makeText191.maxWidthWanted = maxWidthWanted63;
        makeText191.onResize();
        if (!hasAchievement96) {
            flow190.alpha = 0.5;
        }
        }
        {
        var featKillyourselfNope: EAchievement = EAchievement.FEAT_KILLYOURSELF_NOPE;
        var hasAchievement97: Bool = Achievements.hasAchievement(featKillyourselfNope);
        var flow191: h2d.Flow = new h2d.Flow(this.fContent);
        flow191.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow191.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile96: h2d.Tile;
        switch (featKillyourselfNope) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile96 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement97 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile96 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement97 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile96 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement97 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile96 = Assets.achievements.getTile((hasAchievement97 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement97 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile96 = Assets.achievements.getTile(Std.string(featKillyourselfNope) + (hasAchievement97 ? "" : "Off"));
        }
        var bitmap96: h2d.Bitmap = new h2d.Bitmap(tile96, flow191);
        var scaleX96: Float = this.get_pixelScale() * 0.5;
        bitmap96.scaleX = scaleX96;
        bitmap96.scaleY = scaleX96;
        var flow192: h2d.Flow = new h2d.Flow(flow191);
        flow192.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow192.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow192.set_isVertical(true);
        var maxWidthWanted108 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap96.tile.width * bitmap96.scaleX - flow191.horizontalSpacing);
        var str191: String = (!hasAchievement97 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featKillyourselfNope));
        var makeText192: Text = Assets.makeText(str191, null, true, flow192);
        makeText192.maxWidthWanted = maxWidthWanted108;
        makeText192.onResize();
        var str192: String = (!hasAchievement97 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featKillyourselfNope));
        var makeText193: Text = Assets.makeText(str192, Text.COLORS.get("ST"), false, flow192);
        makeText193.maxWidthWanted = maxWidthWanted108;
        makeText193.onResize();
        if (!hasAchievement97) {
            flow192.alpha = 0.5;
        }
        }
        {
        var featDeathLost100Cells: EAchievement = EAchievement.FEAT_DEATH_LOST_100_CELLS;
        var hasAchievement98: Bool = Achievements.hasAchievement(featDeathLost100Cells);
        var flow193: h2d.Flow = new h2d.Flow(this.fContent);
        flow193.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow193.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile97: h2d.Tile;
        switch (featDeathLost100Cells) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile97 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement98 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile97 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement98 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile97 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement98 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile97 = Assets.achievements.getTile((hasAchievement98 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement98 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile97 = Assets.achievements.getTile(Std.string(featDeathLost100Cells) + (hasAchievement98 ? "" : "Off"));
        }
        var bitmap97: h2d.Bitmap = new h2d.Bitmap(tile97, flow193);
        var scaleX97: Float = this.get_pixelScale() * 0.5;
        bitmap97.scaleX = scaleX97;
        bitmap97.scaleY = scaleX97;
        var flow194: h2d.Flow = new h2d.Flow(flow193);
        flow194.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow194.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow194.set_isVertical(true);
        var maxWidthWanted109 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap97.tile.width * bitmap97.scaleX - flow193.horizontalSpacing);
        var str193: String = (!hasAchievement98 ? Lang.t.get("???", null) : Lang.getAchievementName(featDeathLost100Cells));
        var makeText194: Text = Assets.makeText(str193, null, true, flow194);
        makeText194.maxWidthWanted = maxWidthWanted109;
        makeText194.onResize();
        var str194: String = (!hasAchievement98 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featDeathLost100Cells));
        var makeText195: Text = Assets.makeText(str194, Text.COLORS.get("ST"), false, flow194);
        makeText195.maxWidthWanted = maxWidthWanted109;
        makeText195.onResize();
        if (!hasAchievement98) {
            flow194.alpha = 0.5;
        }
        }
        {
        var featDiveSpikes: EAchievement = EAchievement.FEAT_DIVE_SPIKES;
        var hasAchievement99: Bool = Achievements.hasAchievement(featDiveSpikes);
        var flow195: h2d.Flow = new h2d.Flow(this.fContent);
        flow195.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow195.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile98: h2d.Tile;
        switch (featDiveSpikes) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile98 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement99 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile98 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement99 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile98 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement99 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile98 = Assets.achievements.getTile((hasAchievement99 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement99 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile98 = Assets.achievements.getTile(Std.string(featDiveSpikes) + (hasAchievement99 ? "" : "Off"));
        }
        var bitmap98: h2d.Bitmap = new h2d.Bitmap(tile98, flow195);
        var scaleX98: Float = this.get_pixelScale() * 0.5;
        bitmap98.scaleX = scaleX98;
        bitmap98.scaleY = scaleX98;
        var flow196: h2d.Flow = new h2d.Flow(flow195);
        flow196.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow196.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow196.set_isVertical(true);
        var maxWidthWanted110 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap98.tile.width * bitmap98.scaleX - flow195.horizontalSpacing);
        var str195: String = (!hasAchievement99 ? Lang.t.get("???", null) : Lang.getAchievementName(featDiveSpikes));
        var makeText196: Text = Assets.makeText(str195, null, true, flow196);
        makeText196.maxWidthWanted = maxWidthWanted110;
        makeText196.onResize();
        var str196: String = (!hasAchievement99 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featDiveSpikes));
        var makeText197: Text = Assets.makeText(str196, Text.COLORS.get("ST"), false, flow196);
        makeText197.maxWidthWanted = maxWidthWanted110;
        makeText197.onResize();
        if (!hasAchievement99) {
            flow196.alpha = 0.5;
        }
        }
        {
        var featEndgameStartweapon: EAchievement = EAchievement.FEAT_ENDGAME_STARTWEAPON;
        var hasAchievement100: Bool = Achievements.hasAchievement(featEndgameStartweapon);
        var flow197: h2d.Flow = new h2d.Flow(this.fContent);
        flow197.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow197.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile99: h2d.Tile;
        switch (featEndgameStartweapon) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile99 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement100 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile99 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement100 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile99 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement100 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile99 = Assets.achievements.getTile((hasAchievement100 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement100 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile99 = Assets.achievements.getTile(Std.string(featEndgameStartweapon) + (hasAchievement100 ? "" : "Off"));
        }
        var bitmap99: h2d.Bitmap = new h2d.Bitmap(tile99, flow197);
        var scaleX99: Float = this.get_pixelScale() * 0.5;
        bitmap99.scaleX = scaleX99;
        bitmap99.scaleY = scaleX99;
        var flow198: h2d.Flow = new h2d.Flow(flow197);
        flow198.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow198.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow198.set_isVertical(true);
        var maxWidthWanted111 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap99.tile.width * bitmap99.scaleX - flow197.horizontalSpacing);
        var str197: String = (!hasAchievement100 ? Lang.t.get("???", null) : Lang.getAchievementName(featEndgameStartweapon));
        var makeText198: Text = Assets.makeText(str197, null, true, flow198);
        makeText198.maxWidthWanted = maxWidthWanted111;
        makeText198.onResize();
        var str198: String = (!hasAchievement100 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featEndgameStartweapon));
        var makeText199: Text = Assets.makeText(str198, Text.COLORS.get("ST"), false, flow198);
        makeText199.maxWidthWanted = maxWidthWanted111;
        makeText199.onResize();
        if (!hasAchievement100) {
            flow198.alpha = 0.5;
        }
        }
        {
        var featSurviveCurse: EAchievement = EAchievement.FEAT_SURVIVE_CURSE;
        var hasAchievement101: Bool = Achievements.hasAchievement(featSurviveCurse);
        var flow199: h2d.Flow = new h2d.Flow(this.fContent);
        flow199.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow199.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile100: h2d.Tile;
        switch (featSurviveCurse) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile100 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement101 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile100 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement101 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile100 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement101 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile100 = Assets.achievements.getTile((hasAchievement101 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement101 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile100 = Assets.achievements.getTile(Std.string(featSurviveCurse) + (hasAchievement101 ? "" : "Off"));
        }
        var bitmap100: h2d.Bitmap = new h2d.Bitmap(tile100, flow199);
        var scaleX100: Float = this.get_pixelScale() * 0.5;
        bitmap100.scaleX = scaleX100;
        bitmap100.scaleY = scaleX100;
        var flow200: h2d.Flow = new h2d.Flow(flow199);
        flow200.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow200.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow200.set_isVertical(true);
        var maxWidthWanted65 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap100.tile.width * bitmap100.scaleX - flow199.horizontalSpacing);
        var str199: String = (!hasAchievement101 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featSurviveCurse));
        var makeText200: Text = Assets.makeText(str199, null, true, flow200);
        makeText200.maxWidthWanted = maxWidthWanted65;
        makeText200.onResize();
        var str200: String = (!hasAchievement101 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featSurviveCurse));
        var makeText201: Text = Assets.makeText(str200, Text.COLORS.get("ST"), false, flow200);
        makeText201.maxWidthWanted = maxWidthWanted65;
        makeText201.onResize();
        if (!hasAchievement101) {
            flow200.alpha = 0.5;
        }
        }
        {
        var featComplete1Dailyrun: EAchievement = EAchievement.FEAT_COMPLETE_1_DAILYRUN;
        var hasAchievement102: Bool = Achievements.hasAchievement(featComplete1Dailyrun);
        var flow201: h2d.Flow = new h2d.Flow(this.fContent);
        flow201.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow201.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile101: h2d.Tile;
        switch (featComplete1Dailyrun) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile101 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement102 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile101 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement102 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile101 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement102 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile101 = Assets.achievements.getTile((hasAchievement102 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement102 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile101 = Assets.achievements.getTile(Std.string(featComplete1Dailyrun) + (hasAchievement102 ? "" : "Off"));
        }
        var bitmap101: h2d.Bitmap = new h2d.Bitmap(tile101, flow201);
        var scaleX101: Float = this.get_pixelScale() * 0.5;
        bitmap101.scaleX = scaleX101;
        bitmap101.scaleY = scaleX101;
        var flow202: h2d.Flow = new h2d.Flow(flow201);
        flow202.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow202.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow202.set_isVertical(true);
        var maxWidthWanted66 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap101.tile.width * bitmap101.scaleX - flow201.horizontalSpacing);
        var str201: String = (!hasAchievement102 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featComplete1Dailyrun));
        var makeText202: Text = Assets.makeText(str201, null, true, flow202);
        makeText202.maxWidthWanted = maxWidthWanted66;
        makeText202.onResize();
        var str202: String = (!hasAchievement102 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featComplete1Dailyrun));
        var makeText203: Text = Assets.makeText(str202, Text.COLORS.get("ST"), false, flow202);
        makeText203.maxWidthWanted = maxWidthWanted66;
        makeText203.onResize();
        if (!hasAchievement102) {
            flow202.alpha = 0.5;
        }
        }
        {
        var featExplodeMushroomBoi: EAchievement = EAchievement.FEAT_EXPLODE_MUSHROOM_BOI;
        var hasAchievement103: Bool = Achievements.hasAchievement(featExplodeMushroomBoi);
        var flow203: h2d.Flow = new h2d.Flow(this.fContent);
        flow203.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow203.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile102: h2d.Tile;
        switch (featExplodeMushroomBoi) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile102 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement103 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile102 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement103 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile102 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement103 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile102 = Assets.achievements.getTile((hasAchievement103 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement103 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile102 = Assets.achievements.getTile(Std.string(featExplodeMushroomBoi) + (hasAchievement103 ? "" : "Off"));
        }
        var bitmap102: h2d.Bitmap = new h2d.Bitmap(tile102, flow203);
        var scaleX102: Float = this.get_pixelScale() * 0.5;
        bitmap102.scaleX = scaleX102;
        bitmap102.scaleY = scaleX102;
        var flow204: h2d.Flow = new h2d.Flow(flow203);
        flow204.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow204.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow204.set_isVertical(true);
        var maxWidthWanted112 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap102.tile.width * bitmap102.scaleX - flow203.horizontalSpacing);
        var str203: String = (!hasAchievement103 ? Lang.t.get("???", null) : Lang.getAchievementName(featExplodeMushroomBoi));
        var makeText204: Text = Assets.makeText(str203, null, true, flow204);
        makeText204.maxWidthWanted = maxWidthWanted112;
        makeText204.onResize();
        var str204: String = (!hasAchievement103 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featExplodeMushroomBoi));
        var makeText205: Text = Assets.makeText(str204, Text.COLORS.get("ST"), false, flow204);
        makeText205.maxWidthWanted = maxWidthWanted112;
        makeText205.onResize();
        if (!hasAchievement103) {
            flow204.alpha = 0.5;
        }
        }
        {
        var featSacrificeMushroomBoi: EAchievement = EAchievement.FEAT_SACRIFICE_MUSHROOM_BOI;
        var hasAchievement104: Bool = Achievements.hasAchievement(featSacrificeMushroomBoi);
        var flow205: h2d.Flow = new h2d.Flow(this.fContent);
        flow205.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow205.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile103: h2d.Tile;
        switch (featSacrificeMushroomBoi) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile103 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement104 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile103 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement104 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile103 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement104 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile103 = Assets.achievements.getTile((hasAchievement104 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement104 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile103 = Assets.achievements.getTile(Std.string(featSacrificeMushroomBoi) + (hasAchievement104 ? "" : "Off"));
        }
        var bitmap103: h2d.Bitmap = new h2d.Bitmap(tile103, flow205);
        var scaleX103: Float = this.get_pixelScale() * 0.5;
        bitmap103.scaleX = scaleX103;
        bitmap103.scaleY = scaleX103;
        var flow206: h2d.Flow = new h2d.Flow(flow205);
        flow206.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow206.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow206.set_isVertical(true);
        var maxWidthWanted68 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap103.tile.width * bitmap103.scaleX - flow205.horizontalSpacing);
        var str205: String = (!hasAchievement104 ? Lang.t.get("???", null) : Lang.getAchievementName(featSacrificeMushroomBoi));
        var makeText206: Text = Assets.makeText(str205, null, true, flow206);
        makeText206.maxWidthWanted = maxWidthWanted68;
        makeText206.onResize();
        var str206: String = (!hasAchievement104 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featSacrificeMushroomBoi));
        var makeText207: Text = Assets.makeText(str206, Text.COLORS.get("ST"), false, flow206);
        makeText207.maxWidthWanted = maxWidthWanted68;
        makeText207.onResize();
        if (!hasAchievement104) {
            flow206.alpha = 0.5;
        }
        }
        {
        var featEndgameNokillMushroomBoi: EAchievement = EAchievement.FEAT_ENDGAME_NOKILL_MUSHROOM_BOI;
        var hasAchievement105: Bool = Achievements.hasAchievement(featEndgameNokillMushroomBoi);
        var flow207: h2d.Flow = new h2d.Flow(this.fContent);
        flow207.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow207.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile104: h2d.Tile;
        switch (featEndgameNokillMushroomBoi) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile104 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement105 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile104 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement105 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile104 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement105 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile104 = Assets.achievements.getTile((hasAchievement105 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement105 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile104 = Assets.achievements.getTile(Std.string(featEndgameNokillMushroomBoi) + (hasAchievement105 ? "" : "Off"));
        }
        var bitmap104: h2d.Bitmap = new h2d.Bitmap(tile104, flow207);
        var scaleX104: Float = this.get_pixelScale() * 0.5;
        bitmap104.scaleX = scaleX104;
        bitmap104.scaleY = scaleX104;
        var flow208: h2d.Flow = new h2d.Flow(flow207);
        flow208.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow208.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow208.set_isVertical(true);
        var maxWidthWanted113 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap104.tile.width * bitmap104.scaleX - flow207.horizontalSpacing);
        var str207: String = (!hasAchievement105 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featEndgameNokillMushroomBoi));
        var makeText208: Text = Assets.makeText(str207, null, true, flow208);
        makeText208.maxWidthWanted = maxWidthWanted113;
        makeText208.onResize();
        var str208: String = (!hasAchievement105 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featEndgameNokillMushroomBoi));
        var makeText209: Text = Assets.makeText(str208, Text.COLORS.get("ST"), false, flow208);
        makeText209.maxWidthWanted = maxWidthWanted113;
        makeText209.onResize();
        if (!hasAchievement105) {
            flow208.alpha = 0.5;
        }
        }
        {
        var featPrisonNobreakDoor: EAchievement = EAchievement.FEAT_PRISON_NOBREAK_DOOR;
        var hasAchievement106: Bool = Achievements.hasAchievement(featPrisonNobreakDoor);
        var flow209: h2d.Flow = new h2d.Flow(this.fContent);
        flow209.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow209.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile105: h2d.Tile;
        switch (featPrisonNobreakDoor) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile105 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement106 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile105 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement106 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile105 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement106 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile105 = Assets.achievements.getTile((hasAchievement106 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement106 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile105 = Assets.achievements.getTile(Std.string(featPrisonNobreakDoor) + (hasAchievement106 ? "" : "Off"));
        }
        var bitmap105: h2d.Bitmap = new h2d.Bitmap(tile105, flow209);
        var scaleX105: Float = this.get_pixelScale() * 0.5;
        bitmap105.scaleX = scaleX105;
        bitmap105.scaleY = scaleX105;
        var flow210: h2d.Flow = new h2d.Flow(flow209);
        flow210.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow210.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow210.set_isVertical(true);
        var maxWidthWanted69 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap105.tile.width * bitmap105.scaleX - flow209.horizontalSpacing);
        var str209: String = (!hasAchievement106 ? Lang.t.get("???", null) : Lang.getAchievementName(featPrisonNobreakDoor));
        var makeText210: Text = Assets.makeText(str209, null, true, flow210);
        makeText210.maxWidthWanted = maxWidthWanted69;
        makeText210.onResize();
        var str210: String = (!hasAchievement106 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featPrisonNobreakDoor));
        var makeText211: Text = Assets.makeText(str210, Text.COLORS.get("ST"), false, flow210);
        makeText211.maxWidthWanted = maxWidthWanted69;
        makeText211.onResize();
        if (!hasAchievement106) {
            flow210.alpha = 0.5;
        }
        }
        {
        var featKillwithBarrel: EAchievement = EAchievement.FEAT_KILLWITH_BARREL;
        var hasAchievement107: Bool = Achievements.hasAchievement(featKillwithBarrel);
        var flow211: h2d.Flow = new h2d.Flow(this.fContent);
        flow211.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow211.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile106: h2d.Tile;
        switch (featKillwithBarrel) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile106 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement107 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile106 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement107 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile106 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement107 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile106 = Assets.achievements.getTile((hasAchievement107 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement107 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile106 = Assets.achievements.getTile(Std.string(featKillwithBarrel) + (hasAchievement107 ? "" : "Off"));
        }
        var bitmap106: h2d.Bitmap = new h2d.Bitmap(tile106, flow211);
        var scaleX106: Float = this.get_pixelScale() * 0.5;
        bitmap106.scaleX = scaleX106;
        bitmap106.scaleY = scaleX106;
        var flow212: h2d.Flow = new h2d.Flow(flow211);
        flow212.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow212.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow212.set_isVertical(true);
        var maxWidthWanted70 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap106.tile.width * bitmap106.scaleX - flow211.horizontalSpacing);
        var str211: String = (!hasAchievement107 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featKillwithBarrel));
        var makeText212: Text = Assets.makeText(str211, null, true, flow212);
        makeText212.maxWidthWanted = maxWidthWanted70;
        makeText212.onResize();
        var str212: String = (!hasAchievement107 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featKillwithBarrel));
        var makeText213: Text = Assets.makeText(str212, Text.COLORS.get("ST"), false, flow212);
        makeText213.maxWidthWanted = maxWidthWanted70;
        makeText213.onResize();
        if (!hasAchievement107) {
            flow212.alpha = 0.5;
        }
        }
        {
        var featFinishlevelNolauncher: EAchievement = EAchievement.FEAT_FINISHLEVEL_NOLAUNCHER;
        var hasAchievement108: Bool = Achievements.hasAchievement(featFinishlevelNolauncher);
        var flow213: h2d.Flow = new h2d.Flow(this.fContent);
        flow213.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow213.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile107: h2d.Tile;
        switch (featFinishlevelNolauncher) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile107 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement108 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile107 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement108 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile107 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement108 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile107 = Assets.achievements.getTile((hasAchievement108 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement108 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile107 = Assets.achievements.getTile(Std.string(featFinishlevelNolauncher) + (hasAchievement108 ? "" : "Off"));
        }
        var bitmap107: h2d.Bitmap = new h2d.Bitmap(tile107, flow213);
        var scaleX107: Float = this.get_pixelScale() * 0.5;
        bitmap107.scaleX = scaleX107;
        bitmap107.scaleY = scaleX107;
        var flow214: h2d.Flow = new h2d.Flow(flow213);
        flow214.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow214.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow214.set_isVertical(true);
        var maxWidthWanted71 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap107.tile.width * bitmap107.scaleX - flow213.horizontalSpacing);
        var str213: String = (!hasAchievement108 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featFinishlevelNolauncher));
        var makeText214: Text = Assets.makeText(str213, null, true, flow214);
        makeText214.maxWidthWanted = maxWidthWanted71;
        makeText214.onResize();
        var str214: String = (!hasAchievement108 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featFinishlevelNolauncher));
        var makeText215: Text = Assets.makeText(str214, Text.COLORS.get("ST"), false, flow214);
        makeText215.maxWidthWanted = maxWidthWanted71;
        makeText215.onResize();
        if (!hasAchievement108) {
            flow214.alpha = 0.5;
        }
        }
        {
        var featNecromantRevive3Mobs: EAchievement = EAchievement.FEAT_NECROMANT_REVIVE_3_MOBS;
        var hasAchievement109: Bool = Achievements.hasAchievement(featNecromantRevive3Mobs);
        var flow215: h2d.Flow = new h2d.Flow(this.fContent);
        flow215.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow215.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile108: h2d.Tile;
        switch (featNecromantRevive3Mobs) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile108 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement109 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile108 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement109 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile108 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement109 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile108 = Assets.achievements.getTile((hasAchievement109 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement109 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile108 = Assets.achievements.getTile(Std.string(featNecromantRevive3Mobs) + (hasAchievement109 ? "" : "Off"));
        }
        var bitmap108: h2d.Bitmap = new h2d.Bitmap(tile108, flow215);
        var scaleX108: Float = this.get_pixelScale() * 0.5;
        bitmap108.scaleX = scaleX108;
        bitmap108.scaleY = scaleX108;
        var flow216: h2d.Flow = new h2d.Flow(flow215);
        flow216.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow216.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow216.set_isVertical(true);
        var maxWidthWanted72 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap108.tile.width * bitmap108.scaleX - flow215.horizontalSpacing);
        var str215: String = (!hasAchievement109 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featNecromantRevive3Mobs));
        var makeText216: Text = Assets.makeText(str215, null, true, flow216);
        makeText216.maxWidthWanted = maxWidthWanted72;
        makeText216.onResize();
        var str216: String = (!hasAchievement109 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featNecromantRevive3Mobs));
        var makeText217: Text = Assets.makeText(str216, Text.COLORS.get("ST"), false, flow216);
        makeText217.maxWidthWanted = maxWidthWanted72;
        makeText217.onResize();
        if (!hasAchievement109) {
            flow216.alpha = 0.5;
        }
        }
        {
        var featFlyingswordJealousy: EAchievement = EAchievement.FEAT_FLYINGSWORD_JEALOUSY;
        var hasAchievement110: Bool = Achievements.hasAchievement(featFlyingswordJealousy);
        var flow217: h2d.Flow = new h2d.Flow(this.fContent);
        flow217.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow217.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile109: h2d.Tile;
        switch (featFlyingswordJealousy) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile109 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement110 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile109 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement110 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile109 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement110 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile109 = Assets.achievements.getTile((hasAchievement110 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement110 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile109 = Assets.achievements.getTile(Std.string(featFlyingswordJealousy) + (hasAchievement110 ? "" : "Off"));
        }
        var bitmap109: h2d.Bitmap = new h2d.Bitmap(tile109, flow217);
        var scaleX109: Float = this.get_pixelScale() * 0.5;
        bitmap109.scaleX = scaleX109;
        bitmap109.scaleY = scaleX109;
        var flow218: h2d.Flow = new h2d.Flow(flow217);
        flow218.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow218.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow218.set_isVertical(true);
        var maxWidthWanted114 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap109.tile.width * bitmap109.scaleX - flow217.horizontalSpacing);
        var str217: String = (!hasAchievement110 ? Lang.t.get("???", null) : Lang.getAchievementName(featFlyingswordJealousy));
        var makeText218: Text = Assets.makeText(str217, null, true, flow218);
        makeText218.maxWidthWanted = maxWidthWanted114;
        makeText218.onResize();
        var str218: String = (!hasAchievement110 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featFlyingswordJealousy));
        var makeText219: Text = Assets.makeText(str218, Text.COLORS.get("ST"), false, flow218);
        makeText219.maxWidthWanted = maxWidthWanted114;
        makeText219.onResize();
        if (!hasAchievement110) {
            flow218.alpha = 0.5;
        }
        }
        {
        var featLightningWaterKill: EAchievement = EAchievement.FEAT_LIGHTNING_WATER_KILL;
        var hasAchievement111: Bool = Achievements.hasAchievement(featLightningWaterKill);
        var flow219: h2d.Flow = new h2d.Flow(this.fContent);
        flow219.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow219.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile110: h2d.Tile;
        switch (featLightningWaterKill) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile110 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement111 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile110 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement111 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile110 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement111 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile110 = Assets.achievements.getTile((hasAchievement111 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement111 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile110 = Assets.achievements.getTile(Std.string(featLightningWaterKill) + (hasAchievement111 ? "" : "Off"));
        }
        var bitmap110: h2d.Bitmap = new h2d.Bitmap(tile110, flow219);
        var scaleX110: Float = this.get_pixelScale() * 0.5;
        bitmap110.scaleX = scaleX110;
        bitmap110.scaleY = scaleX110;
        var flow220: h2d.Flow = new h2d.Flow(flow219);
        flow220.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow220.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow220.set_isVertical(true);
        var maxWidthWanted115 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap110.tile.width * bitmap110.scaleX - flow219.horizontalSpacing);
        var str219: String = (!hasAchievement111 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featLightningWaterKill));
        var makeText220: Text = Assets.makeText(str219, null, true, flow220);
        makeText220.maxWidthWanted = maxWidthWanted115;
        makeText220.onResize();
        var str220: String = (!hasAchievement111 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featLightningWaterKill));
        var makeText221: Text = Assets.makeText(str220, Text.COLORS.get("ST"), false, flow220);
        makeText221.maxWidthWanted = maxWidthWanted115;
        makeText221.onResize();
        if (!hasAchievement111) {
            flow220.alpha = 0.5;
        }
        }
        {
        var featComboSickles: EAchievement = EAchievement.FEAT_COMBO_SICKLES;
        var hasAchievement112: Bool = Achievements.hasAchievement(featComboSickles);
        var flow221: h2d.Flow = new h2d.Flow(this.fContent);
        flow221.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow221.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile111: h2d.Tile;
        switch (featComboSickles) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile111 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement112 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile111 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement112 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile111 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement112 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile111 = Assets.achievements.getTile((hasAchievement112 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement112 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile111 = Assets.achievements.getTile(Std.string(featComboSickles) + (hasAchievement112 ? "" : "Off"));
        }
        var bitmap111: h2d.Bitmap = new h2d.Bitmap(tile111, flow221);
        var scaleX111: Float = this.get_pixelScale() * 0.5;
        bitmap111.scaleX = scaleX111;
        bitmap111.scaleY = scaleX111;
        var flow222: h2d.Flow = new h2d.Flow(flow221);
        flow222.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow222.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow222.set_isVertical(true);
        var maxWidthWanted116 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap111.tile.width * bitmap111.scaleX - flow221.horizontalSpacing);
        var str221: String = (!hasAchievement112 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featComboSickles));
        var makeText222: Text = Assets.makeText(str221, null, true, flow222);
        makeText222.maxWidthWanted = maxWidthWanted116;
        makeText222.onResize();
        var str222: String = (!hasAchievement112 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featComboSickles));
        var makeText223: Text = Assets.makeText(str222, Text.COLORS.get("ST"), false, flow222);
        makeText223.maxWidthWanted = maxWidthWanted116;
        makeText223.onResize();
        if (!hasAchievement112) {
            flow222.alpha = 0.5;
        }
        }
        {
        var featPenduloTrapKill: EAchievement = EAchievement.FEAT_PENDULO_TRAP_KILL;
        var hasAchievement113: Bool = Achievements.hasAchievement(featPenduloTrapKill);
        var flow223: h2d.Flow = new h2d.Flow(this.fContent);
        flow223.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow223.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile112: h2d.Tile;
        switch (featPenduloTrapKill) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile112 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement113 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile112 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement113 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile112 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement113 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile112 = Assets.achievements.getTile((hasAchievement113 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement113 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile112 = Assets.achievements.getTile(Std.string(featPenduloTrapKill) + (hasAchievement113 ? "" : "Off"));
        }
        var bitmap112: h2d.Bitmap = new h2d.Bitmap(tile112, flow223);
        var scaleX112: Float = this.get_pixelScale() * 0.5;
        bitmap112.scaleX = scaleX112;
        bitmap112.scaleY = scaleX112;
        var flow224: h2d.Flow = new h2d.Flow(flow223);
        flow224.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow224.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow224.set_isVertical(true);
        var maxWidthWanted73 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap112.tile.width * bitmap112.scaleX - flow223.horizontalSpacing);
        var str223: String = (!hasAchievement113 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featPenduloTrapKill));
        var makeText224: Text = Assets.makeText(str223, null, true, flow224);
        makeText224.maxWidthWanted = maxWidthWanted73;
        makeText224.onResize();
        var str224: String = (!hasAchievement113 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featPenduloTrapKill));
        var makeText225: Text = Assets.makeText(str224, Text.COLORS.get("ST"), false, flow224);
        makeText225.maxWidthWanted = maxWidthWanted73;
        makeText225.onResize();
        if (!hasAchievement113) {
            flow224.alpha = 0.5;
        }
        }
        {
        var featCostumeRequired: EAchievement = EAchievement.FEAT_COSTUME_REQUIRED;
        var hasAchievement114: Bool = Achievements.hasAchievement(featCostumeRequired);
        var flow225: h2d.Flow = new h2d.Flow(this.fContent);
        flow225.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow225.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile113: h2d.Tile;
        switch (featCostumeRequired) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile113 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement114 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile113 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement114 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile113 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement114 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile113 = Assets.achievements.getTile((hasAchievement114 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement114 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile113 = Assets.achievements.getTile(Std.string(featCostumeRequired) + (hasAchievement114 ? "" : "Off"));
        }
        var bitmap113: h2d.Bitmap = new h2d.Bitmap(tile113, flow225);
        var scaleX113: Float = this.get_pixelScale() * 0.5;
        bitmap113.scaleX = scaleX113;
        bitmap113.scaleY = scaleX113;
        var flow226: h2d.Flow = new h2d.Flow(flow225);
        flow226.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow226.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow226.set_isVertical(true);
        var maxWidthWanted74 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap113.tile.width * bitmap113.scaleX - flow225.horizontalSpacing);
        var str225: String = (!hasAchievement114 ? Lang.t.get("???", null) : Lang.getAchievementName(featCostumeRequired));
        var makeText226: Text = Assets.makeText(str225, null, true, flow226);
        makeText226.maxWidthWanted = maxWidthWanted74;
        makeText226.onResize();
        var str226: String = (!hasAchievement114 ? Lang.t.get("???", null) : Lang.getAchievementDesc(featCostumeRequired));
        var makeText227: Text = Assets.makeText(str226, Text.COLORS.get("ST"), false, flow226);
        makeText227.maxWidthWanted = maxWidthWanted74;
        makeText227.onResize();
        if (!hasAchievement114) {
            flow226.alpha = 0.5;
        }
        }
        {
        var featServantCostume: EAchievement = EAchievement.FEAT_SERVANT_COSTUME;
        var hasAchievement115: Bool = Achievements.hasAchievement(featServantCostume);
        var flow227: h2d.Flow = new h2d.Flow(this.fContent);
        flow227.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow227.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile114: h2d.Tile;
        switch (featServantCostume) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile114 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement115 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile114 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement115 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile114 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement115 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile114 = Assets.achievements.getTile((hasAchievement115 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement115 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile114 = Assets.achievements.getTile(Std.string(featServantCostume) + (hasAchievement115 ? "" : "Off"));
        }
        var bitmap114: h2d.Bitmap = new h2d.Bitmap(tile114, flow227);
        var scaleX114: Float = this.get_pixelScale() * 0.5;
        bitmap114.scaleX = scaleX114;
        bitmap114.scaleY = scaleX114;
        var flow228: h2d.Flow = new h2d.Flow(flow227);
        flow228.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow228.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow228.set_isVertical(true);
        var maxWidthWanted117 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap114.tile.width * bitmap114.scaleX - flow227.horizontalSpacing);
        var str227: String = (!hasAchievement115 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featServantCostume));
        var makeText228: Text = Assets.makeText(str227, null, true, flow228);
        makeText228.maxWidthWanted = maxWidthWanted117;
        makeText228.onResize();
        var str228: String = (!hasAchievement115 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featServantCostume));
        var makeText229: Text = Assets.makeText(str228, Text.COLORS.get("ST"), false, flow228);
        makeText229.maxWidthWanted = maxWidthWanted117;
        makeText229.onResize();
        if (!hasAchievement115) {
            flow228.alpha = 0.5;
        }
        }
        {
        var featTwoPets: EAchievement = EAchievement.FEAT_TWO_PETS;
        var hasAchievement116: Bool = Achievements.hasAchievement(featTwoPets);
        var flow229: h2d.Flow = new h2d.Flow(this.fContent);
        flow229.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow229.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile115: h2d.Tile;
        switch (featTwoPets) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile115 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement116 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile115 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement116 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile115 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement116 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile115 = Assets.achievements.getTile((hasAchievement116 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement116 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile115 = Assets.achievements.getTile(Std.string(featTwoPets) + (hasAchievement116 ? "" : "Off"));
        }
        var bitmap115: h2d.Bitmap = new h2d.Bitmap(tile115, flow229);
        var scaleX115: Float = this.get_pixelScale() * 0.5;
        bitmap115.scaleX = scaleX115;
        bitmap115.scaleY = scaleX115;
        var flow230: h2d.Flow = new h2d.Flow(flow229);
        flow230.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow230.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow230.set_isVertical(true);
        var maxWidthWanted118 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap115.tile.width * bitmap115.scaleX - flow229.horizontalSpacing);
        var str229: String = (!hasAchievement116 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featTwoPets));
        var makeText230: Text = Assets.makeText(str229, null, true, flow230);
        makeText230.maxWidthWanted = maxWidthWanted118;
        makeText230.onResize();
        var str230: String = (!hasAchievement116 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featTwoPets));
        var makeText231: Text = Assets.makeText(str230, Text.COLORS.get("ST"), false, flow230);
        makeText231.maxWidthWanted = maxWidthWanted118;
        makeText231.onResize();
        if (!hasAchievement116) {
            flow230.alpha = 0.5;
        }
        }
        {
        var featStaphyEvolve: EAchievement = EAchievement.FEAT_STAPHY_EVOLVE;
        var hasAchievement117: Bool = Achievements.hasAchievement(featStaphyEvolve);
        var flow231: h2d.Flow = new h2d.Flow(this.fContent);
        flow231.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow231.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile116: h2d.Tile;
        switch (featStaphyEvolve) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile116 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement117 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile116 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement117 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile116 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement117 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile116 = Assets.achievements.getTile((hasAchievement117 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement117 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile116 = Assets.achievements.getTile(Std.string(featStaphyEvolve) + (hasAchievement117 ? "" : "Off"));
        }
        var bitmap116: h2d.Bitmap = new h2d.Bitmap(tile116, flow231);
        var scaleX116: Float = this.get_pixelScale() * 0.5;
        bitmap116.scaleX = scaleX116;
        bitmap116.scaleY = scaleX116;
        var flow232: h2d.Flow = new h2d.Flow(flow231);
        flow232.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow232.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow232.set_isVertical(true);
        var maxWidthWanted76 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap116.tile.width * bitmap116.scaleX - flow231.horizontalSpacing);
        var str231: String = (!hasAchievement117 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featStaphyEvolve));
        var makeText232: Text = Assets.makeText(str231, null, true, flow232);
        makeText232.maxWidthWanted = maxWidthWanted76;
        makeText232.onResize();
        var str232: String = (!hasAchievement117 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featStaphyEvolve));
        var makeText233: Text = Assets.makeText(str232, Text.COLORS.get("ST"), false, flow232);
        makeText233.maxWidthWanted = maxWidthWanted76;
        makeText233.onResize();
        if (!hasAchievement117) {
            flow232.alpha = 0.5;
        }
        }
        {
        var featStaphyKillStaphy: EAchievement = EAchievement.FEAT_STAPHY_KILL_STAPHY;
        var hasAchievement118: Bool = Achievements.hasAchievement(featStaphyKillStaphy);
        var flow233: h2d.Flow = new h2d.Flow(this.fContent);
        flow233.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow233.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile117: h2d.Tile;
        switch (featStaphyKillStaphy) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile117 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement118 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile117 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement118 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile117 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement118 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile117 = Assets.achievements.getTile((hasAchievement118 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement118 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile117 = Assets.achievements.getTile(Std.string(featStaphyKillStaphy) + (hasAchievement118 ? "" : "Off"));
        }
        var bitmap117: h2d.Bitmap = new h2d.Bitmap(tile117, flow233);
        var scaleX117: Float = this.get_pixelScale() * 0.5;
        bitmap117.scaleX = scaleX117;
        bitmap117.scaleY = scaleX117;
        var flow234: h2d.Flow = new h2d.Flow(flow233);
        flow234.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow234.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow234.set_isVertical(true);
        var maxWidthWanted119 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap117.tile.width * bitmap117.scaleX - flow233.horizontalSpacing);
        var str233: String = (!hasAchievement118 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featStaphyKillStaphy));
        var makeText234: Text = Assets.makeText(str233, null, true, flow234);
        makeText234.maxWidthWanted = maxWidthWanted119;
        makeText234.onResize();
        var str234: String = (!hasAchievement118 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featStaphyKillStaphy));
        var makeText235: Text = Assets.makeText(str234, Text.COLORS.get("ST"), false, flow234);
        makeText235.maxWidthWanted = maxWidthWanted119;
        makeText235.onResize();
        if (!hasAchievement118) {
            flow234.alpha = 0.5;
        }
        }
        {
        var featKillPirateCannon: EAchievement = EAchievement.FEAT_KILL_PIRATE_CANNON;
        var hasAchievement119: Bool = Achievements.hasAchievement(featKillPirateCannon);
        var flow235: h2d.Flow = new h2d.Flow(this.fContent);
        flow235.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow235.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile118: h2d.Tile;
        switch (featKillPirateCannon) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile118 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement119 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile118 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement119 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile118 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement119 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile118 = Assets.achievements.getTile((hasAchievement119 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement119 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile118 = Assets.achievements.getTile(Std.string(featKillPirateCannon) + (hasAchievement119 ? "" : "Off"));
        }
        var bitmap118: h2d.Bitmap = new h2d.Bitmap(tile118, flow235);
        var scaleX118: Float = this.get_pixelScale() * 0.5;
        bitmap118.scaleX = scaleX118;
        bitmap118.scaleY = scaleX118;
        var flow236: h2d.Flow = new h2d.Flow(flow235);
        flow236.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow236.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow236.set_isVertical(true);
        var maxWidthWanted78 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap118.tile.width * bitmap118.scaleX - flow235.horizontalSpacing);
        var str235: String = (!hasAchievement119 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featKillPirateCannon));
        var makeText236: Text = Assets.makeText(str235, null, true, flow236);
        makeText236.maxWidthWanted = maxWidthWanted78;
        makeText236.onResize();
        var str236: String = (!hasAchievement119 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featKillPirateCannon));
        var makeText237: Text = Assets.makeText(str236, Text.COLORS.get("ST"), false, flow236);
        makeText237.maxWidthWanted = maxWidthWanted78;
        makeText237.onResize();
        if (!hasAchievement119) {
            flow236.alpha = 0.5;
        }
        }
        {
        var featWreckingballStrike: EAchievement = EAchievement.FEAT_WRECKINGBALL_STRIKE;
        var hasAchievement120: Bool = Achievements.hasAchievement(featWreckingballStrike);
        var flow237: h2d.Flow = new h2d.Flow(this.fContent);
        flow237.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow237.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile119: h2d.Tile;
        switch (featWreckingballStrike) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile119 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement120 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile119 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement120 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile119 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement120 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile119 = Assets.achievements.getTile((hasAchievement120 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement120 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile119 = Assets.achievements.getTile(Std.string(featWreckingballStrike) + (hasAchievement120 ? "" : "Off"));
        }
        var bitmap119: h2d.Bitmap = new h2d.Bitmap(tile119, flow237);
        var scaleX119: Float = this.get_pixelScale() * 0.5;
        bitmap119.scaleX = scaleX119;
        bitmap119.scaleY = scaleX119;
        var flow238: h2d.Flow = new h2d.Flow(flow237);
        flow238.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow238.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow238.set_isVertical(true);
        var maxWidthWanted79 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap119.tile.width * bitmap119.scaleX - flow237.horizontalSpacing);
        var str237: String = (!hasAchievement120 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featWreckingballStrike));
        var makeText238: Text = Assets.makeText(str237, null, true, flow238);
        makeText238.maxWidthWanted = maxWidthWanted79;
        makeText238.onResize();
        var str238: String = (!hasAchievement120 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featWreckingballStrike));
        var makeText239: Text = Assets.makeText(str238, Text.COLORS.get("ST"), false, flow238);
        makeText239.maxWidthWanted = maxWidthWanted79;
        makeText239.onResize();
        if (!hasAchievement120) {
            flow238.alpha = 0.5;
        }
        }
        {
        var featHandhookSpikes: EAchievement = EAchievement.FEAT_HANDHOOK_SPIKES;
        var hasAchievement121: Bool = Achievements.hasAchievement(featHandhookSpikes);
        var flow239: h2d.Flow = new h2d.Flow(this.fContent);
        flow239.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow239.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile120: h2d.Tile;
        switch (featHandhookSpikes) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile120 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement121 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile120 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement121 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile120 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement121 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile120 = Assets.achievements.getTile((hasAchievement121 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement121 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile120 = Assets.achievements.getTile(Std.string(featHandhookSpikes) + (hasAchievement121 ? "" : "Off"));
        }
        var bitmap120: h2d.Bitmap = new h2d.Bitmap(tile120, flow239);
        var scaleX120: Float = this.get_pixelScale() * 0.5;
        bitmap120.scaleX = scaleX120;
        bitmap120.scaleY = scaleX120;
        var flow240: h2d.Flow = new h2d.Flow(flow239);
        flow240.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow240.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow240.set_isVertical(true);
        var maxWidthWanted120 = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap120.tile.width * bitmap120.scaleX - flow239.horizontalSpacing);
        var str239: String = (!hasAchievement121 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featHandhookSpikes));
        var makeText240: Text = Assets.makeText(str239, null, true, flow240);
        makeText240.maxWidthWanted = maxWidthWanted120;
        makeText240.onResize();
        var str240: String = (!hasAchievement121 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featHandhookSpikes));
        var makeText241: Text = Assets.makeText(str240, Text.COLORS.get("ST"), false, flow240);
        makeText241.maxWidthWanted = maxWidthWanted120;
        makeText241.onResize();
        if (!hasAchievement121) {
            flow240.alpha = 0.5;
        }
        }
        {
        var featSharkWater: EAchievement = EAchievement.FEAT_SHARK_WATER;
        var hasAchievement122: Bool = Achievements.hasAchievement(featSharkWater);
        var flow241: h2d.Flow = new h2d.Flow(this.fContent);
        flow241.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        flow241.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var tile121: h2d.Tile;
        switch (featSharkWater) {
            case FEAT_ENDGAME_BOSSRUNE_1:
                tile121 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_1Off"), (hasAchievement122 ? 1 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_2:
                tile121 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_2Off"), (hasAchievement122 ? 2 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_3:
                tile121 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_3Off"), (hasAchievement122 ? 3 : 0), (null : libs.heaps.slib.TileFlipMode));
            case FEAT_ENDGAME_BOSSRUNE_4:
                tile121 = Assets.achievements.getTile((hasAchievement122 ? "FEAT_ENDGAME_BOSSRUNE" : "FEAT_ENDGAME_BOSSRUNE_4Off"), (hasAchievement122 ? 4 : 0), (null : libs.heaps.slib.TileFlipMode));
            default:
                tile121 = Assets.achievements.getTile(Std.string(featSharkWater) + (hasAchievement122 ? "" : "Off"));
        }
        var bitmap121: h2d.Bitmap = new h2d.Bitmap(tile121, flow241);
        var scaleX121: Float = this.get_pixelScale() * 0.5;
        bitmap121.scaleX = scaleX121;
        bitmap121.scaleY = scaleX121;
        var flow242: h2d.Flow = new h2d.Flow(flow241);
        flow242.set_paddingTop(-Std.int(this.get_pixelScale() * 3.0));
        flow242.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        flow242.set_isVertical(true);
        var maxWidthWanted121: Int = Std.int((cast(this.fContent.maxWidth, Int) : Int) - this.fContent.paddingLeft - this.fContent.paddingRight - bitmap121.tile.width * bitmap121.scaleX - flow241.horizontalSpacing);
        var str241: String = (!hasAchievement122 && false ? Lang.t.get("???", null) : Lang.getAchievementName(featSharkWater));
        var makeText242: Text = Assets.makeText(str241, null, true, flow242);
        makeText242.maxWidthWanted = maxWidthWanted121;
        makeText242.onResize();
        var str242: String = (!hasAchievement122 && false ? Lang.t.get("???", null) : Lang.getAchievementDesc(featSharkWater));
        var makeText243: Text = Assets.makeText(str242, Text.COLORS.get("ST"), false, flow242);
        makeText243.maxWidthWanted = maxWidthWanted121;
        makeText243.onResize();
        if (!hasAchievement122) {
            flow242.alpha = 0.5;
        }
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.curStatId = id;
        var fContent: h2d.Flow = this.fContent;
        fContent.y = 0.0;
        this.fStats.reflow();
        this.updateCursor(id);
        this.gt.alpha = 0.0;
        var value: Float = this.fContent.y + this.fContent.get_outerHeight();
        var alpha: Float = (this.contentMask.height < value ? 1.0 : 0.0);
        this.gb.alpha = alpha;
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.fContent.get_outerHeight() > this.contentMask.height));
        var sliderScroller: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller: UIBox = this.boxScroller;
        var value2: Float = boxScroller.hei + Std.int(boxScroller.padV * boxScroller.get_pixelScale()) * 2;
        var value3: Float = this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height);
        sliderScroller.y = boxScrollerY + value2 * -value3;
    }

    public function updateCursor(id: Int): Void {
        var xCursor: Float = this.selection.parent.globalToLocal(this.stats[id].localToGlobal(null)).x - Std.int(this.get_pixelScale() * 5.0);
        var y2: Float = this.selection.parent.globalToLocal(this.stats[id].localToGlobal(null)).y;
        var stat: Text = this.stats[id];
        var yCursor: Float = y2 + (Std.int(stat.get_textHeight() * stat.scaleY) >> 1);
        var selection: HSprite = this.selection;
        selection.x = xCursor;
        selection.y = yCursor;
    }

    public function moveRightPanel(down: Bool): Void {
        if (this.fContent.get_outerHeight() < this.contentMask.height) {
            return;
        }
        var slider: HSprite = this.sliderScroller;
        var boxY: Float = this.boxScroller.y;
        var boxScroller2: UIBox = this.boxScroller;
        var sliderY: Float = boxY + (boxScroller2.hei + Std.int(boxScroller2.padV * boxScroller2.get_pixelScale()) * 2) * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height));
        slider.y = sliderY;
        if (down) {
            var fContent2: h2d.Flow = this.fContent;
            var y2: Float = fContent2.y;
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var n: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks: Array<Int> = controller2.getCameraSticks(true);
            var negKey1: Int = 31;
            var posKey1: Int = 29;
            var deadZone1: Null<Float> = controller2.rightDeadZone;
            var axisValue: Float = controller2.axisValue(negKey1, posKey1, cameraSticks, deadZone1, n);
            var value: Float;
            if (axisValue != 0.0) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var n2: Int;
                n2 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller3.getCameraSticks(true);
                var negKey2: Int = 31;
                var posKey2: Int = 29;
                var deadZone2: Null<Float> = controller3.rightDeadZone;
                var axisValue2: Float = controller3.axisValue(negKey2, posKey2, cameraSticks2, deadZone2, n2);
                value = -axisValue2 * 5.0;
            } else {
                value = 5.0;
            }
            var moved1: Float = (y2 - Std.int(this.get_pixelScale() * value) * this.tmod);
            fContent2.y = moved1;
        } else {
            var fContent3: h2d.Flow = this.fContent;
            var y3: Float = fContent3.y;
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var n3: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller4.getCameraSticks(true);
            var negKey3: Int = 31;
            var posKey3: Int = 29;
            var deadZone3: Null<Float> = controller4.rightDeadZone;
            var axisValue3: Float = controller4.axisValue(negKey3, posKey3, cameraSticks3, deadZone3, n3);
            var value2: Float;
            if (axisValue3 != 0.0) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var n4: Int;
                n4 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks4: Array<Int>;
                cameraSticks4 = controller5.getCameraSticks(true);
                var negKey4: Int = 31;
                var posKey4: Int = 29;
                var deadZone4: Null<Float> = controller5.rightDeadZone;
                var axisValue4: Float = controller5.axisValue(negKey4, posKey4, cameraSticks4, deadZone4, n4);
                value2 = axisValue4 * 5.0;
            } else {
                value2 = 5.0;
            }
            var moved2: Float = (y3 + Std.int(this.get_pixelScale() * value2) * this.tmod);
            fContent3.y = moved2;
        }
        if (this.fContent.y > 0.0) {
            var fContent4: h2d.Flow = this.fContent;
            fContent4.y = 0.0;
        }
        if ((this.fContent.y + this.fContent.get_outerHeight()) < this.contentMask.height) {
            var fContent5: h2d.Flow = this.fContent;
            var moved3: Float = this.contentMask.height - this.fContent.get_outerHeight();
            fContent5.y = moved3;
        }
        this.gt.alpha = (this.fContent.y < 0.0 ? 1.0 : 0.0);
        this.gb.alpha = ((this.fContent.y + this.fContent.get_outerHeight()) > this.contentMask.height ? 1.0 : 0.0);

        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.sliderScroller.y; }, function(_setV: Dynamic) {
        var arg0SliderScroller: HSprite = this.sliderScroller;
        arg0SliderScroller.y = cast(_setV, Float);
    }, null, this.boxScroller.y + ({ var boxScroller3: UIBox = this.boxScroller; boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2; }) * -(this.fContent.y / (this.fContent.get_outerHeight() - this.contentMask.height)), 200.0);
    }

    public override function onResize(): Void {
        super.onResize();
        this.fStats.reflow();
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = paddingBottom;
        this.title.onResize();
        var line2: HSprite = this.line;
        var fStatsMinWidth: Null<Int> = this.fStats.minWidth;
        var value: Float = this.get_pixelScale() * 12.0;
        var n: Int = cast(fStatsMinWidth, Int) - Std.int(value);
        var line3: HSprite = this.line;
        var iPoint: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData.x, frameData.y);
            line3.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivotA: SpritePivot = line3.pivot;
            if (!pivotA.isUndefined && !pivotA.usingFactor) {
                iPoint.x = -Std.int(line3.pivot.coordX + realX2);
                iPoint.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                var pivotB: SpritePivot = line3.pivot;
                if (!pivotB.isUndefined && pivotB.usingFactor) {
                    iPoint.x = -Std.int(realWid * line3.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivotC: SpritePivot = line3.pivot;
            if (!pivotC.isUndefined && !pivotC.usingFactor) {
                iPoint.x = -Std.int(line3.pivot.coordX);
                iPoint.y = -Std.int(line3.pivot.coordY);
            } else {
                var pivotD: SpritePivot = line3.pivot;
                if (!pivotD.isUndefined && pivotD.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = iPoint.x;
        line3.rawTile.dy = iPoint.y;
        line2.scaleX = n / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.scaleY = pixelScale;
        this.fb.reflow();
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var fb2: FlowBox = this.fb;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbBox: UIBox = this.fb.box;
        var x: Float = Std.int(customStageWidth - (fbBox.wid + Std.int(fbBox.padH * fbBox.get_pixelScale()) * 2)) >> 1;
        var y: Int = Std.int(this.get_pixelScale() * 20.0);
        fb2.x = x;
        fb2.y = y;
        var interactive2: h2d.Interactive = this.interactive;
        var contentMaskWidth: Int = this.contentMask.width;
        interactive2.width = contentMaskWidth;
        var interactive3: h2d.Interactive = this.interactive;
        var contentMaskHeight: Int = this.contentMask.height;
        interactive3.height = contentMaskHeight;
        var selection: HSprite = this.selection;
        var pixelScale2: Float = this.get_pixelScale();
        selection.scaleX = pixelScale2;
        selection.scaleY = pixelScale2;
        this.select(this.curStatId);
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), this.contentMask.height * 0.9);
        var boxScroller2: UIBox = this.boxScroller;
        var contentMaskWidth2: Int = this.contentMask.width;
        var boxScroller3: UIBox = this.boxScroller;
        var value2: Float = (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) * 1.5;
        var x2: Float = contentMaskWidth2 - value2;
        boxScroller2.x = x2;
        boxScroller2.y = this.contentMask.height * 0.05;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale3: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale3;
        sliderScroller2.scaleY = pixelScale3;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller4: UIBox = this.boxScroller;
        var x3: Float = boxScrollerX + (boxScroller4.wid + Std.int(boxScroller4.padH * boxScroller4.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x3;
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
        super.update();
        if (this.controller != null) {
            var isPressedDir: Bool;
            if (this.curStatId < this.stats.length - 1) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var rtInputAction345: Int = 12;
                var isDownDir: Bool = controller5.isDownDir(12);
                isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                var rtInputAction2596: Int = 12;
                isPressedDir = controller6.isPressedDir(12);
            }
            if (isPressedDir) {
                this.select(this.curStatId + 1);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var isPressedDir2: Bool;
            if (this.curStatId > 0) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var rtInputAction5237: Int = 10;
                var isDownDir2: Bool = controller7.isDownDir(10);
                isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var rtInputAction7493: Int = 10;
                isPressedDir2 = controller8.isPressedDir(10);
            }
            if (isPressedDir2) {
                this.select(this.curStatId - 1);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction9984: Int = 12;
            var isDownDir3: Bool = controller9.isDownDir(12);
            var flag: Bool;
            if (!isDownDir3) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var rtInputAction12106: Int = 10;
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
                        var cdList: Array<CdInst>;
                        cdList = cast cd6.cdList;
                        cd6.cdList.remove(item);
                        item.frames = 0.0;
                        item.cb = null;
                        var k2: Int;
                        k2 = item.k;
                        cd6.fastCheck.remove(item.k);
                        break;
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction15013: Int = 27;
            var isDown: Bool = controller10.isDown(27);
            var flag2: Bool;
            if (!isDown) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var n: Int;
                n = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int>;
                cameraSticks = controller3.getCameraSticks(true);
                var rightDeadZone2: Null<Float>;
                rightDeadZone2 = controller3.rightDeadZone;
                var axisValue: Float = controller3.axisValue(31, 29, cameraSticks, rightDeadZone2, n);
                flag2 = axisValue < 0.0;
            } else {
                flag2 = true;
            }
            if (flag2) {
                this.moveRightPanel(true);
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction23790: Int = 26;
            var isDown2: Bool = controller11.isDown(26);
            var flag3: Bool;
            if (!isDown2) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var n2: Int;
                n2 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller4.getCameraSticks(true);
                var rightDeadZone3: Null<Float>;
                rightDeadZone3 = controller4.rightDeadZone;
                var axisValue2: Float = controller4.axisValue(31, 29, cameraSticks2, rightDeadZone3, n2);
                flag3 = axisValue2 > 0.0;
            } else {
                flag3 = true;
            }
            if (flag3) {
                this.moveRightPanel(false);
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction32633: Int = 16;
            var isPressed: Bool = controller12.isPressed(16);
            if (isPressed) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1);

                this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(alpha: Dynamic): Void { this.fControlLabel.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);

                this.tw.create_(function(): Dynamic { return this.fb.y; }, function(alpha: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(alpha, Float);
    }, null, this.fb.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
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
        var value: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var value2: Float = 0.2 * Math.cos(value * cast(v02, Float));
        this.selection.alpha = 0.8 + value2;
    }
}
