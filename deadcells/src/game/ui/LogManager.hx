// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Cinematic;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;
import ui.icon.Icon;

enum __ClosureCtx_24101 {
    Ctx(arg0: h2d.Flow, arg1: h2d.Bitmap, arg2: Text, arg3: LogManager);
}

enum __ClosureCtx_24109 {
    Ctx(arg0: h2d.Flow, arg1: HSprite, arg2: h2d.Bitmap, arg3: LogManager);
}

class LogManager extends Process {
    public var content: Array<{ var e: h2d.Flow; var t: Float; }>;
    public var taunts: Array<{ var e: h2d.Flow; var t: Float; }>;
    public var achievements: Array<(Void -> Void)>;
    public var tauntWrapper: h2d.Object<Dynamic>;
    public var cm: Cinematic;

    public function new(p: Pkg_libs_Process) {
        super(p);
        this.cm = new Cinematic(60);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        this.tauntWrapper = new h2d.Object<Dynamic>(null);
        Main.ME.root.addChildAt(this.tauntWrapper, Const.ROOT_DP_MAX);
        this.content = ([] : Array<{ var e: h2d.Flow; var t: Float; }>);
        this.taunts = ([] : Array<{ var e: h2d.Flow; var t: Float; }>);
        this.achievements = ([] : Array<(Void -> Void)>);
    }

    public function text(str: String, c: Null<Int> = 12898011, icon: h2d.Tile, durationMul: Null<Float> = 1.0): Void {
        var bmp: h2d.Bitmap;
        if (icon != null) {
            bmp = new h2d.Bitmap(icon, null);
        } else {
            bmp = null;
        }
        this.textBmp(str, c, bmp, durationMul);
    }

