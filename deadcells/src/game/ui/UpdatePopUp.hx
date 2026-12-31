// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.StdUtils.ArrayStd;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class UpdatePopUp extends Process {
    public var blackBG: HSprite;
    public var fb: FlowBox;
    public var title: Text;
    public var text: Text;
    public var line: HSprite;
    public var bmp: h2d.Bitmap;
    public var fControl: h2d.Flow;
    public var clYes: ControlLabel;
    public var leftCorner: HSprite;
    public var rightCornerTop: HSprite;
    public var rightCornerBot: HSprite;
    public var rightMidSprites: Array<HSprite>;
    public var controller: tool.Controller.ControllerAccess;
    public var from: Process;
    public var validSfx: hxd.res.Sound;
    public var closing: Bool;

    public function new(from: Process, validSfx: hxd.res.Sound) {
        inline function setBoxY(o: FlowBox, v: Float): Void {
            o.y = v;
        }
        inline function setSprY(o: HSprite, v: Float): Void {
            o.y = v;
        }
        inline function boxHeight(b: UIBox): Int {
            return b.hei + Std.int(b.padV * b.get_pixelScale()) * 2;
        }
        inline function setPos(o: h2d.Flow, x: Float, y: Float): Void {
            o.x = x;
            o.y = y;
        }
        this.closing = false;
        super(Main.ME);
        this.from = from;
        this.validSfx = ((validSfx == null ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound) : validSfx));
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MAX);
        this.controller = Boot.ME.controller.createAccess("updatePopUp", true);
        if (from != null) {
            from.blur();
        }
        var zzSmooth0: Null<Bool> = null;
        var zzParent0: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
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
        this.blackBG.alpha = 0.8;
        this.fb = FlowBox.createBoxValidation(this.root, cast 10, cast 10, true, true);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.fb.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.fb.padBot = cast 30;
        this.title = Assets.makeText(GetText.inlineL113(Lang.t, "UPDATE_POPUP_TITLE", null), 16777215, true, this.fb);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 4.0));
        var zzSmooth1: Null<Bool> = null;
        var fb2: h2d.Object = this.fb;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fb2 != null) {
            fb2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.line = hSprite2;
        this.line.alpha = 0.2;
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 4.0));
        var titleLib: SpriteLib = Assets.lib.get("atlas/titleScreen.atlas");
        var bmpParent: FlowBox = this.fb;
        this.bmp = new h2d.Bitmap(titleLib.getTile("updateBanner", 0, 0.0, 0.0), bmpParent);
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.text = Assets.makeText(GetText.inlineL113(Lang.t, "UPDATE_POPUP_DESC", null), 13421772, false, this.fb);
        this.text.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.fControl = new h2d.Flow(null);
        var noLabel: String = "";
        this.clYes = new ControlLabel([14], noLabel, null, null, null, null);
        this.clYes.set_enableInteractive(true);
        this.clYes.interactive.set_cursor(hxd.Cursor.Button);
        this.clYes.interactive.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            Audio.ME.playUIEvent(this.validSfx, null);
            this.close();
        }
    };
        this.fControl.addChild(this.clYes);
        this.fControl.onBeforeReflow = () -> this.clYes.reflow();
        this.fControl.onAfterReflow = function() {
        var arg0FControl: h2d.Flow = this.fControl;
        setPos(arg0FControl, (this.fb.get_outerWidth() - this.fControl.get_outerWidth() >> 1), (boxHeight(this.fb.box) - this.fControl.get_outerHeight()) - (Std.int(this.get_pixelScale() * 4.0)));
    };
        this.fb.addChild(this.fControl);
        this.fb.getProperties(this.fControl).set_isAbsolute(true);
        var zzSmooth3: Null<Bool> = null;
        var zzParent1: h2d.Object = null;
        var hSprite3: HSprite = new HSprite(Assets.ui, "leftCorner", 0);
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite3.smooth = zzSmooth3;
        }
        this.leftCorner = hSprite3;
        this.root.addChildAt(this.leftCorner, 2);
        var zzSmooth4: Null<Bool> = null;
        var zzParent2: h2d.Object = null;
        var hSprite4: HSprite = new HSprite(Assets.ui, "rightCorner", 0);
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.rightCornerTop = hSprite4;
        this.root.addChildAt(this.rightCornerTop, 2);
        var zzParent3: h2d.Object = null;
        var hSprite5: HSprite = new HSprite(Assets.ui, "rightCorner_bot", 0);
        if (zzParent3 != null) {
            zzParent3.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite5.smooth = zzSmooth4;
        }
        this.rightCornerBot = hSprite5;
        this.root.addChildAt(this.rightCornerBot, 2);
        this.rightMidSprites = ([] : Array<HSprite>);
        this.onResize();
        var fb3: FlowBox = this.fb;
        setBoxY(fb3, fb3.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));

        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), 200.0);
        var leftCorner: HSprite = this.leftCorner;
        setSprY(leftCorner, leftCorner.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));

        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.leftCorner.y; }, function(_setV: Dynamic) {
        var arg0LeftCorner: HSprite = this.leftCorner;
        arg0LeftCorner.y = cast(_setV, Float);
    }, null, this.leftCorner.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), 200.0);
        var rightCornerTop: HSprite = this.rightCornerTop;
        setSprY(rightCornerTop, rightCornerTop.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));

        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.rightCornerTop.y; }, function(_setV: Dynamic) {
        var arg0RightCornerTop: HSprite = this.rightCornerTop;
        arg0RightCornerTop.y = cast(_setV, Float);
    }, null, this.rightCornerTop.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), 200.0);
        var rightCornerBot: HSprite = this.rightCornerBot;
        setSprY(rightCornerBot, rightCornerBot.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));

        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.rightCornerBot.y; }, function(_setV: Dynamic) {
        var arg0RightCornerBot: HSprite = this.rightCornerBot;
        arg0RightCornerBot.y = cast(_setV, Float);
    }, null, this.rightCornerBot.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), 200.0);
        for (spr in this.rightMidSprites) {
            setSprY(spr, spr.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()));

            _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.y; }, function(_setV: Dynamic) {
        spr.y = cast(_setV, Float);
    }, null, spr.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), 200.0);
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        var customStageWidth: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        blackBG2.scaleX = customStageWidth;
        var blackBG3: HSprite = this.blackBG;
        var customStageHeight: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight = hxd.Window.getInstance().get_height();
        }
        blackBG3.scaleY = customStageHeight;
        var customStageWidth2: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth2 = hxd.Window.getInstance().get_width();
        }
        var s: Float = customStageWidth2 * 0.4 / this.bmp.tile.width;
        var bmp: h2d.Bitmap = this.bmp;
        bmp.scaleX = s;
        bmp.scaleY = s;
        var line2: HSprite = this.line;
        var customStageWidth3: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth3 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth3 = hxd.Window.getInstance().get_width();
        }
        line2.scaleX = customStageWidth3 * 0.4;
        var line3: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line3.scaleY = pixelScale;
        this.title.onResize();
        this.text.onResize();
        var customStageWidth4: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth4 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth4 = hxd.Window.getInstance().get_width();
        }
        var scale: Float = 2.0 * (customStageWidth4 / 1920.0);
        var leftCorner2: HSprite = this.leftCorner;
        leftCorner2.scaleX = scale;
        leftCorner2.scaleY = scale;
        var rightCornerTop2: HSprite = this.rightCornerTop;
        rightCornerTop2.scaleX = scale;
        rightCornerTop2.scaleY = scale;
        var rightCornerBot2: HSprite = this.rightCornerBot;
        rightCornerBot2.scaleX = scale;
        rightCornerBot2.scaleY = scale;
        var leftCorner3: HSprite = this.leftCorner;
        var iPoint: h2d.col.IPoint;
        if (!leftCorner3.destroyed && leftCorner3.lib != null && leftCorner3.groupName != null && leftCorner3.frameData != null) {
            var frameData2: FrameData = leftCorner3.frameData;
            leftCorner3.rawTile.setPosition(frameData2.x, frameData2.y);
            leftCorner3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            if (leftCorner3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(leftCorner3.pivot.coordX + realX2);
                iPoint.y = -Std.int(leftCorner3.pivot.coordY + realY2);
            } else {
                if (leftCorner3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid2 * leftCorner3.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * leftCorner3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = leftCorner3.rawTile.width;
            var rawTileHeight: Float = leftCorner3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (leftCorner3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(leftCorner3.pivot.coordX);
                iPoint.y = -Std.int(leftCorner3.pivot.coordY);
            } else {
                if (leftCorner3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * leftCorner3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * leftCorner3.pivot.centerFactorY);
                }
            }
        }
        leftCorner3.rawTile.dx = iPoint.x;
        leftCorner3.rawTile.dy = iPoint.y;
        var leftCornerWidth: Float = leftCorner3.rawTile.width * this.leftCorner.scaleX;
        var leftCorner4: HSprite = this.leftCorner;
        var iPoint2: h2d.col.IPoint;
        if (!leftCorner4.destroyed && leftCorner4.lib != null && leftCorner4.groupName != null && leftCorner4.frameData != null) {
            var frameData3: FrameData = leftCorner4.frameData;
            leftCorner4.rawTile.setPosition(frameData3.x, frameData3.y);
            leftCorner4.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            if (leftCorner4.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(leftCorner4.pivot.coordX + realX3);
                iPoint2.y = -Std.int(leftCorner4.pivot.coordY + realY3);
            } else {
                if (leftCorner4.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(realWid3 * leftCorner4.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * leftCorner4.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = leftCorner4.rawTile.width;
            var rawTileHeight2: Float = leftCorner4.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            if (leftCorner4.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(leftCorner4.pivot.coordX);
                iPoint2.y = -Std.int(leftCorner4.pivot.coordY);
            } else {
                if (leftCorner4.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(rawTileWidth2 * leftCorner4.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * leftCorner4.pivot.centerFactorY);
                }
            }
        }
        leftCorner4.rawTile.dx = iPoint2.x;
        leftCorner4.rawTile.dy = iPoint2.y;
        var leftCornerHeight: Float = leftCorner4.rawTile.height * this.leftCorner.scaleY;
        var rightCornerTop3: HSprite = this.rightCornerTop;
        var iPoint3: h2d.col.IPoint;
        if (!rightCornerTop3.destroyed && rightCornerTop3.lib != null && rightCornerTop3.groupName != null && rightCornerTop3.frameData != null) {
            var frameData4: FrameData = rightCornerTop3.frameData;
            rightCornerTop3.rawTile.setPosition(frameData4.x, frameData4.y);
            rightCornerTop3.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            if (rightCornerTop3.pivot.isUsingCoord()) {
                iPoint3.x = -Std.int(rightCornerTop3.pivot.coordX + realX4);
                iPoint3.y = -Std.int(rightCornerTop3.pivot.coordY + realY4);
            } else {
                if (rightCornerTop3.pivot.isUsingFactor()) {
                    iPoint3.x = -Std.int(realWid4 * rightCornerTop3.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * rightCornerTop3.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = rightCornerTop3.rawTile.width;
            var rawTileHeight3: Float = rightCornerTop3.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            if (rightCornerTop3.pivot.isUsingCoord()) {
                iPoint3.x = -Std.int(rightCornerTop3.pivot.coordX);
                iPoint3.y = -Std.int(rightCornerTop3.pivot.coordY);
            } else {
                if (rightCornerTop3.pivot.isUsingFactor()) {
                    iPoint3.x = -Std.int(rawTileWidth3 * rightCornerTop3.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * rightCornerTop3.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop3.rawTile.dx = iPoint3.x;
        rightCornerTop3.rawTile.dy = iPoint3.y;
        var rightCornerTopWidth: Float = rightCornerTop3.rawTile.width * this.rightCornerTop.scaleX;
        var rightCornerTop4: HSprite = this.rightCornerTop;
        var iPoint4: h2d.col.IPoint;
        if (!rightCornerTop4.destroyed && rightCornerTop4.lib != null && rightCornerTop4.groupName != null && rightCornerTop4.frameData != null) {
            var frameData5: FrameData = rightCornerTop4.frameData;
            rightCornerTop4.rawTile.setPosition(frameData5.x, frameData5.y);
            rightCornerTop4.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            iPoint4 = new h2d.col.IPoint();
            if (rightCornerTop4.pivot.isUsingCoord()) {
                iPoint4.x = -Std.int(rightCornerTop4.pivot.coordX + realX5);
                iPoint4.y = -Std.int(rightCornerTop4.pivot.coordY + realY5);
            } else {
                if (rightCornerTop4.pivot.isUsingFactor()) {
                    iPoint4.x = -Std.int(realWid5 * rightCornerTop4.pivot.centerFactorX + realX5);
                    iPoint4.y = -Std.int(realHei5 * rightCornerTop4.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = rightCornerTop4.rawTile.width;
            var rawTileHeight4: Float = rightCornerTop4.rawTile.height;
            iPoint4 = new h2d.col.IPoint();
            if (rightCornerTop4.pivot.isUsingCoord()) {
                iPoint4.x = -Std.int(rightCornerTop4.pivot.coordX);
                iPoint4.y = -Std.int(rightCornerTop4.pivot.coordY);
            } else {
                if (rightCornerTop4.pivot.isUsingFactor()) {
                    iPoint4.x = -Std.int(rawTileWidth4 * rightCornerTop4.pivot.centerFactorX);
                    iPoint4.y = -Std.int(rawTileHeight4 * rightCornerTop4.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop4.rawTile.dx = iPoint4.x;
        rightCornerTop4.rawTile.dy = iPoint4.y;
        var rightCornerTopHeight: Float = rightCornerTop4.rawTile.height * this.rightCornerTop.scaleY;
        var rightCornerBot3: HSprite = this.rightCornerBot;
        var iPoint5: h2d.col.IPoint;
        if (!rightCornerBot3.destroyed && rightCornerBot3.lib != null && rightCornerBot3.groupName != null && rightCornerBot3.frameData != null) {
            var frameData6: FrameData = rightCornerBot3.frameData;
            rightCornerBot3.rawTile.setPosition(frameData6.x, frameData6.y);
            rightCornerBot3.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            iPoint5 = new h2d.col.IPoint();
            if (rightCornerBot3.pivot.isUsingCoord()) {
                iPoint5.x = -Std.int(rightCornerBot3.pivot.coordX + realX6);
                iPoint5.y = -Std.int(rightCornerBot3.pivot.coordY + realY6);
            } else {
                if (rightCornerBot3.pivot.isUsingFactor()) {
                    iPoint5.x = -Std.int(realWid6 * rightCornerBot3.pivot.centerFactorX + realX6);
                    iPoint5.y = -Std.int(realHei6 * rightCornerBot3.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = rightCornerBot3.rawTile.width;
            var rawTileHeight5: Float = rightCornerBot3.rawTile.height;
            iPoint5 = new h2d.col.IPoint();
            if (rightCornerBot3.pivot.isUsingCoord()) {
                iPoint5.x = -Std.int(rightCornerBot3.pivot.coordX);
                iPoint5.y = -Std.int(rightCornerBot3.pivot.coordY);
            } else {
                if (rightCornerBot3.pivot.isUsingFactor()) {
                    iPoint5.x = -Std.int(rawTileWidth5 * rightCornerBot3.pivot.centerFactorX);
                    iPoint5.y = -Std.int(rawTileHeight5 * rightCornerBot3.pivot.centerFactorY);
                }
            }
        }
        rightCornerBot3.rawTile.dx = iPoint5.x;
        rightCornerBot3.rawTile.dy = iPoint5.y;
        var rightCornerBotWidth: Float = rightCornerBot3.rawTile.width * this.rightCornerBot.scaleX;
        var rightCornerBot4: HSprite = this.rightCornerBot;
        var iPoint6: h2d.col.IPoint;
        if (!rightCornerBot4.destroyed && rightCornerBot4.lib != null && rightCornerBot4.groupName != null && rightCornerBot4.frameData != null) {
            var frameData7: FrameData = rightCornerBot4.frameData;
            rightCornerBot4.rawTile.setPosition(frameData7.x, frameData7.y);
            rightCornerBot4.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            iPoint6 = new h2d.col.IPoint();
            if (rightCornerBot4.pivot.isUsingCoord()) {
                iPoint6.x = -Std.int(rightCornerBot4.pivot.coordX + realX7);
                iPoint6.y = -Std.int(rightCornerBot4.pivot.coordY + realY7);
            } else {
                if (rightCornerBot4.pivot.isUsingFactor()) {
                    iPoint6.x = -Std.int(realWid7 * rightCornerBot4.pivot.centerFactorX + realX7);
                    iPoint6.y = -Std.int(realHei7 * rightCornerBot4.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = rightCornerBot4.rawTile.width;
            var rawTileHeight6: Float = rightCornerBot4.rawTile.height;
            iPoint6 = new h2d.col.IPoint();
            if (rightCornerBot4.pivot.isUsingCoord()) {
                iPoint6.x = -Std.int(rightCornerBot4.pivot.coordX);
                iPoint6.y = -Std.int(rightCornerBot4.pivot.coordY);
            } else {
                if (rightCornerBot4.pivot.isUsingFactor()) {
                    iPoint6.x = -Std.int(rawTileWidth6 * rightCornerBot4.pivot.centerFactorX);
                    iPoint6.y = -Std.int(rawTileHeight6 * rightCornerBot4.pivot.centerFactorY);
                }
            }
        }
        rightCornerBot4.rawTile.dx = iPoint6.x;
        rightCornerBot4.rawTile.dy = iPoint6.y;
        var rightCornerBotHeight: Float = rightCornerBot4.rawTile.height * this.rightCornerBot.scaleY;
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var customStageWidth5: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth5 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth5 = hxd.Window.getInstance().get_width();
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(customStageWidth5 * 0.45)));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        var customStageWidth6: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth6 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth6 = hxd.Window.getInstance().get_width();
        }
        var x: Float = customStageWidth6 - this.fb.get_outerWidth() >> 1;
        var customStageHeight2: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight2 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight2 = hxd.Window.getInstance().get_height();
        }
        var y: Float = (customStageHeight2 - this.fb.get_outerHeight() >> 1) + rightCornerTopHeight / 2.5;
        fb4.x = x;
        fb4.y = y;
        this.fControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * 20.0));
        this.fControl.reflow();
        var leftCorner5: HSprite = this.leftCorner;
        leftCorner5.x = this.fb.x - leftCornerWidth * 0.31;
        leftCorner5.y = this.fb.y - leftCornerHeight * 0.53;
        var rightCornerTop5: HSprite = this.rightCornerTop;
        var value: Float = this.fb.x + this.fb.get_outerWidth();
        rightCornerTop5.x = value - rightCornerTopWidth * 0.7;
        rightCornerTop5.y = this.fb.y - rightCornerTopHeight * 0.83;
        var rightCornerBot5: HSprite = this.rightCornerBot;
        var x2: Float = this.rightCornerTop.x + rightCornerTopWidth * 0.607;
        var y2: Float = this.fb.y + this.fb.get_outerHeight();
        rightCornerBot5.x = x2;
        rightCornerBot5.y = y2;
        this.fillScrollSprites();
    }

    public function fillScrollSprites(): Void {
        for (s in this.rightMidSprites) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
        this.rightMidSprites = ([] : Array<HSprite>);
        var scale: Float = 2.0 * (((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) / 1920.0);
        var tolerance: Int = Std.int(this.get_pixelScale() * 5.0);
        var rightCornerTop2: HSprite = this.rightCornerTop;
        var iPoint: h2d.col.IPoint;
        if (!rightCornerTop2.destroyed && rightCornerTop2.lib != null && rightCornerTop2.groupName != null && rightCornerTop2.frameData != null) {
            var frameData2: FrameData = rightCornerTop2.frameData;
            rightCornerTop2.rawTile.setPosition(frameData2.x, frameData2.y);
            rightCornerTop2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var checkedPivot = rightCornerTop2.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                iPoint.x = -Std.int(rightCornerTop2.pivot.coordX + realX2);
                iPoint.y = -Std.int(rightCornerTop2.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = rightCornerTop2.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * rightCornerTop2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * rightCornerTop2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = rightCornerTop2.rawTile.width;
            var rawTileHeight: Float = rightCornerTop2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var checkedPivot3 = rightCornerTop2.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                iPoint.x = -Std.int(rightCornerTop2.pivot.coordX);
                iPoint.y = -Std.int(rightCornerTop2.pivot.coordY);
            } else {
                var checkedPivot4 = rightCornerTop2.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * rightCornerTop2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * rightCornerTop2.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop2.rawTile.dx = iPoint.x;
        rightCornerTop2.rawTile.dy = iPoint.y;
        var rightCornerTopWidth: Float = rightCornerTop2.rawTile.width * this.rightCornerTop.scaleX;
        var rightCornerTop3: HSprite = this.rightCornerTop;
        var iPoint2: h2d.col.IPoint;
        if (!rightCornerTop3.destroyed && rightCornerTop3.lib != null && rightCornerTop3.groupName != null && rightCornerTop3.frameData != null) {
            var frameData3: FrameData = rightCornerTop3.frameData;
            rightCornerTop3.rawTile.setPosition(frameData3.x, frameData3.y);
            rightCornerTop3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei4: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot5 = rightCornerTop3.pivot;
            if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                iPoint2.x = -Std.int(rightCornerTop3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(rightCornerTop3.pivot.coordY + realY3);
            } else {
                var checkedPivot6 = rightCornerTop3.pivot;
                if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * rightCornerTop3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei4 * rightCornerTop3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = rightCornerTop3.rawTile.width;
            var rawTileHeight2: Float = rightCornerTop3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var checkedPivot7 = rightCornerTop3.pivot;
            if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                iPoint2.x = -Std.int(rightCornerTop3.pivot.coordX);
                iPoint2.y = -Std.int(rightCornerTop3.pivot.coordY);
            } else {
                var checkedPivot8 = rightCornerTop3.pivot;
                if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * rightCornerTop3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * rightCornerTop3.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop3.rawTile.dx = iPoint2.x;
        rightCornerTop3.rawTile.dy = iPoint2.y;
        var rightCornerTopHeight: Float = rightCornerTop3.rawTile.height * this.rightCornerTop.scaleY;
        var rightCornerBot2: HSprite = this.rightCornerBot;
        var iPoint3: h2d.col.IPoint;
        if (!rightCornerBot2.destroyed && rightCornerBot2.lib != null && rightCornerBot2.groupName != null && rightCornerBot2.frameData != null) {
            var frameData4: FrameData = rightCornerBot2.frameData;
            rightCornerBot2.rawTile.setPosition(frameData4.x, frameData4.y);
            rightCornerBot2.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei5: Float = frameData4.realHei;
            iPoint3 = new h2d.col.IPoint();
            var checkedPivot9 = rightCornerBot2.pivot;
            if (!checkedPivot9.isUndefined && !checkedPivot9.usingFactor) {
                iPoint3.x = -Std.int(rightCornerBot2.pivot.coordX + realX4);
                iPoint3.y = -Std.int(rightCornerBot2.pivot.coordY + realY4);
            } else {
                var checkedPivot10 = rightCornerBot2.pivot;
                if (!checkedPivot10.isUndefined && checkedPivot10.usingFactor) {
                    iPoint3.x = -Std.int(realWid4 * rightCornerBot2.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei5 * rightCornerBot2.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = rightCornerBot2.rawTile.width;
            var rawTileHeight3: Float = rightCornerBot2.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            var checkedPivot11 = rightCornerBot2.pivot;
            if (!checkedPivot11.isUndefined && !checkedPivot11.usingFactor) {
                iPoint3.x = -Std.int(rightCornerBot2.pivot.coordX);
                iPoint3.y = -Std.int(rightCornerBot2.pivot.coordY);
            } else {
                var checkedPivot12 = rightCornerBot2.pivot;
                if (!checkedPivot12.isUndefined && checkedPivot12.usingFactor) {
                    iPoint3.x = -Std.int(rawTileWidth3 * rightCornerBot2.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * rightCornerBot2.pivot.centerFactorY);
                }
            }
        }
        rightCornerBot2.rawTile.dx = iPoint3.x;
        rightCornerBot2.rawTile.dy = iPoint3.y;
        var rightCornerBotHeight: Float = rightCornerBot2.rawTile.height * this.rightCornerBot.scaleY;
        var posX: Float = this.rightCornerTop.x + rightCornerTopWidth * 0.65;
        var startY: Float = this.rightCornerTop.y + rightCornerTopHeight * 0.965;
        var endY: Float = this.fb.y + this.fb.get_outerHeight() - rightCornerBotHeight * 0.8;
        var spriteNames: Array<String> = ["mid_big", "mid_medium", "mid_small", "mid_verySmall"];
        var spriteHeights: Array<Float> = ([] : Array<Float>);
        for (name in spriteNames) {
            var zzSmooth5: Null<Bool> = null;
            var zzParent4: h2d.Object = null;
            var spr: HSprite = new HSprite(Assets.ui, name, 0);
            if (zzParent4 != null) {
                zzParent4.addChild(spr);
            }
            var sprPivot: SpritePivot = spr.pivot;
            sprPivot.centerFactorX = 0.0;
            sprPivot.centerFactorY = 0.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            if (zzSmooth5 != null) {
                spr.smooth = zzSmooth5;
            }
            var iPoint4: h2d.col.IPoint;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
                var sprFrameData: FrameData = spr.frameData;
                spr.rawTile.setPosition(sprFrameData.x, sprFrameData.y);
                spr.rawTile.setSize(sprFrameData.wid, sprFrameData.hei);
                var realX5: Float = sprFrameData.realX;
                var realY5: Float = sprFrameData.realY;
                var realWid5: Float = sprFrameData.realWid;
                var realHei3: Float = sprFrameData.realHei;
                iPoint4 = new h2d.col.IPoint();
                var checkedPivot13 = spr.pivot;
                if (!checkedPivot13.isUndefined && !checkedPivot13.usingFactor) {
                    iPoint4.x = -Std.int(spr.pivot.coordX + realX5);
                    iPoint4.y = -Std.int(spr.pivot.coordY + realY5);
                } else {
                    var checkedPivot14 = spr.pivot;
                    if (!checkedPivot14.isUndefined && checkedPivot14.usingFactor) {
                        iPoint4.x = -Std.int(realWid5 * spr.pivot.centerFactorX + realX5);
                        iPoint4.y = -Std.int(realHei3 * spr.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                var rawTileWidth4: Float = spr.rawTile.width;
                var rawTileHeight4: Float = spr.rawTile.height;
                iPoint4 = new h2d.col.IPoint();
                var checkedPivot15 = spr.pivot;
                if (!checkedPivot15.isUndefined && !checkedPivot15.usingFactor) {
                    iPoint4.x = -Std.int(spr.pivot.coordX);
                    iPoint4.y = -Std.int(spr.pivot.coordY);
                } else {
                    var checkedPivot16 = spr.pivot;
                    if (!checkedPivot16.isUndefined && checkedPivot16.usingFactor) {
                        iPoint4.x = -Std.int(rawTileWidth4 * spr.pivot.centerFactorX);
                        iPoint4.y = -Std.int(rawTileHeight4 * spr.pivot.centerFactorY);
                    }
                }
            }
            spr.rawTile.dx = iPoint4.x;
            spr.rawTile.dy = iPoint4.y;
            spriteHeights.push(spr.rawTile.height * scale);
        }
        var curPosY: Float = startY;
        while (curPosY < endY) {
            var maxHeight: Float = endY - curPosY + tolerance;
            var i: Int = 0;
            var usableSpriteNames: Array<String> = ([] : Array<String>);
            while (i < spriteNames.length) {
                var height: Float = spriteHeights[i];
                if (maxHeight >= height) {
                    usableSpriteNames.push(spriteNames[i]);
                }
                i++;
            }
            var assetsUi: SpriteLib = Assets.ui;
            var random: Dynamic = ArrayStd.getRandom((cast usableSpriteNames : Array<Dynamic>), null);
            var random3: String = (random == null ? null : Std.string(random));
            var rnd: Int->Int = null;
            var zzSmooth6: Null<Bool> = null;
            var zzParent5: h2d.Object = null;
            var frame: Int = 0;
            if (random3 == null || frame < 0 || !assetsUi.groups.exists(random3) || (assetsUi.groups.get(random3) : LibGroup).frames.length <= frame) {
                throw "Unknown group " + random3;
            }
            var currentGroup: LibGroup = (random3 == null ? assetsUi.currentGroup : assetsUi.groups.get(random3));
            var n: Null<Int> = (rnd == null ? Std.random : rnd)(currentGroup.frames.length);
            var spr1: HSprite = new HSprite(assetsUi, random3, n);
            if (zzParent5 != null) {
                zzParent5.addChild(spr1);
            }
            var spr1Pivot: SpritePivot = spr1.pivot;
            spr1Pivot.centerFactorX = 0.0;
            spr1Pivot.centerFactorY = 0.0;
            spr1Pivot.usingFactor = true;
            spr1Pivot.isUndefined = false;
            if (zzSmooth6 != null) {
                spr1.smooth = zzSmooth6;
            }
            spr1.scaleX = scale;
            spr1.scaleY = scale;
            spr1.x = posX;
            spr1.y = curPosY;
            this.rightMidSprites.push(spr1);
            this.root.addChildAt(spr1, 2);
            var iPoint5: h2d.col.IPoint;
            if (!spr1.destroyed && spr1.lib != null && spr1.groupName != null && spr1.frameData != null) {
                var spr1FrameData: FrameData = spr1.frameData;
                spr1.rawTile.setPosition(spr1FrameData.x, spr1FrameData.y);
                spr1.rawTile.setSize(spr1FrameData.wid, spr1FrameData.hei);
                var realX6: Float = spr1FrameData.realX;
                var realY6: Float = spr1FrameData.realY;
                var realWid6: Float = spr1FrameData.realWid;
                var realHei6: Float = spr1FrameData.realHei;
                iPoint5 = new h2d.col.IPoint();
                var checkedPivot17 = spr1.pivot;
                if (!checkedPivot17.isUndefined && !checkedPivot17.usingFactor) {
                    iPoint5.x = -Std.int(spr1.pivot.coordX + realX6);
                    iPoint5.y = -Std.int(spr1.pivot.coordY + realY6);
                } else {
                    var checkedPivot18 = spr1.pivot;
                    if (!checkedPivot18.isUndefined && checkedPivot18.usingFactor) {
                        iPoint5.x = -Std.int(realWid6 * spr1.pivot.centerFactorX + realX6);
                        iPoint5.y = -Std.int(realHei6 * spr1.pivot.centerFactorY + realY6);
                    }
                }
            } else {
                var rawTileWidth5: Float = spr1.rawTile.width;
                var rawTileHeight5: Float = spr1.rawTile.height;
                iPoint5 = new h2d.col.IPoint();
                var checkedPivot19 = spr1.pivot;
                if (!checkedPivot19.isUndefined && !checkedPivot19.usingFactor) {
                    iPoint5.x = -Std.int(spr1.pivot.coordX);
                    iPoint5.y = -Std.int(spr1.pivot.coordY);
                } else {
                    var checkedPivot20 = spr1.pivot;
                    if (!checkedPivot20.isUndefined && checkedPivot20.usingFactor) {
                        iPoint5.x = -Std.int(rawTileWidth5 * spr1.pivot.centerFactorX);
                        iPoint5.y = -Std.int(rawTileHeight5 * spr1.pivot.centerFactorY);
                    }
                }
            }
            spr1.rawTile.dx = iPoint5.x;
            spr1.rawTile.dy = iPoint5.y;
            curPosY += spr1.rawTile.height * scale;
        }
        var rightCornerBot3: HSprite = this.rightCornerBot;
        rightCornerBot3.y = curPosY;
    }

    public function close(): Void {
        if (this.from != null && !this.from.destroyed) {
            this.from.unblur();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.blackBG.alpha; }, function(_setV: Dynamic): Void { this.blackBG.alpha = cast(_setV, Float); }, null, 0.0, 200.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic): Void { var f: FlowBox = this.fb; f.y = cast(_setV, Float); }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), 200.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.leftCorner.y; }, function(_setV: Dynamic): Void { var f: HSprite = this.leftCorner; f.y = cast(_setV, Float); }, null, this.leftCorner.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), 200.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.rightCornerTop.y; }, function(_setV: Dynamic): Void { var f: HSprite = this.rightCornerTop; f.y = cast(_setV, Float); }, null, this.rightCornerTop.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), 200.0);
        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.rightCornerBot.y; }, function(_setV: Dynamic): Void { var f: HSprite = this.rightCornerBot; f.y = cast(_setV, Float); }, null, this.rightCornerBot.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), 200.0);
        for (spr in this.rightMidSprites) {
            _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return spr.y; }, function(_setV: Dynamic): Void { var f: HSprite = spr; f.y = cast(_setV, Float); }, null, spr.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), 200.0);
        }
        this.cd._setCd(268435456, 0.2 * this.cd.baseFps, false, this.destroy);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var blackBG2: HSprite = this.blackBG;
        if (blackBG2 != null && blackBG2.parent != null) {
            blackBG2.parent.removeChild(blackBG2);
        }
        var fb2: FlowBox = this.fb;
        if (fb2 != null && fb2.parent != null) {
            fb2.parent.removeChild(fb2);
        }
        var fControl: h2d.Flow = this.fControl;
        if (fControl != null && fControl.parent != null) {
            fControl.parent.removeChild(fControl);
        }
        var clYes: ControlLabel = this.clYes;
        if (clYes != null && clYes.parent != null) {
            clYes.parent.removeChild(clYes);
        }
    }

    public override function update(): Void {
        super.update();
        if (this.controller != null) {
            var controller: tool.Controller.ControllerAccess = this.controller;
            var act: Int = 14;
            var flag: Bool;
            if (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer)) {
                var parent: tool.Controller = controller.parent;
                if (!parent.padIsPressed(parent.get_bindings().padA[act]) && !parent.padIsPressed(parent.get_bindings().padB[act]) && !parent.padIsPressed(parent.get_bindings().padC[act])) {
                    var primary: Int = parent.get_bindings().primary[act];
                    var isPressed: Bool = ((parent.mode & tool.Controller.ENABLE_KEY) == 0 || primary < 0 ? false : hxd.Key.isPressed(primary));
                    var isPressed2: Bool;
                    if (!isPressed) {
                        var secondary: Int = parent.get_bindings().secondary[act];
                        isPressed2 = ((parent.mode & tool.Controller.ENABLE_KEY) == 0 || secondary < 0 ? false : hxd.Key.isPressed(secondary));
                    } else {
                        isPressed2 = true;
                    }
                    if (!isPressed2) {
                        var third: Int = parent.get_bindings().third[act];
                        var isPressed3: Bool = ((parent.mode & tool.Controller.ENABLE_KEY) == 0 || third < 0 ? false : hxd.Key.isPressed(third));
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
                Audio.ME.playUIEvent(this.validSfx, null);
                this.close();
            }
        }
        if (this.from != null && this.from.destroyed) {
            this.destroyed = true;
        }
    }
}
