// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Cinematic;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;
import ui.icon.Icon;

class LogManager extends Process {
    public var content: Array<{ var e: h2d.Flow; var t: Float; }>;
    public var taunts: Array<{ var e: h2d.Flow; var t: Float; }>;
    public var achievements: Array<(Void -> Void)>;
    public var tauntWrapper: h2d.Object;
    public var cm: Cinematic;

    public function new(p: Pkg_libs_Process) {
        super(p);
        this.cm = new Cinematic(60);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        this.tauntWrapper = new h2d.Object(null);
        Main.ME.root.addChildAt(this.tauntWrapper, Const.ROOT_DP_MAX);
        this.content = ([] : Array<{ var e: h2d.Flow; var t: Float; }>);
        this.taunts = ([] : Array<{ var e: h2d.Flow; var t: Float; }>);
        this.achievements = ([] : Array<(Void -> Void)>);
    }

    public function text(str: String, c: Null<Int> = 12898011, icon: h2d.Tile, durationMul: Null<Float> = 1.0): Void {
        var bmp: h2d.Bitmap = (icon != null ? new h2d.Bitmap(icon, null) : null);
        this.textBmp(str, c, bmp, durationMul);
    }

    public function textBmp(str: String, c: Null<Int> = 12898011, bmp: h2d.Bitmap, durationMul: Null<Float> = 1.0): Void {
        var tw2: Tweenie;
        var fn: (Void -> Dynamic);
        var fn2: (Void -> Float);
        var fn3: ((Dynamic) -> Void);
        var fn4: ((Float) -> Void);
        var _tween: Tween;
        var e2: h2d.Flow;
        var y: Float;
        var scaleX: Float;
        var tw3: Tweenie;
        var fn5: (Void -> Dynamic);
        var fn6: (Void -> Float);
        var fn7: ((Dynamic) -> Void);
        var fn8: ((Float) -> Void);
        var tw4: Tweenie;
        var customStageWidth: Int;
        var value: Float;
        var fn9: (Void -> Dynamic);
        var fn10: (Void -> Float);
        var fn11: ((Dynamic) -> Void);
        var fn12: ((Float) -> Void);
        var tw5: Tweenie;
        var fn13: (Void -> Dynamic);
        var fn14: (Void -> Float);
        var fn15: ((Dynamic) -> Void);
        var iPoint: ((Float) -> Void);

        var timeDisplay: Float = cast(durationMul, Float) * (1.5 + str.length * 0.09);
        if (this.content.length > 0) {
            var lastText: h2d.Object = this.content[0].e.getObjectByName("text");
            if (lastText != null) {
                if (Std.downcast(lastText, Text).text == str) {
                    this.content[0].t = super.secToFrames(timeDisplay);
                    tw2 = this.tw;
                    _tween = tw2.create_(function(): Dynamic { return this.content[0].e.alpha; }, function(rtV: Dynamic): Void { this.content[0].e.alpha = cast(rtV, Float); }, 0.2, 1.0, TType.TEaseOut, 200.0);
                    return;
                }
            }
        }
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        if (bmp != null) {
            fb.addChild(bmp);
        }
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEvent", n);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(centerFactorX, Float);
        boxPivot.centerFactorY = cast(centerFactorY, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        if (zzSmooth != null) {
            box.smooth = zzSmooth;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var tf: Text = new Text(fb, true, null);
        tf.name = "text";
        tf.set_text(str);
        tf.set_textColor(cast(c, Int));
        fb.onBeforeReflow = () -> {
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var maxWidthWanted: Float = 50.0 * customStageWidth2 / 100.0;
        tf.maxWidthWanted = maxWidthWanted;
        tf.onResize();
        tf.onResize();
        if (bmp != null) {
            var pixelScale: Float = this.get_pixelScale();
            bmp.scaleX = pixelScale;
            bmp.scaleY = pixelScale;
        }
        var n3: Int = Std.int(this.get_pixelScale() * 5.0);
        fb.set_horizontalSpacing(n3);
        return;
    };
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var iPoint2: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var width: Float;
        var height: Float;
        var pivot: SpritePivot;
        var pivot6: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var iPoint: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var width2: Float;
        var height2: Float;
        var pivot7: SpritePivot;
        var pivot8: SpritePivot;
        var n2: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
            frameData2 = box.frameData;
            box.rawTile.setPosition(frameData2.x, frameData2.y);
            box.rawTile.setSize(frameData2.wid, frameData2.hei);
            realX2 = frameData2.realX;
            realY2 = frameData2.realY;
            realWid2 = frameData2.realWid;
            realHei2 = frameData2.realHei;
            iPoint2 = new h2d.col.IPoint();
            pivot2 = box.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                iPoint2.x = -Std.int(box.pivot.coordX + realX2);
                iPoint2.y = -Std.int(box.pivot.coordY + realY2);
            } else {
                pivot3 = box.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    iPoint2.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                    iPoint2.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                }
            }
        } else {
            width = box.rawTile.width;
            height = box.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            pivot = box.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint2.x = -Std.int(box.pivot.coordX);
                iPoint2.y = -Std.int(box.pivot.coordY);
            } else {
                pivot6 = box.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint2.x = -Std.int(width * box.pivot.centerFactorX);
                    iPoint2.y = -Std.int(height * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = iPoint2.x;
        box.rawTile.dy = iPoint2.y;
        var rawTileWidth: Int = box.rawTile.width;
        var scaleX: Float = n2 / rawTileWidth;
        box.scaleX = scaleX;
        var tw4: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
            frameData3 = box.frameData;
            box.rawTile.setPosition(frameData3.x, frameData3.y);
            box.rawTile.setSize(frameData3.wid, frameData3.hei);
            realX3 = frameData3.realX;
            realY3 = frameData3.realY;
            realWid3 = frameData3.realWid;
            realHei3 = frameData3.realHei;
            iPoint = new h2d.col.IPoint();
            pivot4 = box.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                iPoint.x = -Std.int(box.pivot.coordX + realX3);
                iPoint.y = -Std.int(box.pivot.coordY + realY3);
            } else {
                pivot5 = box.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    iPoint.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                    iPoint.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                }
            }
        } else {
            width2 = box.rawTile.width;
            height2 = box.rawTile.height;
            iPoint = new h2d.col.IPoint();
            pivot7 = box.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint.x = -Std.int(box.pivot.coordX);
                iPoint.y = -Std.int(box.pivot.coordY);
            } else {
                pivot8 = box.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint.x = -Std.int(width2 * box.pivot.centerFactorX);
                    iPoint.y = -Std.int(height2 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = iPoint.x;
        box.rawTile.dy = iPoint.y;
        var rawTileHeight: Int = box.rawTile.height;
        var scaleY: Float = tw4 / rawTileHeight;
        box.scaleY = scaleY;
        var x: Float = fb.get_outerWidth() >> 1;
        var n4: Int = fb.get_outerHeight() >> 1;
        var n5: Int = Std.int(this.get_pixelScale() * (bmp != null ? 0.0 : 1.5));
        box.x = x;
        box.y = n4 + n5;
        return;
    };
        var rtFlow = fb;
        var rtX: Float = -fb.get_outerWidth();
        fb.x = rtX;
        var content: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames: Float = super.secToFrames(timeDisplay);
        content.unshift({ e: fb, t: secToFrames });
        var scaleX2: Float = 0.0;
        var n6: Int = 0;
        for (item in this.content) {
            if (n6 == 0) {
                e2 = item.e;
                y = Std.int(scaleX2);
                e2.y = y;
            } else {
                scaleX = scaleX2 - (item.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                scaleX2 = scaleX;
                tw3 = this.tw;
                tw3.create_(function(): Dynamic { return item.e.y; }, function(rtV: Dynamic): Void { var rtTile = item.e; rtTile.y = cast(rtV, Float); }, null, Std.int(scaleX), TType.TEaseIn, 300.0);
            }
            tw4 = this.tw;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            value = customStageWidth - item.e.get_outerWidth();
            tw4.create_(function(): Dynamic { return item.e.x; }, function(rtV: Dynamic): Void { var rtTile = item.e; rtTile.x = cast(rtV, Float); }, null, Std.int(value) >> 1, TType.TEaseOut, 400.0);
            tw5 = this.tw;
            tw5.create_(function(): Dynamic { return item.e.alpha; }, function(rtV: Dynamic): Void { item.e.alpha = cast(rtV, Float); }, null, (n6 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            n6++;
        }
        var tw6: Tweenie = this.tw;

        tw6.create_(function(): Dynamic { return fb.alpha; }, function(alpha: Dynamic): Void { fb.alpha = cast(alpha, Float); }, cast 0, 1.0, TType.TEaseOut, 200.0);
        var rtHide = ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
        rtFlow.set_visible(!rtHide);
    }

    public function titleWithIconList(title: String, iconList: Array<h2d.Tile>, c: Null<Int> = 16760576, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 4.0));
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "boxEventBig", n);
        if (fb != null) {
            fb.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        var box: HSprite = hSprite;
        fb.getProperties(box).set_isAbsolute(true);
        var line: h2d.Flow = new h2d.Flow(fb);
        line.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var bmp: h2d.Bitmap = (icon != null ? new h2d.Bitmap(icon, line) : null);
        var tf: Text = new Text(line, true, null);
        tf.set_text(title);
        tf.set_textColor(cast(c, Int));
        line.onBeforeReflow = function(): Void {
            var n2: Int = Std.int(this.get_pixelScale() * 2.0);
            line.set_horizontalSpacing(n2);
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var maxWidthWanted: Float = 50.0 * customStageWidth / 100.0;
            tf.maxWidthWanted = maxWidthWanted;
            tf.onResize();
            tf.onResize();
            if (bmp != null) {
                var pixelScale: Float = this.get_pixelScale();
                bmp.scaleX = pixelScale;
                bmp.scaleY = pixelScale;
            }
        };
        var line1: h2d.Flow = new h2d.Flow(fb);
        line1.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        line1.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var bmps: Array<h2d.Bitmap> = ([] : Array<h2d.Bitmap>);
        for (icon1 in iconList) {
            bmps.push(new h2d.Bitmap(icon1, line1));
        }
        line1.onBeforeReflow = () -> {
        var y: Int = 0;
        while (true) {
            var length: Int = bmps.length;
            if (y >= length) {
                break;
            }
            var bmp: h2d.Bitmap = bmps[y];
            y++;
            var this2: LogManager = this;
            var pixelScale2: (Void -> Float) = this2.get_pixelScale;
            var pixelScale: Float = this2.get_pixelScale();
            var scaleX: Float = pixelScale * 0.5;
            bmp.scaleX = scaleX;
            bmp.scaleY = scaleX;
        }
        return;
    };
        var n3: Float;
        fb.onAfterReflow = () -> {
        var customStageWidth: h2d.col.IPoint;
        var value: Float;
        var value2: Float;
        var spritePivot: SpritePivot;
        var spritePivot2: SpritePivot;
        var iPoint: h2d.col.IPoint;
        var value3: Float;
        var value4: Float;
        var spritePivot3: SpritePivot;
        var spritePivot4: SpritePivot;
        var n4: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox1: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox1.x, fdbox1.y);
                box.rawTile.setSize(fdbox1.wid, fdbox1.hei);
                var rxbox1: Float = fdbox1.realX;
                var rybox1: Float = fdbox1.realY;
                var rwbox1: Float = fdbox1.realWid;
                var rhbox1: Float = fdbox1.realHei;
                customStageWidth = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    customStageWidth.x = -Std.int(box.pivot.coordX + rxbox1);
                    customStageWidth.y = -Std.int(box.pivot.coordY + rybox1);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        customStageWidth.x = -Std.int(rwbox1 * box.pivot.centerFactorX + rxbox1);
                        customStageWidth.y = -Std.int(rhbox1 * box.pivot.centerFactorY + rybox1);
                    }
                }
            } else {
                var twbox1: Float = box.rawTile.width;
                var thbox1: Float = box.rawTile.height;
                customStageWidth = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    customStageWidth.x = -Std.int(box.pivot.coordX);
                    customStageWidth.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        customStageWidth.x = -Std.int(twbox1 * box.pivot.centerFactorX);
                        customStageWidth.y = -Std.int(thbox1 * box.pivot.centerFactorY);
                    }
                }
            }
        box.rawTile.dx = customStageWidth.x;
        box.rawTile.dy = customStageWidth.y;
        var scaleX2: Float = n4 / box.rawTile.width;
        box.scaleX = scaleX2;
        var n3: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox2: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox2.x, fdbox2.y);
                box.rawTile.setSize(fdbox2.wid, fdbox2.hei);
                var rxbox2: Float = fdbox2.realX;
                var rybox2: Float = fdbox2.realY;
                var rwbox2: Float = fdbox2.realWid;
                var rhbox2: Float = fdbox2.realHei;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX + rxbox2);
                    iPoint.y = -Std.int(box.pivot.coordY + rybox2);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(rwbox2 * box.pivot.centerFactorX + rxbox2);
                        iPoint.y = -Std.int(rhbox2 * box.pivot.centerFactorY + rybox2);
                    }
                }
            } else {
                var twbox2: Float = box.rawTile.width;
                var thbox2: Float = box.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX);
                    iPoint.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(twbox2 * box.pivot.centerFactorX);
                        iPoint.y = -Std.int(thbox2 * box.pivot.centerFactorY);
                    }
                }
            }
        box.rawTile.dx = iPoint.x;
        box.rawTile.dy = iPoint.y;
        var rawTileHeight: Int = box.rawTile.height;
        var scaleY: Float = n3 / rawTileHeight;
        box.scaleY = scaleY;
        var x: Float = fb.get_outerWidth() >> 1;
        var n5: Int = fb.get_outerHeight() >> 1;
        var n6: Int = Std.int(this.get_pixelScale() * (icon != null ? 0.0 : 1.5));
        box.x = x;
        box.y = n5 + n6;
        return;
    };
        var target: h2d.Flow = fb;
        var value5: Float = 1.5 + title.length * 0.09;
        var negWidth: Float = -fb.get_outerWidth();
        fb.x = negWidth;
        var content: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames: Float = super.secToFrames(value5);
        content.unshift({ e: fb, t: secToFrames });
        var value6: Float = 0.0;
        var n7: Int = 0;
        for (scaleX2 in this.content) {
            if (n7 == 0) {
                var e2: h2d.Flow = scaleX2.e;
                var value7: Float = Std.int(value6);
                e2.y = value7;
            } else {
                n3 = value6 - (scaleX2.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                value6 = n3;
                var tw2: Tweenie = this.tw;

                tw2.create_(function(): Dynamic { return scaleX2.e.y; }, function(y: Dynamic): Void {
                    var eE: h2d.Flow = scaleX2.e;
                    eE.y = cast(y, Float);
                }, null, Std.int(n3), TType.TEaseIn, 300.0);
            }
            var tw3: Tweenie = this.tw;
            var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value8: Float = customStageWidth2 - scaleX2.e.get_outerWidth();

            tw3.create_(function(): Dynamic { return scaleX2.e.x; }, function(y: Dynamic): Void {
                var eE: h2d.Flow = scaleX2.e;
                eE.x = cast(y, Float);
            }, null, Std.int(value8) >> 1, TType.TEaseOut, 400.0);
            var tw4: Tweenie = this.tw;

            tw4.create_(function(): Dynamic { return scaleX2.e.alpha; }, function(y: Dynamic): Void { scaleX2.e.alpha = cast(y, Float); }, null, (n7 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            n7++;
        }
        var tw5: Tweenie = this.tw;

        tw5.create_(function(): Dynamic { return fb.alpha; }, function(y: Dynamic): Void { fb.alpha = cast(y, Float); }, cast 0, 1.0, TType.TEaseOut, 200.0);
        var hideUi: Bool = ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
        target.set_visible(!hideUi);
    }

    public function twitchTaunt(user: String, str: String, c: Int): Void {
        var f: h2d.Flow = new h2d.Flow(this.tauntWrapper);
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value: Float = 0.2 + Math.random() * 0.49999999999999994;
        f.x = customStageWidth * value;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var y: Float = customStageHeight * (0.5 + (0.15 + Math.random() * 0.27) * (Std.random(2) * 2 - 1));
        f.y = y;
        var rotation: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        f.rotation = rotation;
        var t: Text = new Text(f, true, true);
        t.set_text(str);
        t.set_textColor(c);
        t.onResize();
        f.getProperties(t).set_isAbsolute(true);
        var x: Float = -Std.int(t.get_textWidth() * t.scaleX) * 0.5;
        t.x = x;
        var y2: Float = -Std.int(t.get_textHeight() * t.scaleY) * 0.5;
        t.y = y2;
        var u: Text = new Text(f, null, null);
        u.set_text(user);
        u.set_textColor(7443643);
        u.onResize();
        f.getProperties(u).set_isAbsolute(true);
        var x2: Float = -Std.int(u.get_textWidth() * u.scaleX) * 0.5;
        u.x = x2;
        var y3: Float = -Std.int(u.get_textHeight() * u.scaleY) * 0.75 - Std.int(t.get_textHeight() * t.scaleY) * 0.5;
        u.y = y3;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return f.scaleX; }, function(_setV: Dynamic) {
        f.scaleX = cast(_setV, Float);
    }, 3.0 + Math.random() * -1.0, 1.0, TType.TElasticEnd, 200.0);
        _tween.update(function() {
        var fScaleX: Float = f.scaleX;
        f.scaleY = fScaleX;
    });
        var tw3: Tweenie = this.tw;

        _tween = tw3.create_(function(): Dynamic { return f.rotation; }, function(_setV: Dynamic) {
        f.rotation = cast(_setV, Float);
    }, null, f.rotation + Math.random() * 0.05 * (Std.random(2) * 2 - 1), TType.TEaseOut, (1.5 + Math.random() * 0.5) * 1000.0);
        var taunts: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.taunts;
        var secToFrames: Float = super.secToFrames(3.0);
        taunts.push({ e: f, t: secToFrames });
    }

    public function twitch(str: String, title: String, c: Null<Int> = 12179450, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEvent", n);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(centerFactorX, Float);
        boxPivot.centerFactorY = cast(centerFactorY, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        if (zzSmooth != null) {
            box.smooth = zzSmooth;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var bmp: h2d.Bitmap = (icon != null ? new h2d.Bitmap(icon, fb) : null);
        var fDesc: h2d.Flow = new h2d.Flow(fb);
        fDesc.set_isVertical(true);
        if (title != null) {
            var tf: Text = new Text(fDesc, null, null);
            tf.set_text(title);
            tf.set_textColor(16762368);
        }
        var tf1: Text = new Text(fDesc, true, null);
        tf1.set_text(str);
        tf1.set_textColor(cast(c, Int));
        fb.onBeforeReflow = function(): Void {
            tf1.maxWidthWanted = (50.0 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / 100.0 : Float);
            tf1.onResize();
            tf1.onResize();
            if (bmp != null) {
                var pixelScale: Float = this.get_pixelScale();
                bmp.scaleX = pixelScale;
                bmp.scaleY = pixelScale;
            }
            fb.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        };
        fb.onAfterReflow = function(): Void {
            var n2: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
            var iPoint: h2d.col.IPoint;
            var value: Float;
            var value2: Float;
            var spritePivot: SpritePivot;
            var spritePivot2: SpritePivot;
            if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox1: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox1.x, fdbox1.y);
                box.rawTile.setSize(fdbox1.wid, fdbox1.hei);
                var rxbox1: Float = fdbox1.realX;
                var rybox1: Float = fdbox1.realY;
                var rwbox1: Float = fdbox1.realWid;
                var rhbox1: Float = fdbox1.realHei;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX + rxbox1);
                    iPoint.y = -Std.int(box.pivot.coordY + rybox1);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(rwbox1 * box.pivot.centerFactorX + rxbox1);
                        iPoint.y = -Std.int(rhbox1 * box.pivot.centerFactorY + rybox1);
                    }
                }
            } else {
                var twbox1: Float = box.rawTile.width;
                var thbox1: Float = box.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX);
                    iPoint.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(twbox1 * box.pivot.centerFactorX);
                        iPoint.y = -Std.int(thbox1 * box.pivot.centerFactorY);
                    }
                }
            }
            box.rawTile.dx = iPoint.x;
            box.rawTile.dy = iPoint.y;
            var scaleX: Float = n2 / box.rawTile.width;
            box.scaleX = scaleX;
            var n3: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
            var iPoint2: h2d.col.IPoint;
            var value3: Float;
            var value4: Float;
            var spritePivot3: SpritePivot;
            var spritePivot4: SpritePivot;
            if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox2: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox2.x, fdbox2.y);
                box.rawTile.setSize(fdbox2.wid, fdbox2.hei);
                var rxbox2: Float = fdbox2.realX;
                var rybox2: Float = fdbox2.realY;
                var rwbox2: Float = fdbox2.realWid;
                var rhbox2: Float = fdbox2.realHei;
                iPoint2 = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint2.x = -Std.int(box.pivot.coordX + rxbox2);
                    iPoint2.y = -Std.int(box.pivot.coordY + rybox2);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint2.x = -Std.int(rwbox2 * box.pivot.centerFactorX + rxbox2);
                        iPoint2.y = -Std.int(rhbox2 * box.pivot.centerFactorY + rybox2);
                    }
                }
            } else {
                var twbox2: Float = box.rawTile.width;
                var thbox2: Float = box.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint2.x = -Std.int(box.pivot.coordX);
                    iPoint2.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint2.x = -Std.int(twbox2 * box.pivot.centerFactorX);
                        iPoint2.y = -Std.int(thbox2 * box.pivot.centerFactorY);
                    }
                }
            }
            box.rawTile.dx = iPoint2.x;
            box.rawTile.dy = iPoint2.y;
            var scaleY: Float = n3 / box.rawTile.height;
            box.scaleY = scaleY;
            var x: Float = fb.get_outerWidth() >> 1;
            var n4: Int = fb.get_outerHeight() >> 1;
            var n5: Int = Std.int(this.get_pixelScale() * (bmp != null ? 0.0 : 1.5));
            box.x = x;
            box.y = n4 + n5;
        };
        var target: h2d.Flow = fb;
        var value5: Float = 0.66 * (1.5 + str.length * 0.09);
        var negWidth: Float = -fb.get_outerWidth();
        fb.x = negWidth;
        var content: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var lifeFrames: Float = super.secToFrames(value5);
        content.unshift({ e: fb, t: lifeFrames });
        var value6: Float = 0.0;
        var n6: Int = 0;
        for (item in this.content) {
            if (n6 == 0) {
                var e2: h2d.Flow;
                e2 = item.e;
                var value7: Float;
                value7 = Std.int(value6);
                e2.y = value7;
            } else {
                var value8: Float;
                value8 = value6 - (item.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                value6 = value8;
                var tw2: Tweenie;
                tw2 = this.tw;

                tw2.create_(function(): Dynamic { return item.e.y; }, function(y: Dynamic): Void {
                    var eE: h2d.Flow = item.e;
                    eE.y = cast(y, Float);
                }, null, Std.int(value8), TType.TEaseIn, 300.0);
            }
            var tw3: Tweenie;
            tw3 = this.tw;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var value9: Float;
            value9 = customStageWidth - item.e.get_outerWidth();

            tw3.create_(function(): Dynamic { return item.e.x; }, function(y: Dynamic): Void {
                var eE: h2d.Flow = item.e;
                eE.x = cast(y, Float);
            }, null, Std.int(value9) >> 1, TType.TEaseOut, 400.0);
            var tw4: Tweenie;
            tw4 = this.tw;

            tw4.create_(function(): Dynamic { return item.e.alpha; }, function(y: Dynamic): Void { item.e.alpha = cast(y, Float); }, null, (n6 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            n6++;
        }
        var tw5: Tweenie = this.tw;

        tw5.create_(function(): Dynamic { return fb.alpha; }, function(y: Dynamic): Void { fb.alpha = cast(y, Float); }, cast 0, 1.0, TType.TEaseOut, 200.0);
        var hideUi: Bool = ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
        target.set_visible(!hideUi);
    }

    public function elite(name: String): Void {
        this.text(GetText.inlineL113(Lang.t, "::name:: !", { _name: name }), Text.COLORS.get("MO"), Assets.gameElements.getTile("elite", (null : libs.heaps.slib.TileFlipMode)), null);
    }

    public function textWithTitle(title: String, str: String, c: Null<Int> = 16760576, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEventBig", n);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(centerFactorX, Float);
        boxPivot.centerFactorY = cast(centerFactorY, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        if (zzSmooth != null) {
            box.smooth = zzSmooth;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var line: h2d.Flow = new h2d.Flow(fb);
        line.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var bmp: h2d.Bitmap = (icon != null ? new h2d.Bitmap(icon, line) : null);
        var tf: Text = new Text(line, true, null);
        tf.set_text(title);
        tf.set_textColor(cast(c, Int));
        line.onBeforeReflow = function(): Void {
            line.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
            tf.maxWidthWanted = (50.0 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / 100.0 : Float);
            tf.onResize();
            tf.onResize();
            if (bmp != null) {
                var pixelScale: Float = this.get_pixelScale();
                bmp.scaleX = pixelScale;
                bmp.scaleY = pixelScale;
            }
        };
        var tf1: Text = new Text(fb, true, null);
        tf1.set_text(str);
        tf1.set_textColor(12898011);
        fb.onBeforeReflow = () -> {
        fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 3.0));
        line.set_needReflow(true);
        tf1.maxWidthWanted = (50.0 * (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / 100.0 : Float);
        tf1.onResize();
        tf1.onResize();
        return;
    };
        var iPoint: ((Float) -> Void);
        fb.onAfterReflow = () -> {
        var iPoint2: h2d.col.IPoint;
        var value: Float;
        var value2: Float;
        var spritePivot: SpritePivot;
        var spritePivot2: SpritePivot;
        var iPoint: h2d.col.IPoint;
        var value3: Float;
        var value4: Float;
        var spritePivot3: SpritePivot;
        var spritePivot4: SpritePivot;
        var n2: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox1: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox1.x, fdbox1.y);
                box.rawTile.setSize(fdbox1.wid, fdbox1.hei);
                var rxbox1: Float = fdbox1.realX;
                var rybox1: Float = fdbox1.realY;
                var rwbox1: Float = fdbox1.realWid;
                var rhbox1: Float = fdbox1.realHei;
                iPoint2 = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint2.x = -Std.int(box.pivot.coordX + rxbox1);
                    iPoint2.y = -Std.int(box.pivot.coordY + rybox1);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint2.x = -Std.int(rwbox1 * box.pivot.centerFactorX + rxbox1);
                        iPoint2.y = -Std.int(rhbox1 * box.pivot.centerFactorY + rybox1);
                    }
                }
            } else {
                var twbox1: Float = box.rawTile.width;
                var thbox1: Float = box.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint2.x = -Std.int(box.pivot.coordX);
                    iPoint2.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint2.x = -Std.int(twbox1 * box.pivot.centerFactorX);
                        iPoint2.y = -Std.int(thbox1 * box.pivot.centerFactorY);
                    }
                }
            }
        box.rawTile.dx = iPoint2.x;
        box.rawTile.dy = iPoint2.y;
        var scaleX: Float = n2 / box.rawTile.width;
        box.scaleX = scaleX;
        var n3: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox2: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox2.x, fdbox2.y);
                box.rawTile.setSize(fdbox2.wid, fdbox2.hei);
                var rxbox2: Float = fdbox2.realX;
                var rybox2: Float = fdbox2.realY;
                var rwbox2: Float = fdbox2.realWid;
                var rhbox2: Float = fdbox2.realHei;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX + rxbox2);
                    iPoint.y = -Std.int(box.pivot.coordY + rybox2);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(rwbox2 * box.pivot.centerFactorX + rxbox2);
                        iPoint.y = -Std.int(rhbox2 * box.pivot.centerFactorY + rybox2);
                    }
                }
            } else {
                var twbox2: Float = box.rawTile.width;
                var thbox2: Float = box.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX);
                    iPoint.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(twbox2 * box.pivot.centerFactorX);
                        iPoint.y = -Std.int(thbox2 * box.pivot.centerFactorY);
                    }
                }
            }
        box.rawTile.dx = iPoint.x;
        box.rawTile.dy = iPoint.y;
        var scaleY: Float = n3 / box.rawTile.height;
        box.scaleY = scaleY;
        var x: Float = fb.get_outerWidth() >> 1;
        var n4: Int = fb.get_outerHeight() >> 1;
        var n5: Int = Std.int(this.get_pixelScale() * (icon != null ? 0.0 : 1.5));
        box.x = x;
        box.y = n4 + n5;
        return;
    };
        var target: h2d.Flow = fb;
        var value5: Float = 1.5 + str.length * 0.09;
        var negWidth: Float = -fb.get_outerWidth();
        fb.x = negWidth;
        var content: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var lifeFrames: Float = super.secToFrames(value5);
        content.unshift({ e: fb, t: lifeFrames });
        var value6: Float = 0.0;
        var n6: Int = 0;
        for (item in this.content) {
            if (n6 == 0) {
                var e2: h2d.Flow = item.e;
                var value7: Float = Std.int(value6);
                e2.y = value7;
            } else {
                var value8: Float = value6 - (item.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                value6 = value8;
                var tw2: Tweenie = this.tw;

                tw2.create_(function(): Dynamic { return item.e.y; }, function(y: Dynamic): Void {
                    var eE: h2d.Flow = item.e;
                    eE.y = cast(y, Float);
                }, null, Std.int(value8), TType.TEaseIn, 300.0);
            }
            var tw3: Tweenie = this.tw;
            var value9: Float = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - item.e.get_outerWidth();

            tw3.create_(function(): Dynamic { return item.e.x; }, function(y: Dynamic): Void {
                var eE: h2d.Flow = item.e;
                eE.x = cast(y, Float);
            }, null, Std.int(value9) >> 1, TType.TEaseOut, 400.0);
            var tw4: Tweenie = this.tw;

            tw4.create_(function(): Dynamic { return item.e.alpha; }, function(y: Dynamic): Void { item.e.alpha = cast(y, Float); }, null, (n6 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            n6++;
        }
        var tw5: Tweenie = this.tw;

        tw5.create_(function(): Dynamic { return fb.alpha; }, function(y: Dynamic): Void { fb.alpha = cast(y, Float); }, cast 0, 1.0, TType.TEaseOut, 200.0);
        var hideUi: Bool = ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
        target.set_visible(!hideUi);
    }

    public function displayAchievements(title: String, desc: String, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(false);
        fb.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth5: Null<Bool> = null;
        var zzSmooth4: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEventBig", n, null);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(centerFactorX, Float);
        boxPivot.centerFactorY = cast(centerFactorY, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        if (zzSmooth4 != null) {
            box.smooth = zzSmooth4;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var bmp: h2d.Bitmap = new h2d.Bitmap(icon, fb);
        var outline: HSprite = new HSprite(Assets.ui, "boxAchievement", 0, null);
        if (bmp != null) {
            bmp.addChild(outline);
        }
        var outlinePivot: SpritePivot = outline.pivot;
        outlinePivot.centerFactorX = 0.0;
        outlinePivot.centerFactorY = 0.0;
        outlinePivot.usingFactor = true;
        outlinePivot.isUndefined = false;
        if (zzSmooth5 != null) {
            outline.smooth = zzSmooth5;
        }
        outline.scaleX = 2.0;
        outline.scaleY = 2.0;
        var fText: h2d.Flow = new h2d.Flow(fb);
        fText.set_isVertical(true);
        var tfTitle: Text = new Text(fText, true, null);
        tfTitle.set_text(GetText.inlineL113(Lang.t, "Haut fait : ::title::", { _title: title }));
        tfTitle.set_textColor(16760576);
        var tfDesc: Text = new Text(fText, null, null);
        tfDesc.set_text(desc);
        tfDesc.set_textColor(12898011);
        fb.onBeforeReflow = () -> {
        var customStageWidth: Int;
        var customStageWidth2: Int;
        var scaleX: Float = this.get_pixelScale() * 0.5;
        bmp.scaleX = scaleX;
        bmp.scaleY = scaleX;
        var n2: Int = Std.int(this.get_pixelScale() * 3.0);
        fb.set_horizontalSpacing(n2);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var maxWidthWanted: Float = 50.0 * (customStageWidth * 0.5) / 100.0;
        tfTitle.maxWidthWanted = maxWidthWanted;
        tfTitle.onResize();
        tfTitle.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth2 = hxd.Window.getInstance().get_width();
        }
        var maxWidthWanted2: Float = 50.0 * (customStageWidth2 * 0.5) / 100.0;
        tfDesc.maxWidthWanted = maxWidthWanted2;
        tfDesc.onResize();
        tfDesc.onResize();
        var n3: Int = Std.int(this.get_pixelScale() * 3.0);
        fText.set_verticalSpacing(n3);
        fText.reflow();
        return;
    };
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var iPoint: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var width: Float;
        var height: Float;
        var pivot: SpritePivot;
        var pivot6: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var iPoint2: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var width2: Float;
        var height2: Float;
        var pivot7: SpritePivot;
        var pivot8: SpritePivot;
        var n2: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
            frameData2 = box.frameData;
            box.rawTile.setPosition(frameData2.x, frameData2.y);
            box.rawTile.setSize(frameData2.wid, frameData2.hei);
            realX2 = frameData2.realX;
            realY2 = frameData2.realY;
            realWid2 = frameData2.realWid;
            realHei2 = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            pivot2 = box.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                iPoint.x = -Std.int(box.pivot.coordX + realX2);
                iPoint.y = -Std.int(box.pivot.coordY + realY2);
            } else {
                pivot3 = box.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                }
            }
        } else {
            width = box.rawTile.width;
            height = box.rawTile.height;
            iPoint = new h2d.col.IPoint();
            pivot = box.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(box.pivot.coordX);
                iPoint.y = -Std.int(box.pivot.coordY);
            } else {
                pivot6 = box.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint.x = -Std.int(width * box.pivot.centerFactorX);
                    iPoint.y = -Std.int(height * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = iPoint.x;
        box.rawTile.dy = iPoint.y;
        var rawTileWidth: Int = box.rawTile.width;
        var scaleX2: Float = n2 / rawTileWidth;
        box.scaleX = scaleX2;
        var n4: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
            frameData3 = box.frameData;
            box.rawTile.setPosition(frameData3.x, frameData3.y);
            box.rawTile.setSize(frameData3.wid, frameData3.hei);
            realX3 = frameData3.realX;
            realY3 = frameData3.realY;
            realWid3 = frameData3.realWid;
            realHei3 = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            pivot4 = box.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                iPoint2.x = -Std.int(box.pivot.coordX + realX3);
                iPoint2.y = -Std.int(box.pivot.coordY + realY3);
            } else {
                pivot5 = box.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                }
            }
        } else {
            width2 = box.rawTile.width;
            height2 = box.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            pivot7 = box.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint2.x = -Std.int(box.pivot.coordX);
                iPoint2.y = -Std.int(box.pivot.coordY);
            } else {
                pivot8 = box.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint2.x = -Std.int(width2 * box.pivot.centerFactorX);
                    iPoint2.y = -Std.int(height2 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = iPoint2.x;
        box.rawTile.dy = iPoint2.y;
        var rawTileHeight: Int = box.rawTile.height;
        var scaleY: Float = n4 / rawTileHeight;
        box.scaleY = scaleY;
        var x: Float = fb.get_outerWidth() >> 1;
        var n5: Int = fb.get_outerHeight() >> 1;
        var n6: Int = Std.int(this.get_pixelScale() * (icon != null ? 0.0 : 1.5));
        box.x = x;
        box.y = n5 + n6;
        return;
    };
        fb.alpha = 0.0;
        this.achievements.push(() -> {
        var e2: h2d.Flow;
        var y: Float;
        var value: Float;
        var tw2: Tweenie;
        var fn: (Void -> Dynamic);
        var fn3: (Void -> Float);
        var fn2: ((Dynamic) -> Void);
        var fn4: ((Float) -> Void);
        var tw3: Tweenie;
        var customStageWidth3: Int;
        var value2: Float;
        var fn5: (Void -> Dynamic);
        var fn6: (Void -> Float);
        var width: ((Dynamic) -> Void);
        var fn7: ((Float) -> Void);
        var tw4: Tweenie;
        var fn8: (Void -> Dynamic);
        var fn9: (Void -> Float);
        var fn10: ((Dynamic) -> Void);
        var fn11: ((Float) -> Void);
        var fn12: (Void -> Float);
        var fn13: ((Float) -> Void);
        var fb2: h2d.Flow = fb;
        var rtFlow = fb;
        var value3: Float = 1.0 + desc.length * 0.09;
        var rtX: Float = -fb2.get_outerWidth();
        fb2.x = rtX;
        var content: Array<{var e: h2d.Flow; var t: Float;}> = cast this.content;
        var secToFrames: Float = this.secToFrames(value3);
        content.unshift({ e: fb2, t: secToFrames });
        var value4: Float = 0.0;
        var n7: Int = 0;
        for (item in this.content) {
            if (n7 == 0) {
                e2 = item.e;
                y = Std.int(value4);
                e2.y = y;
            } else {
                value = value4 - (item.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                value4 = value;
                tw2 = this.tw;
                tw2.create_(function(): Dynamic { return item.e.y; }, function(rtV: Dynamic): Void { var rtTile = item.e; rtTile.y = cast(rtV, Float); }, null, Std.int(value), TType.TEaseIn, 300.0);
            }
            tw3 = this.tw;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth3 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth3 = hxd.Window.getInstance().get_width();
            }
            value2 = customStageWidth3 - item.e.get_outerWidth();
            tw3.create_(function(): Dynamic { return item.e.x; }, function(rtV: Dynamic): Void { var rtTile = item.e; rtTile.x = cast(rtV, Float); }, null, Std.int(value2) >> 1, TType.TEaseOut, 400.0);
            tw4 = this.tw;
            tw4.create_(function(): Dynamic { return item.e.alpha; }, function(rtV: Dynamic): Void { item.e.alpha = cast(rtV, Float); }, null, (n7 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            n7++;
        }
        var tw5: Tweenie = this.tw;
        tw5.create_(function(): Dynamic { return fb2.alpha; }, function(rtV: Dynamic): Void { fb2.alpha = cast(rtV, Float); }, cast 0, 1.0, TType.TEaseOut, 200.0);
        var rtHide = ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
        fb2.set_visible(!rtHide);
        return;
    });
    }

    public function head(headKind: String): Void {
        var enumParam: String;
        var e2: h2d.Flow;
        var y: Float;
        var value: Float;
        var tw2: Tweenie;
        var fn: (Void -> Dynamic);
        var fn2: (Void -> Float);
        var fn3: ((Dynamic) -> Void);
        var fn4: ((Float) -> Void);
        var tw3: Tweenie;
        var customStageWidth: Int;
        var value2: Float;
        var fn5: (Void -> Dynamic);
        var fn6: (Void -> Float);
        var fn7: ((Dynamic) -> Void);
        var fn8: ((Float) -> Void);
        var tw4: Tweenie;
        var fn9: (Void -> Dynamic);
        var fn10: (Void -> Float);
        var fn11: ((Dynamic) -> Void);
        var fn12: ((Float) -> Void);
        var fn13: (Void -> Float);
        var fn14: ((Float) -> Void);
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEventBig", n2);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(centerFactorX, Float);
        boxPivot.centerFactorY = cast(centerFactorY, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        if (zzSmooth != null) {
            box.smooth = zzSmooth;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var title: Text = new Text(fb, true, null);
        title.set_textColor(16767232);
        title.set_text(GetText.inlineL113(Lang.t, "U35_HEAD_UNLOCKLOG_TITLE", null));
        title.set_textColor(55807);
        var item: tool.InventItem = tool.InventItem.fromItem(headKind, null);
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam221):
                    enumParam = enumParam221;
                case Active(enumParam222):
                    enumParam = enumParam222;
                case Talisman(enumParam223):
                    enumParam = enumParam223;
                case BagItem(enumParam224):
                    enumParam = enumParam224;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam225):
                    enumParam = enumParam225;
                case PreciousLoot(enumParam226):
                    enumParam = enumParam226;
                case Meta(enumParam227):
                    enumParam = enumParam227;
                case Perk(enumParam228):
                    enumParam = enumParam228;
                case Skin(enumParam229):
                    enumParam = enumParam229;
                case Head(enumParam230):
                    enumParam = enumParam230;
                case Aspect(enumParam231):
                    enumParam = enumParam231;
                case BossRushStatueUnlock(enumParam232):
                    enumParam = enumParam232;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var itemInfos: Rows.ItemRow2 = (cast item._itemData);
        var itemFlow: h2d.Flow = new h2d.Flow(fb);
        itemFlow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var bmp: Icon = Icon.createItemIcon(headKind, itemFlow);
        var itemTextFlow: h2d.Flow = new h2d.Flow(itemFlow);
        itemTextFlow.set_isVertical(true);
        var tf: Text = new Text(itemTextFlow, true, null);
        tf.set_textColor(16777156);
        tf.set_text(ItemTools.getBlueprintLocalizedName(itemInfos));
        var gpDesc: Text = new Text(itemTextFlow, null, null);
        gpDesc.set_textColor(16777156);
        gpDesc.set_text(item.getGameplayDesc(null));
        itemTextFlow.onBeforeReflow = () -> {
        var n: Int = Std.int(this.get_pixelScale() * 2.0);
        itemTextFlow.set_verticalSpacing(n);
        return;
    };
        itemFlow.onBeforeReflow = () -> {
        var customStageWidth2: Int;
        var dataItem: Int;
        var n: Int = Std.int(this.get_pixelScale() * 4.0);
        itemFlow.set_horizontalSpacing(n);
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth2 = hxd.Window.getInstance().get_width();
        }
        var maxWidthWanted: Float = 50.0 * customStageWidth2 / 100.0;
        tf.maxWidthWanted = maxWidthWanted;
        tf.onResize();
        tf.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            dataItem = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            dataItem = hxd.Window.getInstance().get_width();
        }
        var maxWidthWanted2: Float = 50.0 * dataItem / 100.0;
        gpDesc.maxWidthWanted = maxWidthWanted2;
        gpDesc.onResize();
        gpDesc.onResize();
        itemTextFlow.set_needReflow(true);
        return;
    };
        fb.onBeforeReflow = () -> {
        var customStageWidth3: Int;
        var n: Int = Std.int(this.get_pixelScale() * 5.0);
        fb.set_verticalSpacing(n);
        itemFlow.set_needReflow(true);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth3 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth3 = hxd.Window.getInstance().get_width();
        }
        var maxWidthWanted3: Float = 50.0 * customStageWidth3 / 100.0;
        title.maxWidthWanted = maxWidthWanted3;
        title.onResize();
        title.onResize();
        return;
    };
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var iPoint: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var width: Float;
        var height: Float;
        var pivot: SpritePivot;
        var pivot6: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var iPoint2: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var width2: Float;
        var height2: Float;
        var pivot7: SpritePivot;
        var pivot8: SpritePivot;
        var n3: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
            frameData2 = box.frameData;
            box.rawTile.setPosition(frameData2.x, frameData2.y);
            box.rawTile.setSize(frameData2.wid, frameData2.hei);
            realX2 = frameData2.realX;
            realY2 = frameData2.realY;
            realWid2 = frameData2.realWid;
            realHei2 = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            pivot2 = box.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                iPoint.x = -Std.int(box.pivot.coordX + realX2);
                iPoint.y = -Std.int(box.pivot.coordY + realY2);
            } else {
                pivot3 = box.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                }
            }
        } else {
            width = box.rawTile.width;
            height = box.rawTile.height;
            iPoint = new h2d.col.IPoint();
            pivot = box.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(box.pivot.coordX);
                iPoint.y = -Std.int(box.pivot.coordY);
            } else {
                pivot6 = box.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint.x = -Std.int(width * box.pivot.centerFactorX);
                    iPoint.y = -Std.int(height * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = iPoint.x;
        box.rawTile.dy = iPoint.y;
        var rawTileWidth: Int = box.rawTile.width;
        var scaleX: Float = n3 / rawTileWidth;
        box.scaleX = scaleX;
        var n4: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
            frameData3 = box.frameData;
            box.rawTile.setPosition(frameData3.x, frameData3.y);
            box.rawTile.setSize(frameData3.wid, frameData3.hei);
            realX3 = frameData3.realX;
            realY3 = frameData3.realY;
            realWid3 = frameData3.realWid;
            realHei3 = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            pivot4 = box.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                iPoint2.x = -Std.int(box.pivot.coordX + realX3);
                iPoint2.y = -Std.int(box.pivot.coordY + realY3);
            } else {
                pivot5 = box.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                }
            }
        } else {
            width2 = box.rawTile.width;
            height2 = box.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            pivot7 = box.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint2.x = -Std.int(box.pivot.coordX);
                iPoint2.y = -Std.int(box.pivot.coordY);
            } else {
                pivot8 = box.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint2.x = -Std.int(width2 * box.pivot.centerFactorX);
                    iPoint2.y = -Std.int(height2 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = iPoint2.x;
        box.rawTile.dy = iPoint2.y;
        var rawTileHeight: Int = box.rawTile.height;
        var scaleY: Float = n4 / rawTileHeight;
        box.scaleY = scaleY;
        var x: Float = fb.get_outerWidth() >> 1;
        var n5: Int = fb.get_outerHeight() >> 1;
        var n6: Int = Std.int(this.get_pixelScale() * (bmp != null ? 0.0 : 1.5));
        box.x = x;
        box.y = n5 + n6;
        return;
    };
        var rtFlow = fb;
        var rtX: Float = -fb.get_outerWidth();
        fb.x = rtX;
        var content: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames: Float = super.secToFrames(5.0);
        content.unshift({ e: fb, t: secToFrames });
        var value3: Float = 0.0;
        var n7: Int = 0;
        for (item2 in this.content) {
            if (n7 == 0) {
                e2 = item2.e;
                y = Std.int(value3);
                e2.y = y;
            } else {
                value = value3 - (item2.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                value3 = value;
                tw2 = this.tw;
                tw2.create_(function(): Dynamic { return item2.e.y; }, function(rtV: Dynamic): Void { var rtTile = item2.e; rtTile.y = cast(rtV, Float); }, null, Std.int(value), TType.TEaseIn, 300.0);
            }
            tw3 = this.tw;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            value2 = customStageWidth - item2.e.get_outerWidth();
            tw3.create_(function(): Dynamic { return item2.e.x; }, function(rtV: Dynamic): Void { var rtTile = item2.e; rtTile.x = cast(rtV, Float); }, null, Std.int(value2) >> 1, TType.TEaseOut, 400.0);
            tw4 = this.tw;
            tw4.create_(function(): Dynamic { return item2.e.alpha; }, function(rtV: Dynamic): Void { item2.e.alpha = cast(rtV, Float); }, null, (n7 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            n7++;
        }
        var tw5: Tweenie = this.tw;

        tw5.create_(function(): Dynamic { return fb.alpha; }, function(rtV: Dynamic): Void { fb.alpha = cast(rtV, Float); }, cast 0, 1.0, TType.TEaseOut, 200.0);
        var rtHide = ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
        rtFlow.set_visible(!rtHide);
    }

    public function blueprint(k: String, baseRarity: String, isRevealed: Bool, isScoring: Bool): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        var rarity: String = (baseRarity == null ? "Always" : baseRarity);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "boxEventBig", n);
        if (fb != null) {
            fb.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        var box: HSprite = hSprite;
        fb.getProperties(box).set_isAbsolute(true);
        var title: Text = new Text(fb, true, null);
        title.set_textColor(16767232);
        if (isScoring) {
            var step: Null<Int> = null;
            var rtIterator1356Rows = (cast (cast (Data.dailyReward.all)) : Array<{ var item: String; var step: Int; }>);
            var rtIterator1356Index: Int = 0;
            while (rtIterator1356Index < rtIterator1356Rows.length) {
                var dr = rtIterator1356Rows[rtIterator1356Index++];
                if (dr.item == k) {
                    step = dr.step;
                }
            }
            if (step == null) {
                throw k + " is not a daily reward";
            }
            title.set_text(GetText.inlineL113(Lang.t, "Schéma pour avoir terminé ::num:: fois le Défi Quotidien :", { _num: step }));
        } else {
            if (isRevealed) {
                var text: String = switch (rarity) {
                    case "Enigma": GetText.inlineL113(Lang.t, "U32_ENIGMA_SKIN_UNLOCK", null);
                    case "Rare": GetText.inlineL113(Lang.t, "Schéma RARE débloqué :", null);
                    default: GetText.inlineL113(Lang.t, "Schéma débloqué :", null);
                }
                title.set_text(text);
                title.set_textColor((rarity == "Enigma" ? 13369344 : 55807));
            } else {
                title.set_text(((rarity == "Rare" ? GetText.inlineL113(Lang.t, "Schéma RARE obtenu :", null) : GetText.inlineL113(Lang.t, "Schéma obtenu :", null))));
            }
        }
        var l: h2d.Flow = new h2d.Flow(fb);
        l.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var bmp: Icon = Icon.createItemIcon(k, l);
        var tf: Text = new Text(l, true, null);
        tf.set_textColor(16777156);
        tf.set_text(ItemTools.getBlueprintLocalizedName(Data.item.byId.get(k)));
        l.onBeforeReflow = () -> {
        var customStageWidth: Int;
        l.set_horizontalSpacing((Std.int(this.get_pixelScale() * 4.0)));
        var pixelScale: Float = this.get_pixelScale();
        bmp.scaleX = pixelScale;
        bmp.scaleY = pixelScale;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        tf.maxWidthWanted = (50.0 * customStageWidth / 100.0);
        tf.onResize();
        tf.onResize();
        return;
    };
        fb.onBeforeReflow = () -> {
        var hSprite: Int;
        fb.set_verticalSpacing((Std.int(this.get_pixelScale() * 5.0)));
        l.set_needReflow(true);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            hSprite = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            hSprite = hxd.Window.getInstance().get_width();
        }
        title.maxWidthWanted = (50.0 * hSprite / 100.0);
        title.onResize();
        title.onResize();
        return;
    };
        var fn: ((Float) -> Void);
        var fn2: (Void -> Dynamic);
        var fn3: (Void -> Float);
        fb.onAfterReflow = () -> {
        var iPoint: h2d.col.IPoint;
        var fn: Float;
        var value: Float;
        var spritePivot: SpritePivot;
        var spritePivot2: SpritePivot;
        var iPoint2: h2d.col.IPoint;
        var value2: Float;
        var value3: Float;
        var fn2: SpritePivot;
        var fn3: SpritePivot;
        var n2: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox1: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox1.x, fdbox1.y);
                box.rawTile.setSize(fdbox1.wid, fdbox1.hei);
                var rxbox1: Float = fdbox1.realX;
                var rybox1: Float = fdbox1.realY;
                var rwbox1: Float = fdbox1.realWid;
                var rhbox1: Float = fdbox1.realHei;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX + rxbox1);
                    iPoint.y = -Std.int(box.pivot.coordY + rybox1);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(rwbox1 * box.pivot.centerFactorX + rxbox1);
                        iPoint.y = -Std.int(rhbox1 * box.pivot.centerFactorY + rybox1);
                    }
                }
            } else {
                var twbox1: Float = box.rawTile.width;
                var thbox1: Float = box.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint.x = -Std.int(box.pivot.coordX);
                    iPoint.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint.x = -Std.int(twbox1 * box.pivot.centerFactorX);
                        iPoint.y = -Std.int(thbox1 * box.pivot.centerFactorY);
                    }
                }
            }
        box.rawTile.dx = iPoint.x;
        box.rawTile.dy = iPoint.y;
        var bsx: Float = n2 / box.rawTile.width;
        box.scaleX = bsx;
        var n3: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed && box.lib != null && box.groupName != null && box.frameData != null) {
                var fdbox2: FrameData = box.frameData;
                box.rawTile.setPosition(fdbox2.x, fdbox2.y);
                box.rawTile.setSize(fdbox2.wid, fdbox2.hei);
                var rxbox2: Float = fdbox2.realX;
                var rybox2: Float = fdbox2.realY;
                var rwbox2: Float = fdbox2.realWid;
                var rhbox2: Float = fdbox2.realHei;
                iPoint2 = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint2.x = -Std.int(box.pivot.coordX + rxbox2);
                    iPoint2.y = -Std.int(box.pivot.coordY + rybox2);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint2.x = -Std.int(rwbox2 * box.pivot.centerFactorX + rxbox2);
                        iPoint2.y = -Std.int(rhbox2 * box.pivot.centerFactorY + rybox2);
                    }
                }
            } else {
                var twbox2: Float = box.rawTile.width;
                var thbox2: Float = box.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var cp = box.pivot;
                if (!cp.isUndefined && !cp.usingFactor) {
                    iPoint2.x = -Std.int(box.pivot.coordX);
                    iPoint2.y = -Std.int(box.pivot.coordY);
                } else {
                    var cpf = box.pivot;
                    if (!cpf.isUndefined && cpf.usingFactor) {
                        iPoint2.x = -Std.int(twbox2 * box.pivot.centerFactorX);
                        iPoint2.y = -Std.int(thbox2 * box.pivot.centerFactorY);
                    }
                }
            }
        box.rawTile.dx = iPoint2.x;
        box.rawTile.dy = iPoint2.y;
        var bsy: Float = n3 / box.rawTile.height;
        box.scaleY = bsy;
        var bx: Float = fb.get_outerWidth() >> 1;
        var by1: Int = fb.get_outerHeight() >> 1;
        var by2: Int = Std.int(this.get_pixelScale() * (bmp != null ? 0.0 : 1.5));
        box.x = bx;
        box.y = by1 + by2;
        return;
    };
        var target: h2d.Flow = fb;
        var negWidth: Float = -fb.get_outerWidth();
        fb.x = negWidth;
        var contentList = this.content;
        var lifeFrames = super.secToFrames(5.0);
        contentList.unshift({ e: fb, t: lifeFrames });
        var value4: Float = 0.0;
        var n4: Int = 0;
        for (item2 in this.content) {
            if (n4 == 0) {
                var e2: h2d.Flow = item2.e;
                var newY: Float = Std.int(value4);
                e2.y = newY;
            } else {
                var value5: Float = value4 - (item2.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                value4 = value5;
                this.tw.create_(function(): Dynamic { return item2.e.y; }, function(y: Dynamic): Void {
                    var eE: h2d.Flow = item2.e;
                    eE.y = cast(y, Float);
                }, null, Std.int(value5), TType.TEaseIn, 300.0);
            }

            this.tw.create_(function(): Dynamic { return item2.e.x; }, function(y: Dynamic): Void {
                var eE: h2d.Flow = item2.e;
                eE.x = cast(y, Float);
            }, null, Std.int((((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - item2.e.get_outerWidth())) >> 1, TType.TEaseOut, 400.0);

            this.tw.create_(function(): Dynamic { return item2.e.alpha; }, function(y: Dynamic): Void { item2.e.alpha = cast(y, Float); }, null, (n4 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            n4++;
        }
        this.tw.create_(function(): Dynamic { return fb.alpha; }, function(y: Dynamic): Void { fb.alpha = cast(y, Float); }, cast 0, 1.0, TType.TEaseOut, 200.0);
        var hideUi: Bool = ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
        target.set_visible(!hideUi);
    }

    public override function onResize(): Void {
        super.onResize();
        var y: Int = 0;
        var i: Int = 0;
        for (c in this.content) {
            c.e.reflow();
            var cE: h2d.Flow;
            cE = c.e;
            var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var x: Float;
            x = Std.int(customStageWidth - c.e.get_outerWidth()) >> 1;
            cE.x = x;
            if (i > 0) {
                y -= c.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0);
            }
            var cE2: h2d.Flow;
            cE2 = c.e;
            cE2.y = y;
            i++;
        }
        for (e in this.taunts) {
            e.e.reflow();
        }
        var root: h2d.Layers = this.root;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value: Float = customStageHeight * 0.19;
        var value2: Int = Std.int(value);
        root.y = value2;
    }

    public function clearAll(): Void {
        this.tw.completeAll();
        for (e in this.content) {
            var eE: h2d.Flow;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.content = ([] : Array<{ var e: h2d.Flow; var t: Float; }>);
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.cm.destroy();
        var tauntWrapper: h2d.Object = this.tauntWrapper;
        if (tauntWrapper != null && tauntWrapper.parent != null) {
            tauntWrapper.parent.removeChild(tauntWrapper);
        }
        this.tauntWrapper = null;
    }

    public override function update(): Void {
        super.update();
        this.cm.update(this.tmod);
        if (this.content.length == 0 && this.achievements.length > 0) {
            this.achievements.shift()();
        }
        var e: { var e: h2d.Flow; var t: Float; } = null;
        for (e_it in this.content) {
            e = e_it;
            e.t -= this.tmod;
            if (e.t <= 0.0) {
                var eE: h2d.Flow;
                eE = e.e;
                eE.alpha -= 0.03 * this.tmod;
                if (e.e.alpha <= 0.0) {
                    var eE2: h2d.Flow;
                    eE2 = e.e;
                    if (eE2 != null && eE2.parent != null) {
                        eE2.parent.removeChild(eE2);
                    }
                    this.content.remove(e);
                }
            }
        }
        var i: Int = 0;
        for (e in this.taunts) {
            e.t -= this.tmod * (this.taunts.length > 20 && i <= 10 ? 2.5 : 1.0);
            if (e.t <= 0.0) {
                var eE3: h2d.Flow;
                eE3 = e.e;
                eE3.alpha -= 0.03 * this.tmod;
                if (e.e.alpha <= 0.0) {
                    var eE4: h2d.Flow;
                    eE4 = e.e;
                    if (eE4 != null && eE4.parent != null) {
                        eE4.parent.removeChild(eE4);
                    }
                    this.taunts.remove(e);
                }
            }
            i++;
        }
    }
}