    public function textBmp(str: String, c: Null<Int> = 12898011, bmp: h2d.Bitmap, durationMul: Null<Float> = 1.0): Void {
        var tw2: Tweenie;
        var var25: (Void -> Dynamic);
        var var26: (Void -> Float);
        var var27: ((Dynamic) -> Void);
        var var28: ((Float) -> Void);
        var _tween: Tween;
        var e2: h2d.Flow;
        var var118: Float;
        var var126: Float;
        var tw3: Tweenie;
        var var128: (Void -> Dynamic);
        var var129: (Void -> Float);
        var var130: ((Dynamic) -> Void);
        var var131: ((Float) -> Void);
        var tw4: Tweenie;
        var var142: Int;
        var var146: Float;
        var var147: (Void -> Dynamic);
        var var148: (Void -> Float);
        var var149: ((Dynamic) -> Void);
        var var150: ((Float) -> Void);
        var tw5: Tweenie;
        var var162: (Void -> Dynamic);
        var var163: (Void -> Float);
        var var164: ((Dynamic) -> Void);
        var var165: ((Float) -> Void);
        var var176: (Void -> Float);
        var var178: ((Float) -> Void);
        var timeDisplay: Float = cast(durationMul, Float) * (1.5 + str.length * 0.09);
        if (this.content.length > 0) {
            var lastText: h2d.Object<Dynamic> = this.content[0].e.getObjectByName("text");
            if (lastText != null) {
                if (Std.downcast(lastText, Text).text == str) {
                    this.content[0].t = super.secToFrames(timeDisplay);
                    tw2 = this.tw;
                    var25 = () -> this.content[0].e.alpha;
                    if (var25 == null) {
                        var26 = null;
                    } else {
                        var26 = () -> cast(var25(), Float);
                    }
                    var27 = (_setV) -> this.content[0].e.alpha = cast(_setV, Float);
                    var28 = var27;
                    _tween = tw2.create_(var26, var28, 0.2, 1.0, TType.TEaseOut, 200.0);
                    return;
                }
            }
        }
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_verticalAlign(h2d.FlowAlign.Middle);
        if (bmp != null) {
            fb.addChild(bmp);
        }
        var var35: Null<Int> = 0;
        var var85: Null<Float> = 0.5;
        var var87: Null<Float> = 0.5;
        if (var87 == null) {
            var87 = 0.0;
        }
        if (var85 == null) {
            var85 = 0.0;
        }
        if (var35 == null) {
            var35 = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEvent", var35, null);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(var85, Float);
        boxPivot.centerFactorY = cast(var87, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            box.smooth = zzSmooth0;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var tf: Text = new Text(fb, true, null);
        tf.name = "text";
        tf.set_text(str);
        tf.set_textColor(cast(c, Int));
        fb.onBeforeReflow = () -> {
        var var15: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var15 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var15 = hxd.Window.getInstance().get_width();
        }
        var var18: Float = 50.0 * var15 / 100.0;
        tf.maxWidthWanted = var18;
        tf.onResize();
        tf.onResize();
        if (bmp != null) {
            var pixelScale: Float = this.get_pixelScale();
            bmp.posChanged = true;
            bmp.scaleX = pixelScale;
            bmp.posChanged = true;
            bmp.scaleY = pixelScale;
        }
        var var32: Int = Std.int(this.get_pixelScale() * 5.0);
        fb.set_horizontalSpacing(var32);
        return;
    };
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var20: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var var78: Float;
        var var82: Float;
        var var86: SpritePivot;
        var var100: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var165: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var var205: Float;
        var var209: Float;
        var var213: SpritePivot;
        var var227: SpritePivot;
        var var8: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData2 = box.frameData;
                        box.rawTile.setPosition(frameData2.x, frameData2.y);
                        box.rawTile.setSize(frameData2.wid, frameData2.hei);
                        realX2 = frameData2.realX;
                        realY2 = frameData2.realY;
                        realWid2 = frameData2.realWid;
                        realHei2 = frameData2.realHei;
                        var20 = new h2d.col.IPoint();
                        pivot2 = box.pivot;
                        if (!pivot2.isUndefined && !pivot2.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX + realX2);
                            var20.y = -Std.int(box.pivot.coordY + realY2);
                        } else {
                            pivot3 = box.pivot;
                            if (!pivot3.isUndefined && pivot3.usingFactor) {
                                var20.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                                var20.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var78 = box.rawTile.width;
                        var82 = box.rawTile.height;
                        var20 = new h2d.col.IPoint();
                        var86 = box.pivot;
                        if (!var86.isUndefined && !var86.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX);
                            var20.y = -Std.int(box.pivot.coordY);
                        } else {
                            var100 = box.pivot;
                            if (!var100.isUndefined && var100.usingFactor) {
                                var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                                var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var78 = box.rawTile.width;
                    var82 = box.rawTile.height;
                    var20 = new h2d.col.IPoint();
                    var86 = box.pivot;
                    if (!var86.isUndefined && !var86.usingFactor) {
                        var20.x = -Std.int(box.pivot.coordX);
                        var20.y = -Std.int(box.pivot.coordY);
                    } else {
                        var100 = box.pivot;
                        if (!var100.isUndefined && var100.usingFactor) {
                            var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                            var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var78 = box.rawTile.width;
                var82 = box.rawTile.height;
                var20 = new h2d.col.IPoint();
                var86 = box.pivot;
                if (!var86.isUndefined && !var86.usingFactor) {
                    var20.x = -Std.int(box.pivot.coordX);
                    var20.y = -Std.int(box.pivot.coordY);
                } else {
                    var100 = box.pivot;
                    if (!var100.isUndefined && var100.usingFactor) {
                        var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                        var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var78 = box.rawTile.width;
            var82 = box.rawTile.height;
            var20 = new h2d.col.IPoint();
            var86 = box.pivot;
            if (!var86.isUndefined && !var86.usingFactor) {
                var20.x = -Std.int(box.pivot.coordX);
                var20.y = -Std.int(box.pivot.coordY);
            } else {
                var100 = box.pivot;
                if (!var100.isUndefined && var100.usingFactor) {
                    var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                    var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var20.x;
        box.rawTile.dy = var20.y;
        var rawTileWidth: Int = box.rawTile.width;
        var var126: Float = var8 / rawTileWidth;
        box.posChanged = true;
        box.scaleX = var126;
        var tw4: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData3 = box.frameData;
                        box.rawTile.setPosition(frameData3.x, frameData3.y);
                        box.rawTile.setSize(frameData3.wid, frameData3.hei);
                        realX3 = frameData3.realX;
                        realY3 = frameData3.realY;
                        realWid3 = frameData3.realWid;
                        realHei3 = frameData3.realHei;
                        var165 = new h2d.col.IPoint();
                        pivot4 = box.pivot;
                        if (!pivot4.isUndefined && !pivot4.usingFactor) {
                            var165.x = -Std.int(box.pivot.coordX + realX3);
                            var165.y = -Std.int(box.pivot.coordY + realY3);
                        } else {
                            pivot5 = box.pivot;
                            if (!pivot5.isUndefined && pivot5.usingFactor) {
                                var165.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                                var165.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var205 = box.rawTile.width;
                        var209 = box.rawTile.height;
                        var165 = new h2d.col.IPoint();
                        var213 = box.pivot;
                        if (!var213.isUndefined && !var213.usingFactor) {
                            var165.x = -Std.int(box.pivot.coordX);
                            var165.y = -Std.int(box.pivot.coordY);
                        } else {
                            var227 = box.pivot;
                            if (!var227.isUndefined && var227.usingFactor) {
                                var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                                var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var205 = box.rawTile.width;
                    var209 = box.rawTile.height;
                    var165 = new h2d.col.IPoint();
                    var213 = box.pivot;
                    if (!var213.isUndefined && !var213.usingFactor) {
                        var165.x = -Std.int(box.pivot.coordX);
                        var165.y = -Std.int(box.pivot.coordY);
                    } else {
                        var227 = box.pivot;
                        if (!var227.isUndefined && var227.usingFactor) {
                            var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                            var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var205 = box.rawTile.width;
                var209 = box.rawTile.height;
                var165 = new h2d.col.IPoint();
                var213 = box.pivot;
                if (!var213.isUndefined && !var213.usingFactor) {
                    var165.x = -Std.int(box.pivot.coordX);
                    var165.y = -Std.int(box.pivot.coordY);
                } else {
                    var227 = box.pivot;
                    if (!var227.isUndefined && var227.usingFactor) {
                        var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                        var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var205 = box.rawTile.width;
            var209 = box.rawTile.height;
            var165 = new h2d.col.IPoint();
            var213 = box.pivot;
            if (!var213.isUndefined && !var213.usingFactor) {
                var165.x = -Std.int(box.pivot.coordX);
                var165.y = -Std.int(box.pivot.coordY);
            } else {
                var227 = box.pivot;
                if (!var227.isUndefined && var227.usingFactor) {
                    var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                    var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var165.x;
        box.rawTile.dy = var165.y;
        var rawTileHeight: Int = box.rawTile.height;
        var var253: Float = tw4 / rawTileHeight;
        box.posChanged = true;
        box.scaleY = var253;
        var var261: Float = fb.get_outerWidth() >> 1;
        var var265: Int = fb.get_outerHeight() >> 1;
        var var271: Int = Std.int(this.get_pixelScale() * (bmp != null ? 0.0 : 1.5));
        box.posChanged = true;
        box.x = var261;
        box.posChanged = true;
        box.y = var265 + var271;
        return;
    };
        var outerWidth: Int = fb.get_outerWidth();
        fb.posChanged = true;
        fb.x = -outerWidth;
        var content2: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames2: Float = super.secToFrames(timeDisplay);
        content2.unshift({ e: fb, t: secToFrames2 });
        var var111: Float = 0.0;
        var var112: Int = 0;
        for (var114 in this.content) {
            if (var112 == 0) {
                e2 = var114.e;
                var118 = Std.int(var111);
                e2.posChanged = true;
                e2.y = var118;
            } else {
                var126 = var111 - (var114.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                var111 = var126;
                tw3 = this.tw;
                var128 = () -> var114.e.y;
                if (var128 == null) {
                    var129 = null;
                } else {
                    var129 = () -> cast(var128(), Float);
                }
                var130 = (__anon_37025).bind(var114, _);
                var131 = var130;
                tw3.create_(var129, var131, null, Std.int(var126), TType.TEaseIn, 300.0);
            }
            tw4 = this.tw;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var142 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var142 = hxd.Window.getInstance().get_width();
            }
            var146 = var142 - var114.e.get_outerWidth();
            var147 = () -> var114.e.x;
            if (var147 == null) {
                var148 = null;
            } else {
                var148 = () -> cast(var147(), Float);
            }
            var149 = (__anon_37027).bind(var114, _);
            var150 = var149;
            tw4.create_(var148, var150, null, Std.int(var146) >> 1, TType.TEaseOut, 400.0);
            tw5 = this.tw;
            var162 = () -> var114.e.alpha;
            if (var162 == null) {
                var163 = null;
            } else {
                var163 = () -> cast(var162(), Float);
            }
            var164 = (var1) -> var114.e.alpha = cast(var1, Float);
            var165 = var164;
            tw5.create_(var163, var165, null, (var112 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            var112++;
        }
        var tw6: Tweenie = this.tw;
        var var175: (Void -> Dynamic) = () -> fb.alpha;
        if (var175 == null) {
            var176 = null;
        } else {
            var176 = () -> cast(var175(), Float);
        }
        var var177: ((Dynamic) -> Void) = (var1) -> fb.alpha = cast(var1, Float);
        var178 = var177;
        tw6.create_(var176, var178, cast 0, 1.0, TType.TEaseOut, 200.0);
        fb.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }

    public function titleWithIconList(title: String, iconList: Array<h2d.Tile>, c: Null<Int> = 16760576, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 4.0));
        var var17: Null<Int> = 0;
        var var18: Null<Float> = 0.5;
        var var19: Null<Float> = 0.5;
        if (var19 == null) {
            var19 = 0.0;
        }
        if (var18 == null) {
            var18 = 0.0;
        }
        if (var17 == null) {
            var17 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "boxEventBig", var17, null);
        if (fb != null) {
            fb.addChild(hSprite);
        }
        var pivot6: SpritePivot = hSprite.pivot;
        pivot6.centerFactorX = cast(var18, Float);
        pivot6.centerFactorY = cast(var19, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite.smooth = zzSmooth1;
        }
        var box: HSprite = hSprite;
        fb.getProperties(box).set_isAbsolute(true);
        var line: h2d.Flow = new h2d.Flow(fb);
        line.set_verticalAlign(h2d.FlowAlign.Middle);
        var bmp: h2d.Bitmap;
        if (icon != null) {
            bmp = new h2d.Bitmap(icon, line);
        } else {
            bmp = null;
        }
        var tf: Text = new Text(line, true, null);
        tf.set_text(title);
        tf.set_textColor(cast(c, Int));
        line.onBeforeReflow = () -> __anon_37032(__ClosureCtx_24101.Ctx(line, bmp, tf, this));
        var line1: h2d.Flow = new h2d.Flow(fb);
        line1.set_verticalAlign(h2d.FlowAlign.Middle);
        line1.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var bmps: Array<h2d.Bitmap> = ([] : Array<h2d.Bitmap>);
        for (icon1 in iconList) {
            bmps.push(new h2d.Bitmap(icon1, line1));
        }
        line1.onBeforeReflow = () -> {
        var var1: Int = 0;
        while (true) {
            var length2: Int = bmps.length;
            if (var1 >= length2) {
                break;
            }
            var bmp: h2d.Bitmap = bmps[var1];
            var1++;
            var var10: LogManager = this;
            var pixelScale2: (Void -> Float) = var10.get_pixelScale;
            var pixelScale: Float = var10.get_pixelScale();
            var var15: Float = pixelScale * 0.5;
            bmp.posChanged = true;
            bmp.scaleX = var15;
            bmp.posChanged = true;
            bmp.scaleY = var15;
        }
        return;
    };
        var var137: Float;
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var20: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var var77: Float;
        var var81: Float;
        var var85: SpritePivot;
        var var99: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var164: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var var204: Float;
        var var208: Float;
        var var212: SpritePivot;
        var var226: SpritePivot;
        var var8: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData2 = box.frameData;
                        box.rawTile.setPosition(frameData2.x, frameData2.y);
                        box.rawTile.setSize(frameData2.wid, frameData2.hei);
                        realX2 = frameData2.realX;
                        realY2 = frameData2.realY;
                        realWid2 = frameData2.realWid;
                        realHei2 = frameData2.realHei;
                        var20 = new h2d.col.IPoint();
                        pivot2 = box.pivot;
                        if (!pivot2.isUndefined && !pivot2.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX + realX2);
                            var20.y = -Std.int(box.pivot.coordY + realY2);
                        } else {
                            pivot3 = box.pivot;
                            if (!pivot3.isUndefined && pivot3.usingFactor) {
                                var20.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                                var20.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var77 = box.rawTile.width;
                        var81 = box.rawTile.height;
                        var20 = new h2d.col.IPoint();
                        var85 = box.pivot;
                        if (!var85.isUndefined && !var85.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX);
                            var20.y = -Std.int(box.pivot.coordY);
                        } else {
                            var99 = box.pivot;
                            if (!var99.isUndefined && var99.usingFactor) {
                                var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                                var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var77 = box.rawTile.width;
                    var81 = box.rawTile.height;
                    var20 = new h2d.col.IPoint();
                    var85 = box.pivot;
                    if (!var85.isUndefined && !var85.usingFactor) {
                        var20.x = -Std.int(box.pivot.coordX);
                        var20.y = -Std.int(box.pivot.coordY);
                    } else {
                        var99 = box.pivot;
                        if (!var99.isUndefined && var99.usingFactor) {
                            var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                            var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var77 = box.rawTile.width;
                var81 = box.rawTile.height;
                var20 = new h2d.col.IPoint();
                var85 = box.pivot;
                if (!var85.isUndefined && !var85.usingFactor) {
                    var20.x = -Std.int(box.pivot.coordX);
                    var20.y = -Std.int(box.pivot.coordY);
                } else {
                    var99 = box.pivot;
                    if (!var99.isUndefined && var99.usingFactor) {
                        var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                        var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var77 = box.rawTile.width;
            var81 = box.rawTile.height;
            var20 = new h2d.col.IPoint();
            var85 = box.pivot;
            if (!var85.isUndefined && !var85.usingFactor) {
                var20.x = -Std.int(box.pivot.coordX);
                var20.y = -Std.int(box.pivot.coordY);
            } else {
                var99 = box.pivot;
                if (!var99.isUndefined && var99.usingFactor) {
                    var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                    var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var20.x;
        box.rawTile.dy = var20.y;
        var rawTileWidth: Int = box.rawTile.width;
        var var125: Float = var8 / rawTileWidth;
        box.posChanged = true;
        box.scaleX = var125;
        var var137: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData3 = box.frameData;
                        box.rawTile.setPosition(frameData3.x, frameData3.y);
                        box.rawTile.setSize(frameData3.wid, frameData3.hei);
                        realX3 = frameData3.realX;
                        realY3 = frameData3.realY;
                        realWid3 = frameData3.realWid;
                        realHei3 = frameData3.realHei;
                        var164 = new h2d.col.IPoint();
                        pivot4 = box.pivot;
                        if (!pivot4.isUndefined && !pivot4.usingFactor) {
                            var164.x = -Std.int(box.pivot.coordX + realX3);
                            var164.y = -Std.int(box.pivot.coordY + realY3);
                        } else {
                            pivot5 = box.pivot;
                            if (!pivot5.isUndefined && pivot5.usingFactor) {
                                var164.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                                var164.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var204 = box.rawTile.width;
                        var208 = box.rawTile.height;
                        var164 = new h2d.col.IPoint();
                        var212 = box.pivot;
                        if (!var212.isUndefined && !var212.usingFactor) {
                            var164.x = -Std.int(box.pivot.coordX);
                            var164.y = -Std.int(box.pivot.coordY);
                        } else {
                            var226 = box.pivot;
                            if (!var226.isUndefined && var226.usingFactor) {
                                var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                                var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var204 = box.rawTile.width;
                    var208 = box.rawTile.height;
                    var164 = new h2d.col.IPoint();
                    var212 = box.pivot;
                    if (!var212.isUndefined && !var212.usingFactor) {
                        var164.x = -Std.int(box.pivot.coordX);
                        var164.y = -Std.int(box.pivot.coordY);
                    } else {
                        var226 = box.pivot;
                        if (!var226.isUndefined && var226.usingFactor) {
                            var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                            var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var204 = box.rawTile.width;
                var208 = box.rawTile.height;
                var164 = new h2d.col.IPoint();
                var212 = box.pivot;
                if (!var212.isUndefined && !var212.usingFactor) {
                    var164.x = -Std.int(box.pivot.coordX);
                    var164.y = -Std.int(box.pivot.coordY);
                } else {
                    var226 = box.pivot;
                    if (!var226.isUndefined && var226.usingFactor) {
                        var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                        var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var204 = box.rawTile.width;
            var208 = box.rawTile.height;
            var164 = new h2d.col.IPoint();
            var212 = box.pivot;
            if (!var212.isUndefined && !var212.usingFactor) {
                var164.x = -Std.int(box.pivot.coordX);
                var164.y = -Std.int(box.pivot.coordY);
            } else {
                var226 = box.pivot;
                if (!var226.isUndefined && var226.usingFactor) {
                    var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                    var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var164.x;
        box.rawTile.dy = var164.y;
        var rawTileHeight: Int = box.rawTile.height;
        var var252: Float = var137 / rawTileHeight;
        box.posChanged = true;
        box.scaleY = var252;
        var var260: Float = fb.get_outerWidth() >> 1;
        var var264: Int = fb.get_outerHeight() >> 1;
        var var271: Int = Std.int(this.get_pixelScale() * (icon != null ? 0.0 : 1.5));
        box.posChanged = true;
        box.x = var260;
        box.posChanged = true;
        box.y = var264 + var271;
        return;
    };
        var var115: Float = 1.5 + title.length * 0.09;
        var outerWidth: Int = fb.get_outerWidth();
        fb.posChanged = true;
        fb.x = -outerWidth;
        var content2: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames2: Float = super.secToFrames(var115);
        content2.unshift({ e: fb, t: secToFrames2 });
        var var121: Float = 0.0;
        var var122: Int = 0;
        for (var125 in this.content) {
            if (var122 == 0) {
                var e2: h2d.Flow;
                e2 = var125.e;
                var var61: Float;
                var61 = Std.int(var121);
                e2.posChanged = true;
                e2.y = var61;
            } else {
                var137 = var121 - (var125.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                var121 = var137;
                var tw2: Tweenie;
                tw2 = this.tw;
                var var67: (Void -> Dynamic);
                var67 = () -> var125.e.y;
                var var138: (Void -> Float);
                if (var67 == null) {
                    var138 = null;
                } else {
                    var138 = () -> cast(var67(), Float);
                }
                var var68: ((Dynamic) -> Void);
                var68 = (__anon_37036).bind(var125, _);
                var var69: ((Float) -> Void);
                var69 = var68;
                tw2.create_(var138, var69, null, Std.int(var137), TType.TEaseIn, 300.0);
            }
            var tw3: Tweenie;
            tw3 = this.tw;
            var var147: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var147 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var147 = hxd.Window.getInstance().get_width();
            }
            var var151: Float;
            var151 = var147 - var125.e.get_outerWidth();
            var var152: (Void -> Dynamic);
            var152 = () -> var125.e.x;
            var var153: (Void -> Float);
            if (var152 == null) {
                var153 = null;
            } else {
                var153 = () -> cast(var152(), Float);
            }
            var var154: ((Dynamic) -> Void);
            var154 = (__anon_37038).bind(var125, _);
            var var155: ((Float) -> Void);
            var155 = var154;
            tw3.create_(var153, var155, null, Std.int(var151) >> 1, TType.TEaseOut, 400.0);
            var tw4: Tweenie;
            tw4 = this.tw;
            var var167: (Void -> Dynamic);
            var167 = () -> var125.e.alpha;
            var var168: (Void -> Float);
            if (var167 == null) {
                var168 = null;
            } else {
                var168 = () -> cast(var167(), Float);
            }
            var var169: ((Dynamic) -> Void);
            var169 = (var1) -> var125.e.alpha = cast(var1, Float);
            var var170: ((Float) -> Void);
            var170 = var169;
            tw4.create_(var168, var170, null, (var122 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            var122++;
        }
        var tw5: Tweenie = this.tw;
        var var180: (Void -> Dynamic) = () -> fb.alpha;
        var var181: (Void -> Float);
        if (var180 == null) {
            var181 = null;
        } else {
            var181 = () -> cast(var180(), Float);
        }
        var var182: ((Dynamic) -> Void) = (var1) -> fb.alpha = cast(var1, Float);
        var var183: ((Float) -> Void);
        var183 = var182;
        tw5.create_(var181, var183, cast 0, 1.0, TType.TEaseOut, 200.0);
        fb.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }

    public function twitchTaunt(user: String, str: String, c: Int): Void {
        var f: h2d.Flow = new h2d.Flow(this.tauntWrapper);
        var var42: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var42 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var42 = hxd.Window.getInstance().get_width();
        }
        var var44: Float = 0.2 + Math.random() * 0.49999999999999994;
        f.posChanged = true;
        f.x = var42 * var44;
        var var51: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var51 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var51 = hxd.Window.getInstance().get_height();
        }
        var var67: Float = var51 * (0.5 + (0.15 + Math.random() * 0.27) * (Std.random(2) * 2 - 1));
        f.posChanged = true;
        f.y = var67;
        var var79: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        f.posChanged = true;
        f.rotation = var79;
        var t: Text = new Text(f, true, true);
        t.set_text(str);
        t.set_textColor(c);
        t.onResize();
        f.getProperties(t).set_isAbsolute(true);
        var var94: Float = -Std.int(t.get_textWidth() * t.scaleX) * 0.5;
        t.posChanged = true;
        t.x = var94;
        var var104: Float = -Std.int(t.get_textHeight() * t.scaleY) * 0.5;
        t.posChanged = true;
        t.y = var104;
        var u: Text = new Text(f, null, null);
        u.set_text(user);
        u.set_textColor(7443643);
        u.onResize();
        f.getProperties(u).set_isAbsolute(true);
        var var125: Float = -Std.int(u.get_textWidth() * u.scaleX) * 0.5;
        u.posChanged = true;
        u.x = var125;
        var var143: Float = -Std.int(u.get_textHeight() * u.scaleY) * 0.75 - Std.int(t.get_textHeight() * t.scaleY) * 0.5;
        u.posChanged = true;
        u.y = var143;
        var tw2: Tweenie = this.tw;
        var var29: (Void -> Dynamic) = () -> f.scaleX;
        var var30: (Void -> Float);
        if (var29 == null) {
            var30 = null;
        } else {
            var30 = () -> cast(var29(), Float);
        }
        var var31: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        f.posChanged = true;
        f.scaleX = cast(_setV, Float);
    };
        var var32: ((Float) -> Void);
        var32 = var31;
        var _tween: Tween = tw2.create_(var30, var32, 3.0 + Math.random() * -1.0, 1.0, TType.TElasticEnd, 200.0);
        _tween.update(function() {
        var fScaleX: Float = f.scaleX;
        f.posChanged = true;
        f.scaleY = fScaleX;
    });
        var tw3: Tweenie = this.tw;
        var var153: (Void -> Dynamic) = () -> f.rotation;
        var var154: (Void -> Float);
        if (var153 == null) {
            var154 = null;
        } else {
            var154 = () -> cast(var153(), Float);
        }
        var var155: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        f.posChanged = true;
        f.rotation = cast(_setV, Float);
    };
        var var156: ((Float) -> Void);
        var156 = var155;
        _tween = tw3.create_(var154, var156, null, f.rotation + Math.random() * 0.05 * (Std.random(2) * 2 - 1), TType.TEaseOut, (1.5 + Math.random() * 0.5) * 1000.0);
        var taunts2: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.taunts;
        var secToFrames2: Float = super.secToFrames(3.0);
        taunts2.push({ e: f, t: secToFrames2 });
    }

    public function twitch(str: String, title: String, c: Null<Int> = 12179450, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_verticalAlign(h2d.FlowAlign.Middle);
        var var11: Null<Int> = 0;
        var var13: Null<Float> = 0.5;
        var var14: Null<Float> = 0.5;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var11 == null) {
            var11 = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEvent", var11, null);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(var13, Float);
        boxPivot.centerFactorY = cast(var14, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            box.smooth = zzSmooth2;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var bmp: h2d.Bitmap;
        if (icon != null) {
            bmp = new h2d.Bitmap(icon, fb);
        } else {
            bmp = null;
        }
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
        fb.onBeforeReflow = () -> __anon_37048(__ClosureCtx_24101.Ctx(fb, bmp, tf1, this));
        fb.onAfterReflow = () -> __anon_37049(__ClosureCtx_24109.Ctx(fb, box, bmp, this));
        var var97: Float = 0.66 * (1.5 + str.length * 0.09);
        var outerWidth: Int = fb.get_outerWidth();
        fb.posChanged = true;
        fb.x = -outerWidth;
        var content2: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames2: Float = super.secToFrames(var97);
        content2.unshift({ e: fb, t: secToFrames2 });
        var var103: Float = 0.0;
        var var104: Int = 0;
        for (var106 in this.content) {
            if (var104 == 0) {
                var e2: h2d.Flow;
                e2 = var106.e;
                var var108: Float;
                var108 = Std.int(var103);
                e2.posChanged = true;
                e2.y = var108;
            } else {
                var var115: Float;
                var115 = var103 - (var106.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                var103 = var115;
                var tw2: Tweenie;
                tw2 = this.tw;
                var var57: (Void -> Dynamic);
                var57 = () -> var106.e.y;
                var var116: (Void -> Float);
                if (var57 == null) {
                    var116 = null;
                } else {
                    var116 = () -> cast(var57(), Float);
                }
                var var58: ((Dynamic) -> Void);
                var58 = (__anon_37051).bind(var106, _);
                var var59: ((Float) -> Void);
                var59 = var58;
                tw2.create_(var116, var59, null, Std.int(var115), TType.TEaseIn, 300.0);
            }
            var tw3: Tweenie;
            tw3 = this.tw;
            var var125: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var125 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var125 = hxd.Window.getInstance().get_width();
            }
            var var129: Float;
            var129 = var125 - var106.e.get_outerWidth();
            var var130: (Void -> Dynamic);
            var130 = () -> var106.e.x;
            var var131: (Void -> Float);
            if (var130 == null) {
                var131 = null;
            } else {
                var131 = () -> cast(var130(), Float);
            }
            var var132: ((Dynamic) -> Void);
            var132 = (__anon_37053).bind(var106, _);
            var var133: ((Float) -> Void);
            var133 = var132;
            tw3.create_(var131, var133, null, Std.int(var129) >> 1, TType.TEaseOut, 400.0);
            var tw4: Tweenie;
            tw4 = this.tw;
            var var145: (Void -> Dynamic);
            var145 = () -> var106.e.alpha;
            var var146: (Void -> Float);
            if (var145 == null) {
                var146 = null;
            } else {
                var146 = () -> cast(var145(), Float);
            }
            var var147: ((Dynamic) -> Void);
            var147 = (var1) -> var106.e.alpha = cast(var1, Float);
            var var148: ((Float) -> Void);
            var148 = var147;
            tw4.create_(var146, var148, null, (var104 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            var104++;
        }
        var tw5: Tweenie = this.tw;
        var var158: (Void -> Dynamic) = () -> fb.alpha;
        var var159: (Void -> Float);
        if (var158 == null) {
            var159 = null;
        } else {
            var159 = () -> cast(var158(), Float);
        }
        var var160: ((Dynamic) -> Void) = (var1) -> fb.alpha = cast(var1, Float);
        var var161: ((Float) -> Void);
        var161 = var160;
        tw5.create_(var159, var161, cast 0, 1.0, TType.TEaseOut, 200.0);
        fb.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }

    public function elite(name: String): Void {
        this.text(GetText.inlineL113(Lang.t, "::name:: !", { _name: name }), Text.COLORS.get("MO"), Assets.gameElements.getTile("elite", (null : libs.heaps.slib.TileFlipMode)), null);
    }

    public function textWithTitle(title: String, str: String, c: Null<Int> = 16760576, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        var var12: Null<Int> = 0;
        var var14: Null<Float> = 0.5;
        var var15: Null<Float> = 0.5;
        if (var15 == null) {
            var15 = 0.0;
        }
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var12 == null) {
            var12 = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEventBig", var12, null);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(var14, Float);
        boxPivot.centerFactorY = cast(var15, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            box.smooth = zzSmooth3;
        }
        fb.getProperties(box).set_isAbsolute(true);
        var line: h2d.Flow = new h2d.Flow(fb);
        line.set_verticalAlign(h2d.FlowAlign.Middle);
        var bmp: h2d.Bitmap;
        if (icon != null) {
            bmp = new h2d.Bitmap(icon, line);
        } else {
            bmp = null;
        }
        var tf: Text = new Text(line, true, null);
        tf.set_text(title);
        tf.set_textColor(cast(c, Int));
        line.onBeforeReflow = () -> __anon_37058(__ClosureCtx_24101.Ctx(line, bmp, tf, this));
        var tf1: Text = new Text(fb, true, null);
        tf1.set_text(str);
        tf1.set_textColor(12898011);
        fb.onBeforeReflow = () -> {
        var var21: Int;
        var var6: Int = Std.int(this.get_pixelScale() * 3.0);
        fb.set_verticalSpacing(var6);
        line.set_needReflow(true);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var21 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var21 = hxd.Window.getInstance().get_width();
        }
        var var24: Float = 50.0 * var21 / 100.0;
        tf1.maxWidthWanted = var24;
        tf1.onResize();
        tf1.onResize();
        return;
    };
        var var164: ((Float) -> Void);
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var20: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var var77: Float;
        var var81: Float;
        var var85: SpritePivot;
        var var99: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var164: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var var204: Float;
        var var208: Float;
        var var212: SpritePivot;
        var var226: SpritePivot;
        var var8: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData2 = box.frameData;
                        box.rawTile.setPosition(frameData2.x, frameData2.y);
                        box.rawTile.setSize(frameData2.wid, frameData2.hei);
                        realX2 = frameData2.realX;
                        realY2 = frameData2.realY;
                        realWid2 = frameData2.realWid;
                        realHei2 = frameData2.realHei;
                        var20 = new h2d.col.IPoint();
                        pivot2 = box.pivot;
                        if (!pivot2.isUndefined && !pivot2.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX + realX2);
                            var20.y = -Std.int(box.pivot.coordY + realY2);
                        } else {
                            pivot3 = box.pivot;
                            if (!pivot3.isUndefined && pivot3.usingFactor) {
                                var20.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                                var20.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var77 = box.rawTile.width;
                        var81 = box.rawTile.height;
                        var20 = new h2d.col.IPoint();
                        var85 = box.pivot;
                        if (!var85.isUndefined && !var85.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX);
                            var20.y = -Std.int(box.pivot.coordY);
                        } else {
                            var99 = box.pivot;
                            if (!var99.isUndefined && var99.usingFactor) {
                                var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                                var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var77 = box.rawTile.width;
                    var81 = box.rawTile.height;
                    var20 = new h2d.col.IPoint();
                    var85 = box.pivot;
                    if (!var85.isUndefined && !var85.usingFactor) {
                        var20.x = -Std.int(box.pivot.coordX);
                        var20.y = -Std.int(box.pivot.coordY);
                    } else {
                        var99 = box.pivot;
                        if (!var99.isUndefined && var99.usingFactor) {
                            var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                            var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var77 = box.rawTile.width;
                var81 = box.rawTile.height;
                var20 = new h2d.col.IPoint();
                var85 = box.pivot;
                if (!var85.isUndefined && !var85.usingFactor) {
                    var20.x = -Std.int(box.pivot.coordX);
                    var20.y = -Std.int(box.pivot.coordY);
                } else {
                    var99 = box.pivot;
                    if (!var99.isUndefined && var99.usingFactor) {
                        var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                        var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var77 = box.rawTile.width;
            var81 = box.rawTile.height;
            var20 = new h2d.col.IPoint();
            var85 = box.pivot;
            if (!var85.isUndefined && !var85.usingFactor) {
                var20.x = -Std.int(box.pivot.coordX);
                var20.y = -Std.int(box.pivot.coordY);
            } else {
                var99 = box.pivot;
                if (!var99.isUndefined && var99.usingFactor) {
                    var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                    var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var20.x;
        box.rawTile.dy = var20.y;
        var rawTileWidth: Int = box.rawTile.width;
        var var125: Float = var8 / rawTileWidth;
        box.posChanged = true;
        box.scaleX = var125;
        var var137: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData3 = box.frameData;
                        box.rawTile.setPosition(frameData3.x, frameData3.y);
                        box.rawTile.setSize(frameData3.wid, frameData3.hei);
                        realX3 = frameData3.realX;
                        realY3 = frameData3.realY;
                        realWid3 = frameData3.realWid;
                        realHei3 = frameData3.realHei;
                        var164 = new h2d.col.IPoint();
                        pivot4 = box.pivot;
                        if (!pivot4.isUndefined && !pivot4.usingFactor) {
                            var164.x = -Std.int(box.pivot.coordX + realX3);
                            var164.y = -Std.int(box.pivot.coordY + realY3);
                        } else {
                            pivot5 = box.pivot;
                            if (!pivot5.isUndefined && pivot5.usingFactor) {
                                var164.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                                var164.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var204 = box.rawTile.width;
                        var208 = box.rawTile.height;
                        var164 = new h2d.col.IPoint();
                        var212 = box.pivot;
                        if (!var212.isUndefined && !var212.usingFactor) {
                            var164.x = -Std.int(box.pivot.coordX);
                            var164.y = -Std.int(box.pivot.coordY);
                        } else {
                            var226 = box.pivot;
                            if (!var226.isUndefined && var226.usingFactor) {
                                var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                                var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var204 = box.rawTile.width;
                    var208 = box.rawTile.height;
                    var164 = new h2d.col.IPoint();
                    var212 = box.pivot;
                    if (!var212.isUndefined && !var212.usingFactor) {
                        var164.x = -Std.int(box.pivot.coordX);
                        var164.y = -Std.int(box.pivot.coordY);
                    } else {
                        var226 = box.pivot;
                        if (!var226.isUndefined && var226.usingFactor) {
                            var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                            var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var204 = box.rawTile.width;
                var208 = box.rawTile.height;
                var164 = new h2d.col.IPoint();
                var212 = box.pivot;
                if (!var212.isUndefined && !var212.usingFactor) {
                    var164.x = -Std.int(box.pivot.coordX);
                    var164.y = -Std.int(box.pivot.coordY);
                } else {
                    var226 = box.pivot;
                    if (!var226.isUndefined && var226.usingFactor) {
                        var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                        var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var204 = box.rawTile.width;
            var208 = box.rawTile.height;
            var164 = new h2d.col.IPoint();
            var212 = box.pivot;
            if (!var212.isUndefined && !var212.usingFactor) {
                var164.x = -Std.int(box.pivot.coordX);
                var164.y = -Std.int(box.pivot.coordY);
            } else {
                var226 = box.pivot;
                if (!var226.isUndefined && var226.usingFactor) {
                    var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                    var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var164.x;
        box.rawTile.dy = var164.y;
        var rawTileHeight: Int = box.rawTile.height;
        var var252: Float = var137 / rawTileHeight;
        box.posChanged = true;
        box.scaleY = var252;
        var var260: Float = fb.get_outerWidth() >> 1;
        var var264: Int = fb.get_outerHeight() >> 1;
        var var271: Int = Std.int(this.get_pixelScale() * (icon != null ? 0.0 : 1.5));
        box.posChanged = true;
        box.x = var260;
        box.posChanged = true;
        box.y = var264 + var271;
        return;
    };
        var var101: Float = 1.5 + str.length * 0.09;
        var outerWidth: Int = fb.get_outerWidth();
        fb.posChanged = true;
        fb.x = -outerWidth;
        var content2: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames2: Float = super.secToFrames(var101);
        content2.unshift({ e: fb, t: secToFrames2 });
        var var107: Float = 0.0;
        var var108: Int = 0;
        for (var110 in this.content) {
            if (var108 == 0) {
                var e2: h2d.Flow;
                e2 = var110.e;
                var var51: Float;
                var51 = Std.int(var107);
                e2.posChanged = true;
                e2.y = var51;
            } else {
                var var118: Float;
                var118 = var107 - (var110.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                var107 = var118;
                var tw2: Tweenie;
                tw2 = this.tw;
                var var58: (Void -> Dynamic);
                var58 = () -> var110.e.y;
                var var119: (Void -> Float);
                if (var58 == null) {
                    var119 = null;
                } else {
                    var119 = () -> cast(var58(), Float);
                }
                var var59: ((Dynamic) -> Void);
                var59 = (__anon_37062).bind(var110, _);
                var var60: ((Float) -> Void);
                var60 = var59;
                tw2.create_(var119, var60, null, Std.int(var118), TType.TEaseIn, 300.0);
            }
            var tw3: Tweenie;
            tw3 = this.tw;
            var var128: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var128 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var128 = hxd.Window.getInstance().get_width();
            }
            var var132: Float;
            var132 = var128 - var110.e.get_outerWidth();
            var var133: (Void -> Dynamic);
            var133 = () -> var110.e.x;
            var var134: (Void -> Float);
            if (var133 == null) {
                var134 = null;
            } else {
                var134 = () -> cast(var133(), Float);
            }
            var var135: ((Dynamic) -> Void);
            var135 = (__anon_37064).bind(var110, _);
            var var136: ((Float) -> Void);
            var136 = var135;
            tw3.create_(var134, var136, null, Std.int(var132) >> 1, TType.TEaseOut, 400.0);
            var tw4: Tweenie;
            tw4 = this.tw;
            var var148: (Void -> Dynamic);
            var148 = () -> var110.e.alpha;
            var var149: (Void -> Float);
            if (var148 == null) {
                var149 = null;
            } else {
                var149 = () -> cast(var148(), Float);
            }
            var var150: ((Dynamic) -> Void);
            var150 = (var1) -> var110.e.alpha = cast(var1, Float);
            var var151: ((Float) -> Void);
            var151 = var150;
            tw4.create_(var149, var151, null, (var108 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            var108++;
        }
        var tw5: Tweenie = this.tw;
        var var161: (Void -> Dynamic) = () -> fb.alpha;
        var var162: (Void -> Float);
        if (var161 == null) {
            var162 = null;
        } else {
            var162 = () -> cast(var161(), Float);
        }
        var var163: ((Dynamic) -> Void) = (var1) -> fb.alpha = cast(var1, Float);
        var164 = var163;
        tw5.create_(var162, var164, cast 0, 1.0, TType.TEaseOut, 200.0);
        fb.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }

    public function displayAchievements(title: String, desc: String, icon: h2d.Tile): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(false);
        fb.set_verticalAlign(h2d.FlowAlign.Middle);
        var var11: Null<Int> = 0;
        var var13: Null<Float> = 0.5;
        var var14: Null<Float> = 0.5;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var11 == null) {
            var11 = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEventBig", var11, null);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(var13, Float);
        boxPivot.centerFactorY = cast(var14, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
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
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            outline.smooth = zzSmooth5;
        }
        outline.posChanged = true;
        outline.scaleX = 2.0;
        outline.posChanged = true;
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
        var var30: Int;
        var var42: Int;
        var var17: Float = this.get_pixelScale() * 0.5;
        bmp.posChanged = true;
        bmp.scaleX = var17;
        bmp.posChanged = true;
        bmp.scaleY = var17;
        var var8: Int = Std.int(this.get_pixelScale() * 3.0);
        fb.set_horizontalSpacing(var8);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var30 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var30 = hxd.Window.getInstance().get_width();
        }
        var var34: Float = 50.0 * (var30 * 0.5) / 100.0;
        tfTitle.maxWidthWanted = var34;
        tfTitle.onResize();
        tfTitle.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var42 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var42 = hxd.Window.getInstance().get_width();
        }
        var var49: Float = 50.0 * (var42 * 0.5) / 100.0;
        tfDesc.maxWidthWanted = var49;
        tfDesc.onResize();
        tfDesc.onResize();
        var var58: Int = Std.int(this.get_pixelScale() * 3.0);
        fText.set_verticalSpacing(var58);
        fText.reflow();
        return;
    };
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var20: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var var77: Float;
        var var81: Float;
        var var85: SpritePivot;
        var var99: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var164: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var var204: Float;
        var var208: Float;
        var var212: SpritePivot;
        var var226: SpritePivot;
        var var8: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData2 = box.frameData;
                        box.rawTile.setPosition(frameData2.x, frameData2.y);
                        box.rawTile.setSize(frameData2.wid, frameData2.hei);
                        realX2 = frameData2.realX;
                        realY2 = frameData2.realY;
                        realWid2 = frameData2.realWid;
                        realHei2 = frameData2.realHei;
                        var20 = new h2d.col.IPoint();
                        pivot2 = box.pivot;
                        if (!pivot2.isUndefined && !pivot2.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX + realX2);
                            var20.y = -Std.int(box.pivot.coordY + realY2);
                        } else {
                            pivot3 = box.pivot;
                            if (!pivot3.isUndefined && pivot3.usingFactor) {
                                var20.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                                var20.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var77 = box.rawTile.width;
                        var81 = box.rawTile.height;
                        var20 = new h2d.col.IPoint();
                        var85 = box.pivot;
                        if (!var85.isUndefined && !var85.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX);
                            var20.y = -Std.int(box.pivot.coordY);
                        } else {
                            var99 = box.pivot;
                            if (!var99.isUndefined && var99.usingFactor) {
                                var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                                var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var77 = box.rawTile.width;
                    var81 = box.rawTile.height;
                    var20 = new h2d.col.IPoint();
                    var85 = box.pivot;
                    if (!var85.isUndefined && !var85.usingFactor) {
                        var20.x = -Std.int(box.pivot.coordX);
                        var20.y = -Std.int(box.pivot.coordY);
                    } else {
                        var99 = box.pivot;
                        if (!var99.isUndefined && var99.usingFactor) {
                            var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                            var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var77 = box.rawTile.width;
                var81 = box.rawTile.height;
                var20 = new h2d.col.IPoint();
                var85 = box.pivot;
                if (!var85.isUndefined && !var85.usingFactor) {
                    var20.x = -Std.int(box.pivot.coordX);
                    var20.y = -Std.int(box.pivot.coordY);
                } else {
                    var99 = box.pivot;
                    if (!var99.isUndefined && var99.usingFactor) {
                        var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                        var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var77 = box.rawTile.width;
            var81 = box.rawTile.height;
            var20 = new h2d.col.IPoint();
            var85 = box.pivot;
            if (!var85.isUndefined && !var85.usingFactor) {
                var20.x = -Std.int(box.pivot.coordX);
                var20.y = -Std.int(box.pivot.coordY);
            } else {
                var99 = box.pivot;
                if (!var99.isUndefined && var99.usingFactor) {
                    var20.x = -Std.int(var77 * box.pivot.centerFactorX);
                    var20.y = -Std.int(var81 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var20.x;
        box.rawTile.dy = var20.y;
        var rawTileWidth: Int = box.rawTile.width;
        var var125: Float = var8 / rawTileWidth;
        box.posChanged = true;
        box.scaleX = var125;
        var var137: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData3 = box.frameData;
                        box.rawTile.setPosition(frameData3.x, frameData3.y);
                        box.rawTile.setSize(frameData3.wid, frameData3.hei);
                        realX3 = frameData3.realX;
                        realY3 = frameData3.realY;
                        realWid3 = frameData3.realWid;
                        realHei3 = frameData3.realHei;
                        var164 = new h2d.col.IPoint();
                        pivot4 = box.pivot;
                        if (!pivot4.isUndefined && !pivot4.usingFactor) {
                            var164.x = -Std.int(box.pivot.coordX + realX3);
                            var164.y = -Std.int(box.pivot.coordY + realY3);
                        } else {
                            pivot5 = box.pivot;
                            if (!pivot5.isUndefined && pivot5.usingFactor) {
                                var164.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                                var164.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var204 = box.rawTile.width;
                        var208 = box.rawTile.height;
                        var164 = new h2d.col.IPoint();
                        var212 = box.pivot;
                        if (!var212.isUndefined && !var212.usingFactor) {
                            var164.x = -Std.int(box.pivot.coordX);
                            var164.y = -Std.int(box.pivot.coordY);
                        } else {
                            var226 = box.pivot;
                            if (!var226.isUndefined && var226.usingFactor) {
                                var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                                var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var204 = box.rawTile.width;
                    var208 = box.rawTile.height;
                    var164 = new h2d.col.IPoint();
                    var212 = box.pivot;
                    if (!var212.isUndefined && !var212.usingFactor) {
                        var164.x = -Std.int(box.pivot.coordX);
                        var164.y = -Std.int(box.pivot.coordY);
                    } else {
                        var226 = box.pivot;
                        if (!var226.isUndefined && var226.usingFactor) {
                            var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                            var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var204 = box.rawTile.width;
                var208 = box.rawTile.height;
                var164 = new h2d.col.IPoint();
                var212 = box.pivot;
                if (!var212.isUndefined && !var212.usingFactor) {
                    var164.x = -Std.int(box.pivot.coordX);
                    var164.y = -Std.int(box.pivot.coordY);
                } else {
                    var226 = box.pivot;
                    if (!var226.isUndefined && var226.usingFactor) {
                        var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                        var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var204 = box.rawTile.width;
            var208 = box.rawTile.height;
            var164 = new h2d.col.IPoint();
            var212 = box.pivot;
            if (!var212.isUndefined && !var212.usingFactor) {
                var164.x = -Std.int(box.pivot.coordX);
                var164.y = -Std.int(box.pivot.coordY);
            } else {
                var226 = box.pivot;
                if (!var226.isUndefined && var226.usingFactor) {
                    var164.x = -Std.int(var204 * box.pivot.centerFactorX);
                    var164.y = -Std.int(var208 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var164.x;
        box.rawTile.dy = var164.y;
        var rawTileHeight: Int = box.rawTile.height;
        var var252: Float = var137 / rawTileHeight;
        box.posChanged = true;
        box.scaleY = var252;
        var var260: Float = fb.get_outerWidth() >> 1;
        var var264: Int = fb.get_outerHeight() >> 1;
        var var271: Int = Std.int(this.get_pixelScale() * (icon != null ? 0.0 : 1.5));
        box.posChanged = true;
        box.x = var260;
        box.posChanged = true;
        box.y = var264 + var271;
        return;
    };
        fb.alpha = 0.0;
        this.achievements.push(() -> {
        var e2: h2d.Flow;
        var var19: Float;
        var var59: Float;
        var tw2: Tweenie;
        var var26: (Void -> Dynamic);
        var var61: (Void -> Float);
        var var27: ((Dynamic) -> Void);
        var var28: ((Float) -> Void);
        var tw3: Tweenie;
        var var70: Int;
        var var74: Float;
        var var75: (Void -> Dynamic);
        var var76: (Void -> Float);
        var var77: ((Dynamic) -> Void);
        var var78: ((Float) -> Void);
        var tw4: Tweenie;
        var var91: (Void -> Dynamic);
        var var92: (Void -> Float);
        var var93: ((Dynamic) -> Void);
        var var94: ((Float) -> Void);
        var var106: (Void -> Float);
        var var108: ((Float) -> Void);
        var var1: h2d.Flow = fb;
        var var40: Float = 1.0 + desc.length * 0.09;
        var outerWidth: Int = var1.get_outerWidth();
        var1.posChanged = true;
        var1.x = -outerWidth;
        var content2: Array<Dynamic> = this.content;
        var secToFrames2: Float = this.secToFrames(var40);
        content2.unshift({ e: var1, t: secToFrames2 });
        var var46: Float = 0.0;
        var var47: Int = 0;
        for (var50 in this.content) {
            if (var47 == 0) {
                e2 = var50.e;
                var19 = Std.int(var46);
                e2.posChanged = true;
                e2.y = var19;
            } else {
                var59 = var46 - (var50.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                var46 = var59;
                tw2 = this.tw;
                var26 = () -> var50.e.y;
                if (var26 == null) {
                    var61 = null;
                } else {
                    var61 = (__anon_6276).bind(var26);
                }
                var27 = (__anon_37073).bind(var50, _);
                if (var27 == null) {
                    var28 = null;
                } else {
                    var28 = (__anon_6278).bind(var27, _);
                }
                tw2.create_(var61, var28, null, Std.int(var59), TType.TEaseIn, 300.0);
            }
            tw3 = this.tw;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var70 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var70 = hxd.Window.getInstance().get_width();
            }
            var74 = var70 - var50.e.get_outerWidth();
            var75 = () -> var50.e.x;
            if (var75 == null) {
                var76 = null;
            } else {
                var76 = (__anon_6276).bind(var75);
            }
            var77 = (__anon_37075).bind(var50, _);
            if (var77 == null) {
                var78 = null;
            } else {
                var78 = (__anon_6278).bind(var77, _);
            }
            tw3.create_(var76, var78, null, Std.int(var74) >> 1, TType.TEaseOut, 400.0);
            tw4 = this.tw;
            var91 = () -> var50.e.alpha;
            if (var91 == null) {
                var92 = null;
            } else {
                var92 = (__anon_6276).bind(var91);
            }
            var93 = (var1) -> var50.e.alpha = cast(var1, Float);
            if (var93 == null) {
                var94 = null;
            } else {
                var94 = (__anon_6278).bind(var93, _);
            }
            tw4.create_(var92, var94, null, (var47 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            var47++;
        }
        var tw5: Tweenie = this.tw;
        var var105: (Void -> Dynamic) = () -> var1.alpha;
        if (var105 == null) {
            var106 = null;
        } else {
            var106 = (__anon_6276).bind(var105);
        }
        var var107: ((Dynamic) -> Void) = (__anon_37079).bind(var1, _);
        if (var107 == null) {
            var108 = null;
        } else {
            var108 = (__anon_6278).bind(var107, _);
        }
        tw5.create_(var106, var108, cast 0, 1.0, TType.TEaseOut, 200.0);
        var1.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        return;
    });
    }

    public function head(headKind: String): Void {
        var var41: String = "";
        var e2: h2d.Flow;
        var var62: Float;
        var var158: Float;
        var tw2: Tweenie;
        var var69: (Void -> Dynamic);
        var var159: (Void -> Float);
        var var70: ((Dynamic) -> Void);
        var var71: ((Float) -> Void);
        var tw3: Tweenie;
        var var168: Int;
        var var172: Float;
        var var173: (Void -> Dynamic);
        var var174: (Void -> Float);
        var var175: ((Dynamic) -> Void);
        var var176: ((Float) -> Void);
        var tw4: Tweenie;
        var var188: (Void -> Dynamic);
        var var189: (Void -> Float);
        var var190: ((Dynamic) -> Void);
        var var191: ((Float) -> Void);
        var var202: (Void -> Float);
        var var204: ((Float) -> Void);
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        var var9: Null<Int> = 0;
        var var11: Null<Float> = 0.5;
        var var12: Null<Float> = 0.5;
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var11 == null) {
            var11 = 0.0;
        }
        if (var9 == null) {
            var9 = 0;
        }
        var box: HSprite = new HSprite(Assets.ui, "boxEventBig", var9, null);
        if (fb != null) {
            fb.addChild(box);
        }
        var boxPivot: SpritePivot = box.pivot;
        boxPivot.centerFactorX = cast(var11, Float);
        boxPivot.centerFactorY = cast(var12, Float);
        boxPivot.usingFactor = true;
        boxPivot.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            box.smooth = zzSmooth6;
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
                    var41 = enumParam221;
                case Active(enumParam222):
                    var41 = enumParam222;
                case Talisman(enumParam223):
                    var41 = enumParam223;
                case BagItem(enumParam224):
                    var41 = enumParam224;
                case __D_Passive:
                    var41 = null;
                case Consumable(enumParam225):
                    var41 = enumParam225;
                case PreciousLoot(enumParam226):
                    var41 = enumParam226;
                case Meta(enumParam227):
                    var41 = enumParam227;
                case Perk(enumParam228):
                    var41 = enumParam228;
                case Skin(enumParam229):
                    var41 = enumParam229;
                case Head(enumParam230):
                    var41 = enumParam230;
                case Aspect(enumParam231):
                    var41 = enumParam231;
                case BossRushStatueUnlock(enumParam232):
                    var41 = enumParam232;
            }
            item._itemData = dataItem.byId.get(var41);
        }
        var itemInfos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
        var itemFlow: h2d.Flow = new h2d.Flow(fb);
        itemFlow.set_verticalAlign(h2d.FlowAlign.Middle);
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
        var var6: Int = Std.int(this.get_pixelScale() * 2.0);
        itemTextFlow.set_verticalSpacing(var6);
        return;
    };
        itemFlow.onBeforeReflow = () -> {
        var var27: Int;
        var dataItem: Int;
        var var6: Int = Std.int(this.get_pixelScale() * 4.0);
        itemFlow.set_horizontalSpacing(var6);
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var27 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var27 = hxd.Window.getInstance().get_width();
        }
        var var30: Float = 50.0 * var27 / 100.0;
        tf.maxWidthWanted = var30;
        tf.onResize();
        tf.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            dataItem = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            dataItem = hxd.Window.getInstance().get_width();
        }
        var var43: Float = 50.0 * dataItem / 100.0;
        gpDesc.maxWidthWanted = var43;
        gpDesc.onResize();
        gpDesc.onResize();
        itemTextFlow.set_needReflow(true);
        return;
    };
        fb.onBeforeReflow = () -> {
        var var21: Int;
        var var6: Int = Std.int(this.get_pixelScale() * 5.0);
        fb.set_verticalSpacing(var6);
        itemFlow.set_needReflow(true);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var21 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var21 = hxd.Window.getInstance().get_width();
        }
        var var24: Float = 50.0 * var21 / 100.0;
        title.maxWidthWanted = var24;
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
        var var20: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var var78: Float;
        var var82: Float;
        var var86: SpritePivot;
        var var100: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var165: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var var205: Float;
        var var209: Float;
        var var213: SpritePivot;
        var var227: SpritePivot;
        var var8: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData2 = box.frameData;
                        box.rawTile.setPosition(frameData2.x, frameData2.y);
                        box.rawTile.setSize(frameData2.wid, frameData2.hei);
                        realX2 = frameData2.realX;
                        realY2 = frameData2.realY;
                        realWid2 = frameData2.realWid;
                        realHei2 = frameData2.realHei;
                        var20 = new h2d.col.IPoint();
                        pivot2 = box.pivot;
                        if (!pivot2.isUndefined && !pivot2.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX + realX2);
                            var20.y = -Std.int(box.pivot.coordY + realY2);
                        } else {
                            pivot3 = box.pivot;
                            if (!pivot3.isUndefined && pivot3.usingFactor) {
                                var20.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                                var20.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var78 = box.rawTile.width;
                        var82 = box.rawTile.height;
                        var20 = new h2d.col.IPoint();
                        var86 = box.pivot;
                        if (!var86.isUndefined && !var86.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX);
                            var20.y = -Std.int(box.pivot.coordY);
                        } else {
                            var100 = box.pivot;
                            if (!var100.isUndefined && var100.usingFactor) {
                                var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                                var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var78 = box.rawTile.width;
                    var82 = box.rawTile.height;
                    var20 = new h2d.col.IPoint();
                    var86 = box.pivot;
                    if (!var86.isUndefined && !var86.usingFactor) {
                        var20.x = -Std.int(box.pivot.coordX);
                        var20.y = -Std.int(box.pivot.coordY);
                    } else {
                        var100 = box.pivot;
                        if (!var100.isUndefined && var100.usingFactor) {
                            var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                            var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var78 = box.rawTile.width;
                var82 = box.rawTile.height;
                var20 = new h2d.col.IPoint();
                var86 = box.pivot;
                if (!var86.isUndefined && !var86.usingFactor) {
                    var20.x = -Std.int(box.pivot.coordX);
                    var20.y = -Std.int(box.pivot.coordY);
                } else {
                    var100 = box.pivot;
                    if (!var100.isUndefined && var100.usingFactor) {
                        var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                        var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var78 = box.rawTile.width;
            var82 = box.rawTile.height;
            var20 = new h2d.col.IPoint();
            var86 = box.pivot;
            if (!var86.isUndefined && !var86.usingFactor) {
                var20.x = -Std.int(box.pivot.coordX);
                var20.y = -Std.int(box.pivot.coordY);
            } else {
                var100 = box.pivot;
                if (!var100.isUndefined && var100.usingFactor) {
                    var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                    var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var20.x;
        box.rawTile.dy = var20.y;
        var rawTileWidth: Int = box.rawTile.width;
        var var126: Float = var8 / rawTileWidth;
        box.posChanged = true;
        box.scaleX = var126;
        var var138: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData3 = box.frameData;
                        box.rawTile.setPosition(frameData3.x, frameData3.y);
                        box.rawTile.setSize(frameData3.wid, frameData3.hei);
                        realX3 = frameData3.realX;
                        realY3 = frameData3.realY;
                        realWid3 = frameData3.realWid;
                        realHei3 = frameData3.realHei;
                        var165 = new h2d.col.IPoint();
                        pivot4 = box.pivot;
                        if (!pivot4.isUndefined && !pivot4.usingFactor) {
                            var165.x = -Std.int(box.pivot.coordX + realX3);
                            var165.y = -Std.int(box.pivot.coordY + realY3);
                        } else {
                            pivot5 = box.pivot;
                            if (!pivot5.isUndefined && pivot5.usingFactor) {
                                var165.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                                var165.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var205 = box.rawTile.width;
                        var209 = box.rawTile.height;
                        var165 = new h2d.col.IPoint();
                        var213 = box.pivot;
                        if (!var213.isUndefined && !var213.usingFactor) {
                            var165.x = -Std.int(box.pivot.coordX);
                            var165.y = -Std.int(box.pivot.coordY);
                        } else {
                            var227 = box.pivot;
                            if (!var227.isUndefined && var227.usingFactor) {
                                var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                                var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var205 = box.rawTile.width;
                    var209 = box.rawTile.height;
                    var165 = new h2d.col.IPoint();
                    var213 = box.pivot;
                    if (!var213.isUndefined && !var213.usingFactor) {
                        var165.x = -Std.int(box.pivot.coordX);
                        var165.y = -Std.int(box.pivot.coordY);
                    } else {
                        var227 = box.pivot;
                        if (!var227.isUndefined && var227.usingFactor) {
                            var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                            var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var205 = box.rawTile.width;
                var209 = box.rawTile.height;
                var165 = new h2d.col.IPoint();
                var213 = box.pivot;
                if (!var213.isUndefined && !var213.usingFactor) {
                    var165.x = -Std.int(box.pivot.coordX);
                    var165.y = -Std.int(box.pivot.coordY);
                } else {
                    var227 = box.pivot;
                    if (!var227.isUndefined && var227.usingFactor) {
                        var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                        var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var205 = box.rawTile.width;
            var209 = box.rawTile.height;
            var165 = new h2d.col.IPoint();
            var213 = box.pivot;
            if (!var213.isUndefined && !var213.usingFactor) {
                var165.x = -Std.int(box.pivot.coordX);
                var165.y = -Std.int(box.pivot.coordY);
            } else {
                var227 = box.pivot;
                if (!var227.isUndefined && var227.usingFactor) {
                    var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                    var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var165.x;
        box.rawTile.dy = var165.y;
        var rawTileHeight: Int = box.rawTile.height;
        var var253: Float = var138 / rawTileHeight;
        box.posChanged = true;
        box.scaleY = var253;
        var var261: Float = fb.get_outerWidth() >> 1;
        var var265: Int = fb.get_outerHeight() >> 1;
        var var271: Int = Std.int(this.get_pixelScale() * (bmp != null ? 0.0 : 1.5));
        box.posChanged = true;
        box.x = var261;
        box.posChanged = true;
        box.y = var265 + var271;
        return;
    };
        var outerWidth: Int = fb.get_outerWidth();
        fb.posChanged = true;
        fb.x = -outerWidth;
        var content2: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames2: Float = super.secToFrames(5.0);
        content2.unshift({ e: fb, t: secToFrames2 });
        var var54: Float = 0.0;
        var var147: Int = 0;
        for (var149 in this.content) {
            if (var147 == 0) {
                e2 = var149.e;
                var62 = Std.int(var54);
                e2.posChanged = true;
                e2.y = var62;
            } else {
                var158 = var54 - (var149.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                var54 = var158;
                tw2 = this.tw;
                var69 = () -> var149.e.y;
                if (var69 == null) {
                    var159 = null;
                } else {
                    var159 = () -> cast(var69(), Float);
                }
                var70 = (__anon_37085).bind(var149, _);
                var71 = var70;
                tw2.create_(var159, var71, null, Std.int(var158), TType.TEaseIn, 300.0);
            }
            tw3 = this.tw;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var168 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var168 = hxd.Window.getInstance().get_width();
            }
            var172 = var168 - var149.e.get_outerWidth();
            var173 = () -> var149.e.x;
            if (var173 == null) {
                var174 = null;
            } else {
                var174 = () -> cast(var173(), Float);
            }
            var175 = (__anon_37087).bind(var149, _);
            var176 = var175;
            tw3.create_(var174, var176, null, Std.int(var172) >> 1, TType.TEaseOut, 400.0);
            tw4 = this.tw;
            var188 = () -> var149.e.alpha;
            if (var188 == null) {
                var189 = null;
            } else {
                var189 = () -> cast(var188(), Float);
            }
            var190 = (var1) -> var149.e.alpha = cast(var1, Float);
            var191 = var190;
            tw4.create_(var189, var191, null, (var147 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            var147++;
        }
        var tw5: Tweenie = this.tw;
        var var201: (Void -> Dynamic) = () -> fb.alpha;
        if (var201 == null) {
            var202 = null;
        } else {
            var202 = () -> cast(var201(), Float);
        }
        var var203: ((Dynamic) -> Void) = (var1) -> fb.alpha = cast(var1, Float);
        var204 = var203;
        tw5.create_(var202, var204, cast 0, 1.0, TType.TEaseOut, 200.0);
        fb.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }

    public function blueprint(k: String, baseRarity: String, isRevealed: Bool, isScoring: Bool): Void {
        var fb: h2d.Flow = new h2d.Flow(this.root);
        fb.set_isVertical(true);
        fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        var rarity: String = (baseRarity == null ? "Always" : baseRarity);
        var var14: Null<Int> = 0;
        var var16: Null<Float> = 0.5;
        var var17: Null<Float> = 0.5;
        if (var17 == null) {
            var17 = 0.0;
        }
        if (var16 == null) {
            var16 = 0.0;
        }
        if (var14 == null) {
            var14 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "boxEventBig", var14, null);
        if (fb != null) {
            fb.addChild(hSprite);
        }
        var pivot6: SpritePivot = hSprite.pivot;
        pivot6.centerFactorX = cast(var16, Float);
        pivot6.centerFactorY = cast(var17, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth7: Null<Bool> = null;
        if (zzSmooth7 != null) {
            hSprite.smooth = zzSmooth7;
        }
        var box: HSprite = hSprite;
        fb.getProperties(box).set_isAbsolute(true);
        var title: Text = new Text(fb, true, null);
        title.set_textColor(16767232);
        if (isScoring) {
            var step: Null<Int> = null;
            for (dr in (cast (cast (Data.dailyReward.all)) : Array<{ var item: String; var step: Int; }>)) {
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
                var var123: String;
                var123 = switch (rarity) {
                    case "Enigma": GetText.inlineL113(Lang.t, "U32_ENIGMA_SKIN_UNLOCK", null);
                    case "Rare": GetText.inlineL113(Lang.t, "Schéma RARE débloqué :", null);
                    default: GetText.inlineL113(Lang.t, "Schéma débloqué :", null);
                }
                title.set_text(var123);
                title.set_textColor((rarity == "Enigma" ? 13369344 : 55807));
            } else {
                var var140: String;
                if (rarity == "Rare") {
                    var140 = GetText.inlineL113(Lang.t, "Schéma RARE obtenu :", null);
                } else {
                    var140 = GetText.inlineL113(Lang.t, "Schéma obtenu :", null);
                }
                title.set_text(var140);
            }
        }
        var l: h2d.Flow = new h2d.Flow(fb);
        l.set_verticalAlign(h2d.FlowAlign.Middle);
        var bmp: Icon = Icon.createItemIcon(k, l);
        var tf: Text = new Text(l, true, null);
        tf.set_textColor(16777156);
        tf.set_text(ItemTools.getBlueprintLocalizedName(Data.item.byId.get(k)));
        l.onBeforeReflow = () -> {
        var var27: Int;
        var var6: Int = Std.int(this.get_pixelScale() * 4.0);
        l.set_horizontalSpacing(var6);
        var pixelScale: Float = this.get_pixelScale();
        bmp.posChanged = true;
        bmp.scaleX = pixelScale;
        bmp.posChanged = true;
        bmp.scaleY = pixelScale;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var27 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var27 = hxd.Window.getInstance().get_width();
        }
        var var30: Float = 50.0 * var27 / 100.0;
        tf.maxWidthWanted = var30;
        tf.onResize();
        tf.onResize();
        return;
    };
        fb.onBeforeReflow = () -> {
        var hSprite: Int;
        var var6: Int = Std.int(this.get_pixelScale() * 5.0);
        fb.set_verticalSpacing(var6);
        l.set_needReflow(true);
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            hSprite = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            hSprite = hxd.Window.getInstance().get_width();
        }
        var var24: Float = 50.0 * hSprite / 100.0;
        title.maxWidthWanted = var24;
        title.onResize();
        title.onResize();
        return;
    };
        var var78: ((Float) -> Void);
        var var213: (Void -> Dynamic);
        var var227: (Void -> Float);
        fb.onAfterReflow = () -> {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var20: h2d.col.IPoint;
        var pivot2: SpritePivot;
        var pivot3: SpritePivot;
        var var78: Float;
        var var82: Float;
        var var86: SpritePivot;
        var var100: SpritePivot;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var165: h2d.col.IPoint;
        var pivot4: SpritePivot;
        var pivot5: SpritePivot;
        var var205: Float;
        var var209: Float;
        var var213: SpritePivot;
        var var227: SpritePivot;
        var var8: Int = fb.get_outerWidth() + Std.int(this.get_pixelScale() * 40.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData2 = box.frameData;
                        box.rawTile.setPosition(frameData2.x, frameData2.y);
                        box.rawTile.setSize(frameData2.wid, frameData2.hei);
                        realX2 = frameData2.realX;
                        realY2 = frameData2.realY;
                        realWid2 = frameData2.realWid;
                        realHei2 = frameData2.realHei;
                        var20 = new h2d.col.IPoint();
                        pivot2 = box.pivot;
                        if (!pivot2.isUndefined && !pivot2.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX + realX2);
                            var20.y = -Std.int(box.pivot.coordY + realY2);
                        } else {
                            pivot3 = box.pivot;
                            if (!pivot3.isUndefined && pivot3.usingFactor) {
                                var20.x = -Std.int(realWid2 * box.pivot.centerFactorX + realX2);
                                var20.y = -Std.int(realHei2 * box.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var78 = box.rawTile.width;
                        var82 = box.rawTile.height;
                        var20 = new h2d.col.IPoint();
                        var86 = box.pivot;
                        if (!var86.isUndefined && !var86.usingFactor) {
                            var20.x = -Std.int(box.pivot.coordX);
                            var20.y = -Std.int(box.pivot.coordY);
                        } else {
                            var100 = box.pivot;
                            if (!var100.isUndefined && var100.usingFactor) {
                                var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                                var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var78 = box.rawTile.width;
                    var82 = box.rawTile.height;
                    var20 = new h2d.col.IPoint();
                    var86 = box.pivot;
                    if (!var86.isUndefined && !var86.usingFactor) {
                        var20.x = -Std.int(box.pivot.coordX);
                        var20.y = -Std.int(box.pivot.coordY);
                    } else {
                        var100 = box.pivot;
                        if (!var100.isUndefined && var100.usingFactor) {
                            var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                            var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var78 = box.rawTile.width;
                var82 = box.rawTile.height;
                var20 = new h2d.col.IPoint();
                var86 = box.pivot;
                if (!var86.isUndefined && !var86.usingFactor) {
                    var20.x = -Std.int(box.pivot.coordX);
                    var20.y = -Std.int(box.pivot.coordY);
                } else {
                    var100 = box.pivot;
                    if (!var100.isUndefined && var100.usingFactor) {
                        var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                        var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var78 = box.rawTile.width;
            var82 = box.rawTile.height;
            var20 = new h2d.col.IPoint();
            var86 = box.pivot;
            if (!var86.isUndefined && !var86.usingFactor) {
                var20.x = -Std.int(box.pivot.coordX);
                var20.y = -Std.int(box.pivot.coordY);
            } else {
                var100 = box.pivot;
                if (!var100.isUndefined && var100.usingFactor) {
                    var20.x = -Std.int(var78 * box.pivot.centerFactorX);
                    var20.y = -Std.int(var82 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var20.x;
        box.rawTile.dy = var20.y;
        var rawTileWidth: Int = box.rawTile.width;
        var var126: Float = var8 / rawTileWidth;
        box.posChanged = true;
        box.scaleX = var126;
        var var138: Int = fb.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0);
        if (!box.destroyed) {
            if (box.lib != null) {
                if (box.groupName != null) {
                    if (box.frameData != null) {
                        frameData3 = box.frameData;
                        box.rawTile.setPosition(frameData3.x, frameData3.y);
                        box.rawTile.setSize(frameData3.wid, frameData3.hei);
                        realX3 = frameData3.realX;
                        realY3 = frameData3.realY;
                        realWid3 = frameData3.realWid;
                        realHei3 = frameData3.realHei;
                        var165 = new h2d.col.IPoint();
                        pivot4 = box.pivot;
                        if (!pivot4.isUndefined && !pivot4.usingFactor) {
                            var165.x = -Std.int(box.pivot.coordX + realX3);
                            var165.y = -Std.int(box.pivot.coordY + realY3);
                        } else {
                            pivot5 = box.pivot;
                            if (!pivot5.isUndefined && pivot5.usingFactor) {
                                var165.x = -Std.int(realWid3 * box.pivot.centerFactorX + realX3);
                                var165.y = -Std.int(realHei3 * box.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var205 = box.rawTile.width;
                        var209 = box.rawTile.height;
                        var165 = new h2d.col.IPoint();
                        var213 = box.pivot;
                        if (!var213.isUndefined && !var213.usingFactor) {
                            var165.x = -Std.int(box.pivot.coordX);
                            var165.y = -Std.int(box.pivot.coordY);
                        } else {
                            var227 = box.pivot;
                            if (!var227.isUndefined && var227.usingFactor) {
                                var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                                var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var205 = box.rawTile.width;
                    var209 = box.rawTile.height;
                    var165 = new h2d.col.IPoint();
                    var213 = box.pivot;
                    if (!var213.isUndefined && !var213.usingFactor) {
                        var165.x = -Std.int(box.pivot.coordX);
                        var165.y = -Std.int(box.pivot.coordY);
                    } else {
                        var227 = box.pivot;
                        if (!var227.isUndefined && var227.usingFactor) {
                            var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                            var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var205 = box.rawTile.width;
                var209 = box.rawTile.height;
                var165 = new h2d.col.IPoint();
                var213 = box.pivot;
                if (!var213.isUndefined && !var213.usingFactor) {
                    var165.x = -Std.int(box.pivot.coordX);
                    var165.y = -Std.int(box.pivot.coordY);
                } else {
                    var227 = box.pivot;
                    if (!var227.isUndefined && var227.usingFactor) {
                        var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                        var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                    }
                }
            }
        } else {
            var205 = box.rawTile.width;
            var209 = box.rawTile.height;
            var165 = new h2d.col.IPoint();
            var213 = box.pivot;
            if (!var213.isUndefined && !var213.usingFactor) {
                var165.x = -Std.int(box.pivot.coordX);
                var165.y = -Std.int(box.pivot.coordY);
            } else {
                var227 = box.pivot;
                if (!var227.isUndefined && var227.usingFactor) {
                    var165.x = -Std.int(var205 * box.pivot.centerFactorX);
                    var165.y = -Std.int(var209 * box.pivot.centerFactorY);
                }
            }
        }
        box.rawTile.dx = var165.x;
        box.rawTile.dy = var165.y;
        var rawTileHeight: Int = box.rawTile.height;
        var var253: Float = var138 / rawTileHeight;
        box.posChanged = true;
        box.scaleY = var253;
        var var261: Float = fb.get_outerWidth() >> 1;
        var var265: Int = fb.get_outerHeight() >> 1;
        var var271: Int = Std.int(this.get_pixelScale() * (bmp != null ? 0.0 : 1.5));
        box.posChanged = true;
        box.x = var261;
        box.posChanged = true;
        box.y = var265 + var271;
        return;
    };
        var outerWidth: Int = fb.get_outerWidth();
        fb.posChanged = true;
        fb.x = -outerWidth;
        var content2: Array<{ var e: h2d.Flow; var t: Float; }> = cast this.content;
        var secToFrames2: Float = super.secToFrames(5.0);
        content2.unshift({ e: fb, t: secToFrames2 });
        var var66: Float = 0.0;
        var var169: Int = 0;
        for (var172 in this.content) {
            if (var169 == 0) {
                var e2: h2d.Flow;
                e2 = var172.e;
                var var69: Float;
                var69 = Std.int(var66);
                e2.posChanged = true;
                e2.y = var69;
            } else {
                var var183: Float;
                var183 = var66 - (var172.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0));
                var66 = var183;
                var tw2: Tweenie;
                tw2 = this.tw;
                var var76: (Void -> Dynamic);
                var76 = () -> var172.e.y;
                var var184: (Void -> Float);
                if (var76 == null) {
                    var184 = null;
                } else {
                    var184 = () -> cast(var76(), Float);
                }
                var var77: ((Dynamic) -> Void);
                var77 = (__anon_37096).bind(var172, _);
                var78 = var77;
                tw2.create_(var184, var78, null, Std.int(var183), TType.TEaseIn, 300.0);
            }
            var tw3: Tweenie;
            tw3 = this.tw;
            var var193: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var193 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var193 = hxd.Window.getInstance().get_width();
            }
            var var197: Float;
            var197 = var193 - var172.e.get_outerWidth();
            var var198: (Void -> Dynamic);
            var198 = () -> var172.e.x;
            var var199: (Void -> Float);
            if (var198 == null) {
                var199 = null;
            } else {
                var199 = () -> cast(var198(), Float);
            }
            var var200: ((Dynamic) -> Void);
            var200 = (__anon_37098).bind(var172, _);
            var var201: ((Float) -> Void);
            var201 = var200;
            tw3.create_(var199, var201, null, Std.int(var197) >> 1, TType.TEaseOut, 400.0);
            var tw4: Tweenie;
            tw4 = this.tw;
            var213 = () -> var172.e.alpha;
            var var214: (Void -> Float);
            if (var213 == null) {
                var214 = null;
            } else {
                var214 = () -> cast(var213(), Float);
            }
            var var215: ((Dynamic) -> Void);
            var215 = (var1) -> var172.e.alpha = cast(var1, Float);
            var var216: ((Float) -> Void);
            var216 = var215;
            tw4.create_(var214, var216, null, (var169 == 0 ? 1.0 : 0.45), TType.TEaseIn, 300.0);
            var169++;
        }
        var tw5: Tweenie = this.tw;
        var var226: (Void -> Dynamic) = () -> fb.alpha;
        if (var226 == null) {
            var227 = null;
        } else {
            var227 = () -> cast(var226(), Float);
        }
        var var228: ((Dynamic) -> Void) = (var1) -> fb.alpha = cast(var1, Float);
        var var229: ((Float) -> Void);
        var229 = var228;
        tw5.create_(var227, var229, cast 0, 1.0, TType.TEaseOut, 200.0);
        fb.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
    }

    public override function onResize(): Void {
        super.onResize();
        var y: Int = 0;
        var i: Int = 0;
        for (c in this.content) {
            c.e.reflow();
            var cE: h2d.Flow;
            cE = c.e;
            var var26: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var26 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var26 = hxd.Window.getInstance().get_width();
            }
            var var16: Float;
            var16 = Std.int(var26 - c.e.get_outerWidth()) >> 1;
            cE.posChanged = true;
            cE.x = var16;
            if (i > 0) {
                y -= c.e.get_outerHeight() + Std.int(this.get_pixelScale() * 20.0);
            }
            var cE2: h2d.Flow;
            cE2 = c.e;
            cE2.posChanged = true;
            cE2.y = y;
            i++;
        }
        for (e in this.taunts) {
            e.e.reflow();
        }
        var root2: h2d.Layers = this.root;
        var var53: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var53 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var53 = hxd.Window.getInstance().get_height();
        }
        var var57: Float = var53 * 0.19;
        var var58: Int = Std.int(var57);
        root2.posChanged = true;
        root2.y = var58;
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
        var tauntWrapper2: h2d.Object<Dynamic> = this.tauntWrapper;
        if (tauntWrapper2 != null && tauntWrapper2.parent != null) {
            tauntWrapper2.parent.removeChild(tauntWrapper2);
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

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_37025(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.y = cast(var1, Float);
    }

    public static function __anon_37027(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.x = cast(var1, Float);
    }

    public static function __anon_37032(line: __ClosureCtx_24101): Void {
        var var6: Int = Std.int((switch (line) { case __ClosureCtx_24101.Ctx(_, _, _, __param): __param; }).get_pixelScale() * 2.0);
        (switch (line) { case __ClosureCtx_24101.Ctx(__param, _, _, _): __param; }).set_horizontalSpacing(var6);
        var var20: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var20 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var20 = hxd.Window.getInstance().get_width();
        }
        var var23: Float = 50.0 * var20 / 100.0;
        (switch (line) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).maxWidthWanted = var23;
        (switch (line) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).onResize();
        (switch (line) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).onResize();
        if ((switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }) != null) {
            var pixelScale: Float = (switch (line) { case __ClosureCtx_24101.Ctx(_, _, _, __param): __param; }).get_pixelScale();
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).posChanged = true;
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).scaleX = pixelScale;
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).posChanged = true;
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).scaleY = pixelScale;
        }
    }

    public static function __anon_37036(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.y = cast(var1, Float);
    }

    public static function __anon_37038(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.x = cast(var1, Float);
    }

    public static function __anon_37048(fb: __ClosureCtx_24101): Void {
        var var15: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var15 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var15 = hxd.Window.getInstance().get_width();
        }
        var var18: Float = 50.0 * var15 / 100.0;
        (switch (fb) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).maxWidthWanted = var18;
        (switch (fb) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).onResize();
        (switch (fb) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).onResize();
        if ((switch (fb) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }) != null) {
            var pixelScale: Float = (switch (fb) { case __ClosureCtx_24101.Ctx(_, _, _, __param): __param; }).get_pixelScale();
            (switch (fb) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).posChanged = true;
            (switch (fb) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).scaleX = pixelScale;
            (switch (fb) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).posChanged = true;
            (switch (fb) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).scaleY = pixelScale;
        }
        var var32: Int = Std.int((switch (fb) { case __ClosureCtx_24101.Ctx(_, _, _, __param): __param; }).get_pixelScale() * 5.0);
        (switch (fb) { case __ClosureCtx_24101.Ctx(__param, _, _, _): __param; }).set_horizontalSpacing(var32);
    }

    public static function __anon_37049(fb: __ClosureCtx_24109): Void {
        var var8: Int = (switch (fb) { case __ClosureCtx_24109.Ctx(__param, _, _, _): __param; }).get_outerWidth() + Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, _, _, __param): __param; }).get_pixelScale() * 40.0);
        var var20: h2d.col.IPoint;
        var var78: Float;
        var var82: Float;
        var var86: SpritePivot;
        var var100: SpritePivot;
        if (!(switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).destroyed) {
            if ((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).lib != null) {
                if ((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).groupName != null) {
                    if ((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).frameData != null) {
                        var frameData2: FrameData;
                        frameData2 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).frameData;
                        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.setPosition(frameData2.x, frameData2.y);
                        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.setSize(frameData2.wid, frameData2.hei);
                        var realX2: Float;
                        realX2 = frameData2.realX;
                        var realY2: Float;
                        realY2 = frameData2.realY;
                        var realWid2: Float;
                        realWid2 = frameData2.realWid;
                        var realHei2: Float;
                        realHei2 = frameData2.realHei;
                        var20 = new h2d.col.IPoint();
                        var pivot2: SpritePivot;
                        pivot2 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                        if (!pivot2.isUndefined && !pivot2.usingFactor) {
                            var20.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX + realX2);
                            var20.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY + realY2);
                        } else {
                            var pivot3: SpritePivot;
                            pivot3 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                            if (!pivot3.isUndefined && pivot3.usingFactor) {
                                var20.x = -Std.int(realWid2 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX + realX2);
                                var20.y = -Std.int(realHei2 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var78 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
                        var82 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
                        var20 = new h2d.col.IPoint();
                        var86 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                        if (!var86.isUndefined && !var86.usingFactor) {
                            var20.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                            var20.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
                        } else {
                            var100 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                            if (!var100.isUndefined && var100.usingFactor) {
                                var20.x = -Std.int(var78 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                                var20.y = -Std.int(var82 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var78 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
                    var82 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
                    var20 = new h2d.col.IPoint();
                    var86 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                    if (!var86.isUndefined && !var86.usingFactor) {
                        var20.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                        var20.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
                    } else {
                        var100 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                        if (!var100.isUndefined && var100.usingFactor) {
                            var20.x = -Std.int(var78 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                            var20.y = -Std.int(var82 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var78 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
                var82 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
                var20 = new h2d.col.IPoint();
                var86 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                if (!var86.isUndefined && !var86.usingFactor) {
                    var20.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                    var20.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
                } else {
                    var100 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                    if (!var100.isUndefined && var100.usingFactor) {
                        var20.x = -Std.int(var78 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                        var20.y = -Std.int(var82 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                    }
                }
            }
        } else {
            var78 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
            var82 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
            var20 = new h2d.col.IPoint();
            var86 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
            if (!var86.isUndefined && !var86.usingFactor) {
                var20.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                var20.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
            } else {
                var100 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                if (!var100.isUndefined && var100.usingFactor) {
                    var20.x = -Std.int(var78 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                    var20.y = -Std.int(var82 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                }
            }
        }
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.dx = var20.x;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.dy = var20.y;
        var rawTileWidth: Int = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
        var var126: Float = var8 / rawTileWidth;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).posChanged = true;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).scaleX = var126;
        var var138: Int = (switch (fb) { case __ClosureCtx_24109.Ctx(__param, _, _, _): __param; }).get_outerHeight() + Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, _, _, __param): __param; }).get_pixelScale() * 10.0);
        var var165: h2d.col.IPoint;
        var var205: Float;
        var var209: Float;
        var var213: SpritePivot;
        var var227: SpritePivot;
        if (!(switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).destroyed) {
            if ((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).lib != null) {
                if ((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).groupName != null) {
                    if ((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).frameData != null) {
                        var frameData3: FrameData;
                        frameData3 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).frameData;
                        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.setPosition(frameData3.x, frameData3.y);
                        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.setSize(frameData3.wid, frameData3.hei);
                        var realX3: Float;
                        realX3 = frameData3.realX;
                        var realY3: Float;
                        realY3 = frameData3.realY;
                        var realWid3: Float;
                        realWid3 = frameData3.realWid;
                        var realHei3: Float;
                        realHei3 = frameData3.realHei;
                        var165 = new h2d.col.IPoint();
                        var pivot4: SpritePivot;
                        pivot4 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                        if (!pivot4.isUndefined && !pivot4.usingFactor) {
                            var165.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX + realX3);
                            var165.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY + realY3);
                        } else {
                            var pivot5: SpritePivot;
                            pivot5 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                            if (!pivot5.isUndefined && pivot5.usingFactor) {
                                var165.x = -Std.int(realWid3 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX + realX3);
                                var165.y = -Std.int(realHei3 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var205 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
                        var209 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
                        var165 = new h2d.col.IPoint();
                        var213 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                        if (!var213.isUndefined && !var213.usingFactor) {
                            var165.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                            var165.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
                        } else {
                            var227 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                            if (!var227.isUndefined && var227.usingFactor) {
                                var165.x = -Std.int(var205 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                                var165.y = -Std.int(var209 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                            }
                        }
                    }
                } else {
                    var205 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
                    var209 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
                    var165 = new h2d.col.IPoint();
                    var213 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                    if (!var213.isUndefined && !var213.usingFactor) {
                        var165.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                        var165.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
                    } else {
                        var227 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                        if (!var227.isUndefined && var227.usingFactor) {
                            var165.x = -Std.int(var205 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                            var165.y = -Std.int(var209 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                        }
                    }
                }
            } else {
                var205 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
                var209 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
                var165 = new h2d.col.IPoint();
                var213 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                if (!var213.isUndefined && !var213.usingFactor) {
                    var165.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                    var165.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
                } else {
                    var227 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                    if (!var227.isUndefined && var227.usingFactor) {
                        var165.x = -Std.int(var205 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                        var165.y = -Std.int(var209 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                    }
                }
            }
        } else {
            var205 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.width;
            var209 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
            var165 = new h2d.col.IPoint();
            var213 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
            if (!var213.isUndefined && !var213.usingFactor) {
                var165.x = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordX);
                var165.y = -Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.coordY);
            } else {
                var227 = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot;
                if (!var227.isUndefined && var227.usingFactor) {
                    var165.x = -Std.int(var205 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorX);
                    var165.y = -Std.int(var209 * (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).pivot.centerFactorY);
                }
            }
        }
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.dx = var165.x;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.dy = var165.y;
        var rawTileHeight: Int = (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).rawTile.height;
        var var253: Float = var138 / rawTileHeight;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).posChanged = true;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).scaleY = var253;
        var var261: Float = (switch (fb) { case __ClosureCtx_24109.Ctx(__param, _, _, _): __param; }).get_outerWidth() >> 1;
        var var265: Int = (switch (fb) { case __ClosureCtx_24109.Ctx(__param, _, _, _): __param; }).get_outerHeight() >> 1;
        var var271: Int = Std.int((switch (fb) { case __ClosureCtx_24109.Ctx(_, _, _, __param): __param; }).get_pixelScale() * ((switch (fb) { case __ClosureCtx_24109.Ctx(_, _, __param, _): __param; }) != null ? 0.0 : 1.5));
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).posChanged = true;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).x = var261;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).posChanged = true;
        (switch (fb) { case __ClosureCtx_24109.Ctx(_, __param, _, _): __param; }).y = var265 + var271;
    }

    public static function __anon_37051(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.y = cast(var1, Float);
    }

    public static function __anon_37053(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.x = cast(var1, Float);
    }

    public static function __anon_37058(line: __ClosureCtx_24101): Void {
        var var6: Int = Std.int((switch (line) { case __ClosureCtx_24101.Ctx(_, _, _, __param): __param; }).get_pixelScale() * 2.0);
        (switch (line) { case __ClosureCtx_24101.Ctx(__param, _, _, _): __param; }).set_horizontalSpacing(var6);
        var var20: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var20 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var20 = hxd.Window.getInstance().get_width();
        }
        var var23: Float = 50.0 * var20 / 100.0;
        (switch (line) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).maxWidthWanted = var23;
        (switch (line) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).onResize();
        (switch (line) { case __ClosureCtx_24101.Ctx(_, _, __param, _): __param; }).onResize();
        if ((switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }) != null) {
            var pixelScale: Float = (switch (line) { case __ClosureCtx_24101.Ctx(_, _, _, __param): __param; }).get_pixelScale();
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).posChanged = true;
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).scaleX = pixelScale;
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).posChanged = true;
            (switch (line) { case __ClosureCtx_24101.Ctx(_, __param, _, _): __param; }).scaleY = pixelScale;
        }
    }

    public static function __anon_37062(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.y = cast(var1, Float);
    }

    public static function __anon_37064(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.x = cast(var1, Float);
    }

    public static function __anon_37073(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.y = cast(var1, Float);
    }

    public static function __anon_37075(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.x = cast(var1, Float);
    }

    public static function __anon_37079(fb: h2d.Flow, var1: Dynamic): Void {
        fb.alpha = cast(var1, Float);
    }

    public static function __anon_37085(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.y = cast(var1, Float);
    }

    public static function __anon_37087(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.x = cast(var1, Float);
    }

    public static function __anon_37096(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.y = cast(var1, Float);
    }

    public static function __anon_37098(e: { var e: h2d.Flow; var t: Float; }, var1: Dynamic): Void {
        var eE: h2d.Flow = e.e;
        eE.posChanged = true;
        eE.x = cast(var1, Float);
    }
}
