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
        this.closing = false;
        super(Main.ME);
        this.from = from;
        var var7: hxd.res.Sound;
        if (validSfx == null) {
            var7 = (cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            var7 = validSfx;
        }
        this.validSfx = var7;
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MAX);
        this.controller = Boot.ME.controller.createAccess("updatePopUp", true);
        if (from != null) {
            from.blur();
        }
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
        var var35: Null<Float> = 1.0;
        if (var35 == null) {
            var35 = 1.0;
        }
        var var37: Int = Std.int(cast(var35, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (var37 >> 16 & 255) / 255.0;
        blackBGColor.y = (var37 >> 8 & 255) / 255.0;
        blackBGColor.z = (var37 & 255) / 255.0;
        blackBGColor.w = (var37 >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.8;
        this.fb = FlowBox.createBoxValidation(this.root, cast 10, cast 10, true, true);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fb.set_verticalAlign(h2d.FlowAlign.Middle);
        this.fb.padBot = cast 30;
        this.title = Assets.makeText(GetText.inlineL113(Lang.t, "UPDATE_POPUP_TITLE", null), 16777215, true, this.fb);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 4.0));
        var fb2: FlowBox = this.fb;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fb2 != null) {
            fb2.addChild(hSprite2);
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
        this.line = hSprite2;
        this.line.alpha = 0.2;
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.bmp = new h2d.Bitmap(Assets.lib.get("atlas/titleScreen.atlas").getTile("updateBanner", 0, (null : libs.heaps.slib.TileFlipMode)), this.fb);
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.text = Assets.makeText(GetText.inlineL113(Lang.t, "UPDATE_POPUP_DESC", null), 13421772, false, this.fb);
        this.text.set_textAlign(h2d.Align.MultilineCenter);
        this.fControl = new h2d.Flow(null);
        this.clYes = new ControlLabel([14], "", null, null, null, null);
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
        var var7: Float = this.fb.get_outerWidth() - this.fControl.get_outerWidth() >> 1;
        var fbBox: UIBox = this.fb.box;
        var var27: Int = fbBox.hei + Std.int(fbBox.padV * fbBox.get_pixelScale()) * 2 - this.fControl.get_outerHeight();
        var pivot2: Int = Std.int(this.get_pixelScale() * 4.0);
        arg0FControl.posChanged = true;
        arg0FControl.x = var7;
        arg0FControl.posChanged = true;
        arg0FControl.y = var27 - pivot2;
    };
        this.fb.addChild(this.fControl);
        this.fb.getProperties(this.fControl).set_isAbsolute(true);
        var hSprite3: HSprite = new HSprite(Assets.ui, "leftCorner", 0, null);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite3);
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
        this.leftCorner = hSprite3;
        this.root.addChildAt(this.leftCorner, 2);
        var hSprite4: HSprite = new HSprite(Assets.ui, "rightCorner", 0, null);
        var zzParent2: h2d.Object<Dynamic> = null;
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.rightCornerTop = hSprite4;
        this.root.addChildAt(this.rightCornerTop, 2);
        var hSprite5: HSprite = new HSprite(Assets.ui, "rightCorner_bot", 0, null);
        var zzParent3: h2d.Object<Dynamic> = null;
        if (zzParent3 != null) {
            zzParent3.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite5.smooth = zzSmooth4;
        }
        this.rightCornerBot = hSprite5;
        this.root.addChildAt(this.rightCornerBot, 2);
        this.rightMidSprites = ([] : Array<HSprite>);
        this.onResize();
        var fb3: FlowBox = this.fb;
        var y2: Float = fb3.y;
        var var239: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var239 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var239 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y = y2 + var239;
        var tw2: Tweenie = this.tw;
        var var101: (Void -> Dynamic) = () -> this.fb.y;
        var var241: (Void -> Float);
        if (var101 == null) {
            var241 = null;
        } else {
            var241 = () -> cast(var101(), Float);
        }
        var var102: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var103: ((Float) -> Void);
        var103 = var102;
        var fbY: Float = this.fb.y;
        var var249: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var249 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var249 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var241, var103, null, fbY - var249, 200.0);
        var leftCorner2: HSprite = this.leftCorner;
        var y3: Float = leftCorner2.y;
        var var262: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var262 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var262 = hxd.Window.getInstance().get_height();
        }
        leftCorner2.posChanged = true;
        leftCorner2.y = y3 + var262;
        var tw3: Tweenie = this.tw;
        var var268: (Void -> Dynamic) = () -> this.leftCorner.y;
        var var269: (Void -> Float);
        if (var268 == null) {
            var269 = null;
        } else {
            var269 = () -> cast(var268(), Float);
        }
        var var270: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0LeftCorner: HSprite = this.leftCorner;
        arg0LeftCorner.posChanged = true;
        arg0LeftCorner.y = cast(_setV, Float);
    };
        var var271: ((Float) -> Void);
        var271 = var270;
        var leftCornerY: Float = this.leftCorner.y;
        var var279: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var279 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var279 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw3, var269, var271, null, leftCornerY - var279, 200.0);
        var rightCornerTop2: HSprite = this.rightCornerTop;
        var y4: Float = rightCornerTop2.y;
        var var293: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var293 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var293 = hxd.Window.getInstance().get_height();
        }
        rightCornerTop2.posChanged = true;
        rightCornerTop2.y = y4 + var293;
        var tw4: Tweenie = this.tw;
        var var299: (Void -> Dynamic) = () -> this.rightCornerTop.y;
        var var300: (Void -> Float);
        if (var299 == null) {
            var300 = null;
        } else {
            var300 = () -> cast(var299(), Float);
        }
        var var301: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RightCornerTop: HSprite = this.rightCornerTop;
        arg0RightCornerTop.posChanged = true;
        arg0RightCornerTop.y = cast(_setV, Float);
    };
        var var302: ((Float) -> Void);
        var302 = var301;
        var rightCornerTopY: Float = this.rightCornerTop.y;
        var var310: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var310 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var310 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw4, var300, var302, null, rightCornerTopY - var310, 200.0);
        var rightCornerBot2: HSprite = this.rightCornerBot;
        var y5: Float = rightCornerBot2.y;
        var var324: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var324 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var324 = hxd.Window.getInstance().get_height();
        }
        rightCornerBot2.posChanged = true;
        rightCornerBot2.y = y5 + var324;
        var tw5: Tweenie = this.tw;
        var var330: (Void -> Dynamic) = () -> this.rightCornerBot.y;
        var var331: (Void -> Float);
        if (var330 == null) {
            var331 = null;
        } else {
            var331 = () -> cast(var330(), Float);
        }
        var var332: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RightCornerBot: HSprite = this.rightCornerBot;
        arg0RightCornerBot.posChanged = true;
        arg0RightCornerBot.y = cast(_setV, Float);
    };
        var var333: ((Float) -> Void);
        var333 = var332;
        var rightCornerBotY: Float = this.rightCornerBot.y;
        var var341: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var341 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var341 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw5, var331, var333, null, rightCornerBotY - var341, 200.0);
        for (spr in this.rightMidSprites) {
            var sprY: Float;
            sprY = spr.y;
            var var359: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var359 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var359 = hxd.Window.getInstance().get_height();
            }
            spr.posChanged = true;
            spr.y = sprY + var359;
            var tw6: Tweenie;
            tw6 = this.tw;
            var var365: (Void -> Dynamic);
            var365 = () -> spr.y;
            var var366: (Void -> Float);
            if (var365 == null) {
                var366 = null;
            } else {
                var366 = () -> cast(var365(), Float);
            }
            var var367: ((Dynamic) -> Void);
            var367 = function(_setV: Dynamic) {
        spr.posChanged = true;
        spr.y = cast(_setV, Float);
    };
            var var368: ((Float) -> Void);
            var368 = var367;
            var sprY2: Float;
            sprY2 = spr.y;
            var var375: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var375 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var375 = hxd.Window.getInstance().get_height();
            }
            _tween = Tweenie.inlineL357(tw6, var366, var368, null, sprY2 - var375, 200.0);
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        var var50: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var50 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var50 = hxd.Window.getInstance().get_width();
        }
        blackBG2.posChanged = true;
        blackBG2.scaleX = var50;
        var blackBG3: HSprite = this.blackBG;
        var var56: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var56 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var56 = hxd.Window.getInstance().get_height();
        }
        blackBG3.posChanged = true;
        blackBG3.scaleY = var56;
        var var64: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var64 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var64 = hxd.Window.getInstance().get_width();
        }
        var s: Float = var64 * 0.4 / this.bmp.tile.width;
        var bmp2: h2d.Bitmap = this.bmp;
        bmp2.posChanged = true;
        bmp2.scaleX = s;
        bmp2.posChanged = true;
        bmp2.scaleY = s;
        var line2: HSprite = this.line;
        var var78: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var78 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var78 = hxd.Window.getInstance().get_width();
        }
        line2.posChanged = true;
        line2.scaleX = var78 * 0.4;
        var line3: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line3.posChanged = true;
        line3.scaleY = pixelScale;
        this.title.onResize();
        this.text.onResize();
        var var92: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var92 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var92 = hxd.Window.getInstance().get_width();
        }
        var scale: Float = 2.0 * (var92 / 1920.0);
        var leftCorner2: HSprite = this.leftCorner;
        leftCorner2.posChanged = true;
        leftCorner2.scaleX = scale;
        leftCorner2.posChanged = true;
        leftCorner2.scaleY = scale;
        var rightCornerTop2: HSprite = this.rightCornerTop;
        rightCornerTop2.posChanged = true;
        rightCornerTop2.scaleX = scale;
        rightCornerTop2.posChanged = true;
        rightCornerTop2.scaleY = scale;
        var rightCornerBot2: HSprite = this.rightCornerBot;
        rightCornerBot2.posChanged = true;
        rightCornerBot2.scaleX = scale;
        rightCornerBot2.posChanged = true;
        rightCornerBot2.scaleY = scale;
        var leftCorner3: HSprite = this.leftCorner;
        var var22: h2d.col.IPoint;
        if (!leftCorner3.destroyed && leftCorner3.lib != null && leftCorner3.groupName != null && leftCorner3.frameData != null) {
            var frameData2: FrameData = leftCorner3.frameData;
            leftCorner3.rawTile.setPosition(frameData2.x, frameData2.y);
            leftCorner3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var22 = new h2d.col.IPoint();
            if (!leftCorner3.pivot.isUndefined && !leftCorner3.pivot.usingFactor) {
                var22.x = -Std.int(leftCorner3.pivot.coordX + realX2);
                var22.y = -Std.int(leftCorner3.pivot.coordY + realY2);
            } else {
                if (!leftCorner3.pivot.isUndefined && leftCorner3.pivot.usingFactor) {
                    var22.x = -Std.int(realWid2 * leftCorner3.pivot.centerFactorX + realX2);
                    var22.y = -Std.int(realHei2 * leftCorner3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = leftCorner3.rawTile.width;
            var rawTileHeight: Float = leftCorner3.rawTile.height;
            var22 = new h2d.col.IPoint();
            if (!leftCorner3.pivot.isUndefined && !leftCorner3.pivot.usingFactor) {
                var22.x = -Std.int(leftCorner3.pivot.coordX);
                var22.y = -Std.int(leftCorner3.pivot.coordY);
            } else {
                if (!leftCorner3.pivot.isUndefined && leftCorner3.pivot.usingFactor) {
                    var22.x = -Std.int(rawTileWidth * leftCorner3.pivot.centerFactorX);
                    var22.y = -Std.int(rawTileHeight * leftCorner3.pivot.centerFactorY);
                }
            }
        }
        leftCorner3.rawTile.dx = var22.x;
        leftCorner3.rawTile.dy = var22.y;
        var leftCornerWidth: Float = leftCorner3.rawTile.width * this.leftCorner.scaleX;
        var leftCorner4: HSprite = this.leftCorner;
        var var202: h2d.col.IPoint;
        if (!leftCorner4.destroyed && leftCorner4.lib != null && leftCorner4.groupName != null && leftCorner4.frameData != null) {
            var frameData3: FrameData = leftCorner4.frameData;
            leftCorner4.rawTile.setPosition(frameData3.x, frameData3.y);
            leftCorner4.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var202 = new h2d.col.IPoint();
            if (!leftCorner4.pivot.isUndefined && !leftCorner4.pivot.usingFactor) {
                var202.x = -Std.int(leftCorner4.pivot.coordX + realX3);
                var202.y = -Std.int(leftCorner4.pivot.coordY + realY3);
            } else {
                if (!leftCorner4.pivot.isUndefined && leftCorner4.pivot.usingFactor) {
                    var202.x = -Std.int(realWid3 * leftCorner4.pivot.centerFactorX + realX3);
                    var202.y = -Std.int(realHei3 * leftCorner4.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = leftCorner4.rawTile.width;
            var rawTileHeight2: Float = leftCorner4.rawTile.height;
            var202 = new h2d.col.IPoint();
            if (!leftCorner4.pivot.isUndefined && !leftCorner4.pivot.usingFactor) {
                var202.x = -Std.int(leftCorner4.pivot.coordX);
                var202.y = -Std.int(leftCorner4.pivot.coordY);
            } else {
                if (!leftCorner4.pivot.isUndefined && leftCorner4.pivot.usingFactor) {
                    var202.x = -Std.int(rawTileWidth2 * leftCorner4.pivot.centerFactorX);
                    var202.y = -Std.int(rawTileHeight2 * leftCorner4.pivot.centerFactorY);
                }
            }
        }
        leftCorner4.rawTile.dx = var202.x;
        leftCorner4.rawTile.dy = var202.y;
        var leftCornerHeight: Float = leftCorner4.rawTile.height * this.leftCorner.scaleY;
        var rightCornerTop3: HSprite = this.rightCornerTop;
        var var292: h2d.col.IPoint;
        if (!rightCornerTop3.destroyed && rightCornerTop3.lib != null && rightCornerTop3.groupName != null && rightCornerTop3.frameData != null) {
            var frameData4: FrameData = rightCornerTop3.frameData;
            rightCornerTop3.rawTile.setPosition(frameData4.x, frameData4.y);
            rightCornerTop3.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var292 = new h2d.col.IPoint();
            if (!rightCornerTop3.pivot.isUndefined && !rightCornerTop3.pivot.usingFactor) {
                var292.x = -Std.int(rightCornerTop3.pivot.coordX + realX4);
                var292.y = -Std.int(rightCornerTop3.pivot.coordY + realY4);
            } else {
                if (!rightCornerTop3.pivot.isUndefined && rightCornerTop3.pivot.usingFactor) {
                    var292.x = -Std.int(realWid4 * rightCornerTop3.pivot.centerFactorX + realX4);
                    var292.y = -Std.int(realHei4 * rightCornerTop3.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = rightCornerTop3.rawTile.width;
            var rawTileHeight3: Float = rightCornerTop3.rawTile.height;
            var292 = new h2d.col.IPoint();
            if (!rightCornerTop3.pivot.isUndefined && !rightCornerTop3.pivot.usingFactor) {
                var292.x = -Std.int(rightCornerTop3.pivot.coordX);
                var292.y = -Std.int(rightCornerTop3.pivot.coordY);
            } else {
                if (!rightCornerTop3.pivot.isUndefined && rightCornerTop3.pivot.usingFactor) {
                    var292.x = -Std.int(rawTileWidth3 * rightCornerTop3.pivot.centerFactorX);
                    var292.y = -Std.int(rawTileHeight3 * rightCornerTop3.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop3.rawTile.dx = var292.x;
        rightCornerTop3.rawTile.dy = var292.y;
        var rightCornerTopWidth: Float = rightCornerTop3.rawTile.width * this.rightCornerTop.scaleX;
        var rightCornerTop4: HSprite = this.rightCornerTop;
        var var382: h2d.col.IPoint;
        if (!rightCornerTop4.destroyed && rightCornerTop4.lib != null && rightCornerTop4.groupName != null && rightCornerTop4.frameData != null) {
            var frameData5: FrameData = rightCornerTop4.frameData;
            rightCornerTop4.rawTile.setPosition(frameData5.x, frameData5.y);
            rightCornerTop4.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var382 = new h2d.col.IPoint();
            if (!rightCornerTop4.pivot.isUndefined && !rightCornerTop4.pivot.usingFactor) {
                var382.x = -Std.int(rightCornerTop4.pivot.coordX + realX5);
                var382.y = -Std.int(rightCornerTop4.pivot.coordY + realY5);
            } else {
                if (!rightCornerTop4.pivot.isUndefined && rightCornerTop4.pivot.usingFactor) {
                    var382.x = -Std.int(realWid5 * rightCornerTop4.pivot.centerFactorX + realX5);
                    var382.y = -Std.int(realHei5 * rightCornerTop4.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = rightCornerTop4.rawTile.width;
            var rawTileHeight4: Float = rightCornerTop4.rawTile.height;
            var382 = new h2d.col.IPoint();
            if (!rightCornerTop4.pivot.isUndefined && !rightCornerTop4.pivot.usingFactor) {
                var382.x = -Std.int(rightCornerTop4.pivot.coordX);
                var382.y = -Std.int(rightCornerTop4.pivot.coordY);
            } else {
                if (!rightCornerTop4.pivot.isUndefined && rightCornerTop4.pivot.usingFactor) {
                    var382.x = -Std.int(rawTileWidth4 * rightCornerTop4.pivot.centerFactorX);
                    var382.y = -Std.int(rawTileHeight4 * rightCornerTop4.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop4.rawTile.dx = var382.x;
        rightCornerTop4.rawTile.dy = var382.y;
        var rightCornerTopHeight: Float = rightCornerTop4.rawTile.height * this.rightCornerTop.scaleY;
        var rightCornerBot3: HSprite = this.rightCornerBot;
        var var472: h2d.col.IPoint;
        if (!rightCornerBot3.destroyed && rightCornerBot3.lib != null && rightCornerBot3.groupName != null && rightCornerBot3.frameData != null) {
            var frameData6: FrameData = rightCornerBot3.frameData;
            rightCornerBot3.rawTile.setPosition(frameData6.x, frameData6.y);
            rightCornerBot3.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei6: Float = frameData6.realHei;
            var472 = new h2d.col.IPoint();
            if (!rightCornerBot3.pivot.isUndefined && !rightCornerBot3.pivot.usingFactor) {
                var472.x = -Std.int(rightCornerBot3.pivot.coordX + realX6);
                var472.y = -Std.int(rightCornerBot3.pivot.coordY + realY6);
            } else {
                if (!rightCornerBot3.pivot.isUndefined && rightCornerBot3.pivot.usingFactor) {
                    var472.x = -Std.int(realWid6 * rightCornerBot3.pivot.centerFactorX + realX6);
                    var472.y = -Std.int(realHei6 * rightCornerBot3.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = rightCornerBot3.rawTile.width;
            var rawTileHeight5: Float = rightCornerBot3.rawTile.height;
            var472 = new h2d.col.IPoint();
            if (!rightCornerBot3.pivot.isUndefined && !rightCornerBot3.pivot.usingFactor) {
                var472.x = -Std.int(rightCornerBot3.pivot.coordX);
                var472.y = -Std.int(rightCornerBot3.pivot.coordY);
            } else {
                if (!rightCornerBot3.pivot.isUndefined && rightCornerBot3.pivot.usingFactor) {
                    var472.x = -Std.int(rawTileWidth5 * rightCornerBot3.pivot.centerFactorX);
                    var472.y = -Std.int(rawTileHeight5 * rightCornerBot3.pivot.centerFactorY);
                }
            }
        }
        rightCornerBot3.rawTile.dx = var472.x;
        rightCornerBot3.rawTile.dy = var472.y;
        var rightCornerBotWidth: Float = rightCornerBot3.rawTile.width * this.rightCornerBot.scaleX;
        var rightCornerBot4: HSprite = this.rightCornerBot;
        var var562: h2d.col.IPoint;
        if (!rightCornerBot4.destroyed && rightCornerBot4.lib != null && rightCornerBot4.groupName != null && rightCornerBot4.frameData != null) {
            var frameData7: FrameData = rightCornerBot4.frameData;
            rightCornerBot4.rawTile.setPosition(frameData7.x, frameData7.y);
            rightCornerBot4.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei7: Float = frameData7.realHei;
            var562 = new h2d.col.IPoint();
            if (!rightCornerBot4.pivot.isUndefined && !rightCornerBot4.pivot.usingFactor) {
                var562.x = -Std.int(rightCornerBot4.pivot.coordX + realX7);
                var562.y = -Std.int(rightCornerBot4.pivot.coordY + realY7);
            } else {
                if (!rightCornerBot4.pivot.isUndefined && rightCornerBot4.pivot.usingFactor) {
                    var562.x = -Std.int(realWid7 * rightCornerBot4.pivot.centerFactorX + realX7);
                    var562.y = -Std.int(realHei7 * rightCornerBot4.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = rightCornerBot4.rawTile.width;
            var rawTileHeight6: Float = rightCornerBot4.rawTile.height;
            var562 = new h2d.col.IPoint();
            if (!rightCornerBot4.pivot.isUndefined && !rightCornerBot4.pivot.usingFactor) {
                var562.x = -Std.int(rightCornerBot4.pivot.coordX);
                var562.y = -Std.int(rightCornerBot4.pivot.coordY);
            } else {
                if (!rightCornerBot4.pivot.isUndefined && rightCornerBot4.pivot.usingFactor) {
                    var562.x = -Std.int(rawTileWidth6 * rightCornerBot4.pivot.centerFactorX);
                    var562.y = -Std.int(rawTileHeight6 * rightCornerBot4.pivot.centerFactorY);
                }
            }
        }
        rightCornerBot4.rawTile.dx = var562.x;
        rightCornerBot4.rawTile.dy = var562.y;
        var rightCornerBotHeight: Float = rightCornerBot4.rawTile.height * this.rightCornerBot.scaleY;
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var var636: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var636 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var636 = hxd.Window.getInstance().get_width();
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(var636 * 0.45)));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        var var649: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var649 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var649 = hxd.Window.getInstance().get_width();
        }
        var var655: Float = var649 - this.fb.get_outerWidth() >> 1;
        var var660: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var660 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var660 = hxd.Window.getInstance().get_height();
        }
        var var670: Float = (var660 - this.fb.get_outerHeight() >> 1) + rightCornerTopHeight / 2.5;
        fb4.posChanged = true;
        fb4.x = var655;
        fb4.posChanged = true;
        fb4.y = var670;
        this.fControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * 20.0));
        this.fControl.reflow();
        var leftCorner5: HSprite = this.leftCorner;
        leftCorner5.posChanged = true;
        leftCorner5.x = this.fb.x - leftCornerWidth * 0.31;
        leftCorner5.posChanged = true;
        leftCorner5.y = this.fb.y - leftCornerHeight * 0.53;
        var rightCornerTop5: HSprite = this.rightCornerTop;
        var var698: Float = this.fb.x + this.fb.get_outerWidth();
        rightCornerTop5.posChanged = true;
        rightCornerTop5.x = var698 - rightCornerTopWidth * 0.7;
        rightCornerTop5.posChanged = true;
        rightCornerTop5.y = this.fb.y - rightCornerTopHeight * 0.83;
        var rightCornerBot5: HSprite = this.rightCornerBot;
        var var713: Float = this.rightCornerTop.x + rightCornerTopWidth * 0.607;
        var var719: Float = this.fb.y + this.fb.get_outerHeight();
        rightCornerBot5.posChanged = true;
        rightCornerBot5.x = var713;
        rightCornerBot5.posChanged = true;
        rightCornerBot5.y = var719;
        this.fillScrollSprites();
    }

    public function fillScrollSprites(): Void {
        for (s in this.rightMidSprites) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
        this.rightMidSprites = ([] : Array<HSprite>);
        var var73: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var73 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var73 = hxd.Window.getInstance().get_width();
        }
        var scale: Float = 2.0 * (var73 / 1920.0);
        var tolerance: Int = Std.int(this.get_pixelScale() * 5.0);
        var rightCornerTop2: HSprite = this.rightCornerTop;
        var var27: h2d.col.IPoint;
        var height: Float;
        if (!rightCornerTop2.destroyed && rightCornerTop2.lib != null && rightCornerTop2.groupName != null && rightCornerTop2.frameData != null) {
            var frameData2: FrameData = rightCornerTop2.frameData;
            rightCornerTop2.rawTile.setPosition(frameData2.x, frameData2.y);
            rightCornerTop2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var27 = new h2d.col.IPoint();
            if (!rightCornerTop2.pivot.isUndefined && !rightCornerTop2.pivot.usingFactor) {
                var27.x = -Std.int(rightCornerTop2.pivot.coordX + realX2);
                var27.y = -Std.int(rightCornerTop2.pivot.coordY + realY2);
            } else {
                if (!rightCornerTop2.pivot.isUndefined && rightCornerTop2.pivot.usingFactor) {
                    var27.x = -Std.int(realWid2 * rightCornerTop2.pivot.centerFactorX + realX2);
                    var27.y = -Std.int(realHei2 * rightCornerTop2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = rightCornerTop2.rawTile.width;
            var rawTileHeight: Float = rightCornerTop2.rawTile.height;
            var27 = new h2d.col.IPoint();
            if (!rightCornerTop2.pivot.isUndefined && !rightCornerTop2.pivot.usingFactor) {
                var27.x = -Std.int(rightCornerTop2.pivot.coordX);
                var27.y = -Std.int(rightCornerTop2.pivot.coordY);
            } else {
                if (!rightCornerTop2.pivot.isUndefined && rightCornerTop2.pivot.usingFactor) {
                    var27.x = -Std.int(rawTileWidth * rightCornerTop2.pivot.centerFactorX);
                    var27.y = -Std.int(rawTileHeight * rightCornerTop2.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop2.rawTile.dx = var27.x;
        rightCornerTop2.rawTile.dy = var27.y;
        var rightCornerTopWidth: Float = rightCornerTop2.rawTile.width * this.rightCornerTop.scaleX;
        var rightCornerTop3: HSprite = this.rightCornerTop;
        var var167: h2d.col.IPoint;
        if (!rightCornerTop3.destroyed && rightCornerTop3.lib != null && rightCornerTop3.groupName != null && rightCornerTop3.frameData != null) {
            var frameData3: FrameData = rightCornerTop3.frameData;
            rightCornerTop3.rawTile.setPosition(frameData3.x, frameData3.y);
            rightCornerTop3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei4: Float = frameData3.realHei;
            var167 = new h2d.col.IPoint();
            if (!rightCornerTop3.pivot.isUndefined && !rightCornerTop3.pivot.usingFactor) {
                var167.x = -Std.int(rightCornerTop3.pivot.coordX + realX3);
                var167.y = -Std.int(rightCornerTop3.pivot.coordY + realY3);
            } else {
                if (!rightCornerTop3.pivot.isUndefined && rightCornerTop3.pivot.usingFactor) {
                    var167.x = -Std.int(realWid3 * rightCornerTop3.pivot.centerFactorX + realX3);
                    var167.y = -Std.int(realHei4 * rightCornerTop3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = rightCornerTop3.rawTile.width;
            var rawTileHeight2: Float = rightCornerTop3.rawTile.height;
            var167 = new h2d.col.IPoint();
            if (!rightCornerTop3.pivot.isUndefined && !rightCornerTop3.pivot.usingFactor) {
                var167.x = -Std.int(rightCornerTop3.pivot.coordX);
                var167.y = -Std.int(rightCornerTop3.pivot.coordY);
            } else {
                if (!rightCornerTop3.pivot.isUndefined && rightCornerTop3.pivot.usingFactor) {
                    var167.x = -Std.int(rawTileWidth2 * rightCornerTop3.pivot.centerFactorX);
                    var167.y = -Std.int(rawTileHeight2 * rightCornerTop3.pivot.centerFactorY);
                }
            }
        }
        rightCornerTop3.rawTile.dx = var167.x;
        rightCornerTop3.rawTile.dy = var167.y;
        var rightCornerTopHeight: Float = rightCornerTop3.rawTile.height * this.rightCornerTop.scaleY;
        var rightCornerBot2: HSprite = this.rightCornerBot;
        var var255: h2d.col.IPoint;
        if (!rightCornerBot2.destroyed && rightCornerBot2.lib != null && rightCornerBot2.groupName != null && rightCornerBot2.frameData != null) {
            var frameData4: FrameData = rightCornerBot2.frameData;
            rightCornerBot2.rawTile.setPosition(frameData4.x, frameData4.y);
            rightCornerBot2.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei5: Float = frameData4.realHei;
            var255 = new h2d.col.IPoint();
            if (!rightCornerBot2.pivot.isUndefined && !rightCornerBot2.pivot.usingFactor) {
                var255.x = -Std.int(rightCornerBot2.pivot.coordX + realX4);
                var255.y = -Std.int(rightCornerBot2.pivot.coordY + realY4);
            } else {
                if (!rightCornerBot2.pivot.isUndefined && rightCornerBot2.pivot.usingFactor) {
                    var255.x = -Std.int(realWid4 * rightCornerBot2.pivot.centerFactorX + realX4);
                    var255.y = -Std.int(realHei5 * rightCornerBot2.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = rightCornerBot2.rawTile.width;
            var rawTileHeight3: Float = rightCornerBot2.rawTile.height;
            var255 = new h2d.col.IPoint();
            if (!rightCornerBot2.pivot.isUndefined && !rightCornerBot2.pivot.usingFactor) {
                var255.x = -Std.int(rightCornerBot2.pivot.coordX);
                var255.y = -Std.int(rightCornerBot2.pivot.coordY);
            } else {
                if (!rightCornerBot2.pivot.isUndefined && rightCornerBot2.pivot.usingFactor) {
                    var255.x = -Std.int(rawTileWidth3 * rightCornerBot2.pivot.centerFactorX);
                    var255.y = -Std.int(rawTileHeight3 * rightCornerBot2.pivot.centerFactorY);
                }
            }
        }
        rightCornerBot2.rawTile.dx = var255.x;
        rightCornerBot2.rawTile.dy = var255.y;
        var rightCornerBotHeight: Float = rightCornerBot2.rawTile.height * this.rightCornerBot.scaleY;
        var posX: Float = this.rightCornerTop.x + rightCornerTopWidth * 0.65;
        var startY: Float = this.rightCornerTop.y + rightCornerTopHeight * 0.965;
        var endY: Float = this.fb.y + this.fb.get_outerHeight() - rightCornerBotHeight * 0.8;
        var spriteNames: Array<String> = ["mid_big", "mid_medium", "mid_small", "mid_verySmall"];
        var spriteHeights: Array<Float> = ([] : Array<Float>);
        for (name in spriteNames) {
            var spr: HSprite;
            spr = new HSprite(Assets.ui, name, 0, null);
            var zzParent4: h2d.Object<Dynamic> = null;
            if (zzParent4 != null) {
                zzParent4.addChild(spr);
            }
            var sprPivot: SpritePivot;
            sprPivot = spr.pivot;
            sprPivot.centerFactorX = 0.0;
            sprPivot.centerFactorY = 0.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            var zzSmooth5: Null<Bool> = null;
            if (zzSmooth5 != null) {
                spr.smooth = zzSmooth5;
            }
            var var381: h2d.col.IPoint;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
                var sprFrameData: FrameData;
                sprFrameData = spr.frameData;
                spr.rawTile.setPosition(sprFrameData.x, sprFrameData.y);
                spr.rawTile.setSize(sprFrameData.wid, sprFrameData.hei);
                var realX5: Float;
                realX5 = sprFrameData.realX;
                var realY5: Float;
                realY5 = sprFrameData.realY;
                var realWid5: Float;
                realWid5 = sprFrameData.realWid;
                var realHei3: Float;
                realHei3 = sprFrameData.realHei;
                var381 = new h2d.col.IPoint();
                if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                    var381.x = -Std.int(spr.pivot.coordX + realX5);
                    var381.y = -Std.int(spr.pivot.coordY + realY5);
                } else {
                    if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                        var381.x = -Std.int(realWid5 * spr.pivot.centerFactorX + realX5);
                        var381.y = -Std.int(realHei3 * spr.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                var rawTileWidth4: Float;
                rawTileWidth4 = spr.rawTile.width;
                var rawTileHeight4: Float;
                rawTileHeight4 = spr.rawTile.height;
                var381 = new h2d.col.IPoint();
                if (!spr.pivot.isUndefined && !spr.pivot.usingFactor) {
                    var381.x = -Std.int(spr.pivot.coordX);
                    var381.y = -Std.int(spr.pivot.coordY);
                } else {
                    if (!spr.pivot.isUndefined && spr.pivot.usingFactor) {
                        var381.x = -Std.int(rawTileWidth4 * spr.pivot.centerFactorX);
                        var381.y = -Std.int(rawTileHeight4 * spr.pivot.centerFactorY);
                    }
                }
            }
            var sprRawTile: h2d.Tile;
            sprRawTile = spr.rawTile;
            spr.rawTile.dx = var381.x;
            var sprRawTile2: h2d.Tile;
            sprRawTile2 = spr.rawTile;
            spr.rawTile.dy = var381.y;
            var sprRawTile3: h2d.Tile;
            sprRawTile3 = spr.rawTile;
            spriteHeights.push(spr.rawTile.height * scale);
        }
        var curPosY: Float = startY;
        while (curPosY < endY) {
            var maxHeight: Float = endY - curPosY + tolerance;
            var i: Int = 0;
            var usableSpriteNames: Array<String> = ([] : Array<String>);
            while (i < spriteNames.length) {
                height = spriteHeights[i];
                if (maxHeight >= height) {
                    usableSpriteNames.push(spriteNames[i]);
                }
                i++;
            }
            var assetsUi: SpriteLib = Assets.ui;
            var random2: Dynamic = ArrayStd.getRandom((cast usableSpriteNames : Array<Dynamic>), null);
            var var463: String;
            if (random2 == null) {
                var463 = null;
            } else {
                var463 = Std.string(random2);
            }
            if (var463 == null || 0 < 0 || !assetsUi.groups.exists(var463) || (assetsUi.groups.get(var463) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + var463;
            }
            var var472: LibGroup;
            if (var463 == null) {
                var472 = assetsUi.currentGroup;
            } else {
                var472 = assetsUi.groups.get(var463);
            }
            var var60: ((Int) -> Int) = (null == null ? Std.random : null);
            var var48: Int = var472.frames.length;
            var48 = var60(var472.frames.length);
            var var61: Null<Int> = var48;
            if (var61 == null) {
                var61 = 0;
            }
            var spr1: HSprite = new HSprite(assetsUi, var463, var61, null);
            var zzParent5: h2d.Object<Dynamic> = null;
            if (zzParent5 != null) {
                zzParent5.addChild(spr1);
            }
            var spr1Pivot: SpritePivot = spr1.pivot;
            spr1Pivot.centerFactorX = 0.0;
            spr1Pivot.centerFactorY = 0.0;
            spr1Pivot.usingFactor = true;
            spr1Pivot.isUndefined = false;
            var zzSmooth6: Null<Bool> = null;
            if (zzSmooth6 != null) {
                spr1.smooth = zzSmooth6;
            }
            spr1.posChanged = true;
            spr1.scaleX = scale;
            spr1.posChanged = true;
            spr1.scaleY = scale;
            spr1.posChanged = true;
            spr1.x = posX;
            spr1.posChanged = true;
            spr1.y = curPosY;
            this.rightMidSprites.push(spr1);
            this.root.addChildAt(spr1, 2);
            var var508: h2d.col.IPoint;
            if (!spr1.destroyed && spr1.lib != null && spr1.groupName != null && spr1.frameData != null) {
                var spr1FrameData: FrameData = spr1.frameData;
                spr1.rawTile.setPosition(spr1FrameData.x, spr1FrameData.y);
                spr1.rawTile.setSize(spr1FrameData.wid, spr1FrameData.hei);
                var realX6: Float = spr1FrameData.realX;
                var realY6: Float = spr1FrameData.realY;
                var realWid6: Float = spr1FrameData.realWid;
                var realHei6: Float = spr1FrameData.realHei;
                var508 = new h2d.col.IPoint();
                if (!spr1.pivot.isUndefined && !spr1.pivot.usingFactor) {
                    var508.x = -Std.int(spr1.pivot.coordX + realX6);
                    var508.y = -Std.int(spr1.pivot.coordY + realY6);
                } else {
                    if (!spr1.pivot.isUndefined && spr1.pivot.usingFactor) {
                        var508.x = -Std.int(realWid6 * spr1.pivot.centerFactorX + realX6);
                        var508.y = -Std.int(realHei6 * spr1.pivot.centerFactorY + realY6);
                    }
                }
            } else {
                var rawTileWidth5: Float = spr1.rawTile.width;
                var rawTileHeight5: Float = spr1.rawTile.height;
                var508 = new h2d.col.IPoint();
                if (!spr1.pivot.isUndefined && !spr1.pivot.usingFactor) {
                    var508.x = -Std.int(spr1.pivot.coordX);
                    var508.y = -Std.int(spr1.pivot.coordY);
                } else {
                    if (!spr1.pivot.isUndefined && spr1.pivot.usingFactor) {
                        var508.x = -Std.int(rawTileWidth5 * spr1.pivot.centerFactorX);
                        var508.y = -Std.int(rawTileHeight5 * spr1.pivot.centerFactorY);
                    }
                }
            }
            spr1.rawTile.dx = var508.x;
            spr1.rawTile.dy = var508.y;
            curPosY += spr1.rawTile.height * scale;
        }
        var rightCornerBot3: HSprite = this.rightCornerBot;
        rightCornerBot3.posChanged = true;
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
        var tw2: Tweenie = this.tw;
        var var8: (Void -> Dynamic) = () -> this.blackBG.alpha;
        var var9: (Void -> Float);
        if (var8 == null) {
            var9 = null;
        } else {
            var9 = () -> cast(var8(), Float);
        }
        var var10: ((Dynamic) -> Void) = (_setV) -> this.blackBG.alpha = cast(_setV, Float);
        var var11: ((Float) -> Void);
        var11 = var10;
        var _tween: Tween = Tweenie.inlineL357(tw2, var9, var11, null, 0.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var50: (Void -> Dynamic) = () -> this.fb.y;
        var var51: (Void -> Float);
        if (var50 == null) {
            var51 = null;
        } else {
            var51 = () -> cast(var50(), Float);
        }
        var var52: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var53: ((Float) -> Void);
        var53 = var52;
        var fbY: Float = this.fb.y;
        var var57: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var57 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var57 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw3, var51, var53, null, fbY + var57, 200.0);
        var tw4: Tweenie = this.tw;
        var var65: (Void -> Dynamic) = () -> this.leftCorner.y;
        var var66: (Void -> Float);
        if (var65 == null) {
            var66 = null;
        } else {
            var66 = () -> cast(var65(), Float);
        }
        var var67: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0LeftCorner: HSprite = this.leftCorner;
        arg0LeftCorner.posChanged = true;
        arg0LeftCorner.y = cast(_setV, Float);
    };
        var var68: ((Float) -> Void);
        var68 = var67;
        var leftCornerY: Float = this.leftCorner.y;
        var var75: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var75 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var75 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw4, var66, var68, null, leftCornerY + var75, 200.0);
        var tw5: Tweenie = this.tw;
        var var84: (Void -> Dynamic) = () -> this.rightCornerTop.y;
        var var85: (Void -> Float);
        if (var84 == null) {
            var85 = null;
        } else {
            var85 = () -> cast(var84(), Float);
        }
        var var86: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RightCornerTop: HSprite = this.rightCornerTop;
        arg0RightCornerTop.posChanged = true;
        arg0RightCornerTop.y = cast(_setV, Float);
    };
        var var87: ((Float) -> Void);
        var87 = var86;
        var rightCornerTopY: Float = this.rightCornerTop.y;
        var var95: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var95 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var95 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw5, var85, var87, null, rightCornerTopY + var95, 200.0);
        var tw6: Tweenie = this.tw;
        var var104: (Void -> Dynamic) = () -> this.rightCornerBot.y;
        var var105: (Void -> Float);
        if (var104 == null) {
            var105 = null;
        } else {
            var105 = () -> cast(var104(), Float);
        }
        var var106: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RightCornerBot: HSprite = this.rightCornerBot;
        arg0RightCornerBot.posChanged = true;
        arg0RightCornerBot.y = cast(_setV, Float);
    };
        var var107: ((Float) -> Void);
        var107 = var106;
        var rightCornerBotY: Float = this.rightCornerBot.y;
        var var115: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var115 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var115 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw6, var105, var107, null, rightCornerBotY + var115, 200.0);
        for (spr in this.rightMidSprites) {
            var tw7: Tweenie;
            tw7 = this.tw;
            var var126: (Void -> Dynamic);
            var126 = () -> spr.y;
            var var127: (Void -> Float);
            if (var126 == null) {
                var127 = null;
            } else {
                var127 = () -> cast(var126(), Float);
            }
            var var128: ((Dynamic) -> Void);
            var128 = function(_setV: Dynamic) {
        spr.posChanged = true;
        spr.y = cast(_setV, Float);
    };
            var var129: ((Float) -> Void);
            var129 = var128;
            var sprY: Float;
            sprY = spr.y;
            var var136: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var136 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var136 = hxd.Window.getInstance().get_height();
            }
            _tween = Tweenie.inlineL357(tw7, var127, var129, null, sprY + var136, 200.0);
        }
        var cd2: Cooldown = this.cd;
        var var146: Float = 0.2 * this.cd.baseFps;
        var destroy2: (Void -> Void) = this.destroy;
        var var150: Float = Math.ffloor(var146 * 1000.0) / 1000.0;
        var var36: CdInst = cd2._getCdObject(268435456);
        if (var36 == null || !(var150 < var36.frames) || !false) {
            if (var150 <= 0.0) {
                if (var36 != null) {
                    cd2.cdList.remove(var36);
                    var36.frames = 0.0;
                    var36.cb = null;
                    cd2.fastCheck.remove(var36.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (var36 != null) {
                    var36.frames = var150;
                } else {
                    cd2.cdList.push(new CdInst(268435456, var150));
                }
            }
            if (destroy2 != null) {
                if (var150 <= 0.0) {
                    destroy2();
                } else {
                    var var170: CdInst;
                    var170 = cd2._getCdObject(268435456);
                    if (var170 == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    var170.cb = destroy2;
                }
            }
        }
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
        var fControl2: h2d.Flow = this.fControl;
        if (fControl2 != null && fControl2.parent != null) {
            fControl2.parent.removeChild(fControl2);
        }
        var clYes2: ControlLabel = this.clYes;
        if (clYes2 != null && clYes2.parent != null) {
            clYes2.parent.removeChild(clYes2);
        }
    }

    public override function update(): Void {
        var parent2: tool.Controller;
        var var55: Int;
        var var63: Bool;
        var var67: Int;
        var var17: Bool;
        var var79: Int;
        var var19: Bool;
        var var89: Bool;
        super.update();
        if (this.controller != null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                    var55 = parent2.get_bindings().primary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var55 >= 0) {
                        var63 = hxd.Key.isPressed(var55);
                    } else {
                        var63 = false;
                    }
                    if (!var63) {
                        var67 = parent2.get_bindings().secondary[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var67 >= 0) {
                            var17 = hxd.Key.isPressed(var67);
                        } else {
                            var17 = false;
                        }
                    } else {
                        var17 = true;
                    }
                    if (!var17) {
                        var79 = parent2.get_bindings().third[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var79 >= 0) {
                            var19 = hxd.Key.isPressed(var79);
                        } else {
                            var19 = false;
                        }
                        var89 = var19;
                    } else {
                        var89 = true;
                    }
                } else {
                    var89 = true;
                }
            } else {
                var89 = false;
            }
            if (var89) {
                Audio.ME.playUIEvent(this.validSfx, null);
                this.close();
            }
        }
        if (this.from != null && this.from.destroyed) {
            this.destroyed = true;
        }
    }
}
