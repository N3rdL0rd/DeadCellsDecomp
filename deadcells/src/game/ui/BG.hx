// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import ui.Process;

class BG extends h2d.Layers {
    public var process: Process;
    public var bgBlack: HSprite;
    public var bgColor: h2d.Graphics;
    public var topLine: HSprite;
    public var botLine: HSprite;
    public var botGradient: HSprite;
    public var logo: HSprite;
    public var topBotSame: Bool;
    public var exceptionDeMerde: Bool;

    public function new(process: Process, lines: Bool = true, logoDC: Bool = false) {
        super(null);
        this.process = process;
        this.exceptionDeMerde = false;
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            biome = pr.Game.ME.curLevel.map.biome;
        } else {
            biome = null;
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
        this.bgBlack = hSprite;
        var bgBlackColor: h3d.Vector = this.bgBlack.color;
        var var27: Null<Float> = 1.0;
        if (var27 == null) {
            var27 = 1.0;
        }
        var var29: Int = Std.int(cast(var27, Float) * 255.0) << 24 | 0;
        bgBlackColor.x = (var29 >> 16 & 255) / 255.0;
        bgBlackColor.y = (var29 >> 8 & 255) / 255.0;
        bgBlackColor.z = (var29 & 255) / 255.0;
        bgBlackColor.w = (var29 >>> 24) / 255.0;
        var var89: Float;
        if (biome != null) {
            var89 = biome.uiProps.alphaBlack;
        } else {
            var v02: Null<Float> = (cast Data.gui.byId.get("co_defaultOpacityBlack") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_defaultOpacityBlack";
            }
            var89 = cast(v02, Float);
        }
        this.bgBlack.alpha = var89;
        super.addChildAt(this.bgBlack, 0);
        this.bgColor = new h2d.Graphics(null);
        var var41: Float;
        if (biome != null) {
            var41 = biome.uiProps.alphaBlue;
        } else {
            var v03: Null<Float> = (cast Data.gui.byId.get("co_defaultOpacityBlue") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "co_defaultOpacityBlue";
            }
            var41 = cast(v03, Float);
        }
        this.bgColor.alpha = var41;
        super.addChildAt(this.bgColor, 0);
        var var42: Null<Int> = 0;
        var var109: Null<Float> = cast 1;
        var var111: Null<Float> = cast 1;
        if (var111 == null) {
            var111 = 0.0;
        }
        if (var109 == null) {
            var109 = 0.0;
        }
        if (var42 == null) {
            var42 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "logoDeadCells", var42, null);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var109, Float);
        pivot3.centerFactorY = cast(var111, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.logo = hSprite2;
        super.addChildAt(this.logo, 0);
        var var126: Null<Int> = 0;
        var var128: Null<Float> = cast 0;
        var var48: Null<Float> = cast 0;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var128 == null) {
            var128 = 0.0;
        }
        if (var126 == null) {
            var126 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "gradientTop", var126, null);
        var zzParent2: h2d.Object<Dynamic> = null;
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var128, Float);
        pivot4.centerFactorY = cast(var48, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.botGradient = hSprite3;
        var botGradient2: HSprite = this.botGradient;
        botGradient2.posChanged = true;
        botGradient2.rotation = -Math.PI / 2.0;
        var botGradientColor: h3d.Vector = this.botGradient.color;
        var var151: Null<Float> = 1.0;
        if (var151 == null) {
            var151 = 1.0;
        }
        var var32: Int = Std.int(cast(var151, Float) * 255.0) << 24 | 0;
        botGradientColor.x = (var32 >> 16 & 255) / 255.0;
        botGradientColor.y = (var32 >> 8 & 255) / 255.0;
        botGradientColor.z = (var32 & 255) / 255.0;
        botGradientColor.w = (var32 >>> 24) / 255.0;
        var botGradient3: HSprite = this.botGradient;
        var var175: Float;
        if (biome != null) {
            var175 = biome.uiProps.alphaGradientBot;
        } else {
            var175 = 0.2;
        }
        botGradient3.alpha = var175;
        super.addChildAt(this.botGradient, 0);
        if (lines) {
            var hSprite4: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            var zzParent3: h2d.Object<Dynamic> = null;
            if (zzParent3 != null) {
                zzParent3.addChild(hSprite4);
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
            this.topLine = hSprite4;
            this.topLine.alpha = 0.2;
            super.addChildAt(this.topLine, 0);
            var hSprite5: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            var zzParent4: h2d.Object<Dynamic> = null;
            if (zzParent4 != null) {
                zzParent4.addChild(hSprite5);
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
            this.botLine = hSprite5;
            this.botLine.alpha = 0.2;
            super.addChildAt(this.botLine, 0);
        }
        this.topBotSame = false;
        this.onResize();
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function onResize(): Void {
        var bgBlack2: HSprite = this.bgBlack;
        var process2: Process = this.process;
        var var68: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var68 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var68 = hxd.Window.getInstance().get_width();
        }
        bgBlack2.posChanged = true;
        bgBlack2.scaleX = var68;
        var bgBlack3: HSprite = this.bgBlack;
        var process12: Process = this.process;
        var var75: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var75 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var75 = hxd.Window.getInstance().get_height();
        }
        bgBlack3.posChanged = true;
        bgBlack3.scaleY = var75;
        var gUIColor: Int = Cdb.getGUIColor("co_colorBGDark");
        var var88: Float = (gUIColor >> 16 & 255) / 255.0;
        var var90: Float = (gUIColor >> 8 & 255) / 255.0;
        var var92: Float = (gUIColor & 255) / 255.0;
        var gUIColor2: Int = Cdb.getGUIColor("co_colorBGLight");
        var var102: Float = (gUIColor2 >> 16 & 255) / 255.0;
        var var104: Float = (gUIColor2 >> 8 & 255) / 255.0;
        var var106: Float = (gUIColor2 & 255) / 255.0;
        this.bgColor.clear();
        this.bgColor.beginFill(0);
        this.bgColor.addVertex(0.0, 0.0, var102, var104, var106, 1.0);
        var process13: Process = this.process;
        var bgColor5: h2d.Graphics = this.bgColor;
        var var115: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var115 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var115 = hxd.Window.getInstance().get_width();
        }
        bgColor5.addVertex(var115 * 0.1, 0.0, var88, var90, var92, 1.0);
        var process3: Process = this.process;
        var bgColor6: h2d.Graphics = this.bgColor;
        var var129: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var129 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var129 = hxd.Window.getInstance().get_width();
        }
        bgColor6.addVertex(var129, 0.0, var88, var90, var92, 1.0);
        var bgColor7: h2d.Graphics = this.bgColor;
        var process4: Process = this.process;
        var var141: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var141 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var141 = hxd.Window.getInstance().get_width();
        }
        var process5: Process = this.process;
        var var143: Float = var141;
        var var147: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var147 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var147 = hxd.Window.getInstance().get_height();
        }
        bgColor7.addVertex(var143, var147 * 0.9, var88, var90, var92, 1.0);
        var bgColor2: h2d.Graphics = this.bgColor;
        var process6: Process = this.process;
        var var158: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var158 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var158 = hxd.Window.getInstance().get_width();
        }
        var process7: Process = this.process;
        var var160: Float = var158;
        var var164: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var164 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var164 = hxd.Window.getInstance().get_height();
        }
        bgColor2.addVertex(var160, var164, var102, var104, var106, 1.0);
        var bgColor3: h2d.Graphics = this.bgColor;
        var process8: Process = this.process;
        var var174: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var174 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var174 = hxd.Window.getInstance().get_width();
        }
        var process9: Process = this.process;
        var var178: Float = var174 * 0.9;
        var var182: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var182 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var182 = hxd.Window.getInstance().get_height();
        }
        bgColor3.addVertex(var178, var182, var88, var90, var92, 1.0);
        var process10: Process = this.process;
        var bgColor4: h2d.Graphics = this.bgColor;
        var var193: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var193 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var193 = hxd.Window.getInstance().get_height();
        }
        bgColor4.addVertex(0.0, var193, var88, var90, var92, 1.0);
        var process11: Process = this.process;
        var bgColor8: h2d.Graphics = this.bgColor;
        var var205: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var205 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var205 = hxd.Window.getInstance().get_height();
        }
        bgColor8.addVertex(0.0, var205 * 0.1, var88, var90, var92, 1.0);
        this.bgColor.endFill();
        var botGradient3: HSprite = this.botGradient;
        var process14: Process = this.process;
        var var220: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var220 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var220 = hxd.Window.getInstance().get_height();
        }
        var var223: String = (this.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v02: Null<Float> = (cast Data.gui.byId.get(var223) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var223;
        }
        var process15: Process = this.process;
        var var230: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var230 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var230 = hxd.Window.getInstance().get_height();
        }
        botGradient3.posChanged = true;
        botGradient3.y = var220 - cast(v02, Float) * 0.01 * var230;
        var botGradient4: HSprite = this.botGradient;
        var process16: Process = this.process;
        var var246: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var246 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var246 = hxd.Window.getInstance().get_width();
        }
        var botGradient2: HSprite = this.botGradient;
        var var62: h2d.col.IPoint;
        if (!botGradient2.destroyed && botGradient2.lib != null && botGradient2.groupName != null && botGradient2.frameData != null) {
            var frameData2: FrameData = botGradient2.frameData;
            botGradient2.rawTile.setPosition(frameData2.x, frameData2.y);
            botGradient2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var62 = new h2d.col.IPoint();
            if (!botGradient2.pivot.isUndefined && !botGradient2.pivot.usingFactor) {
                var62.x = -Std.int(botGradient2.pivot.coordX + realX2);
                var62.y = -Std.int(botGradient2.pivot.coordY + realY2);
            } else {
                if (!botGradient2.pivot.isUndefined && botGradient2.pivot.usingFactor) {
                    var62.x = -Std.int(realWid2 * botGradient2.pivot.centerFactorX + realX2);
                    var62.y = -Std.int(realHei2 * botGradient2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = botGradient2.rawTile.width;
            var rawTileHeight: Float = botGradient2.rawTile.height;
            var62 = new h2d.col.IPoint();
            if (!botGradient2.pivot.isUndefined && !botGradient2.pivot.usingFactor) {
                var62.x = -Std.int(botGradient2.pivot.coordX);
                var62.y = -Std.int(botGradient2.pivot.coordY);
            } else {
                if (!botGradient2.pivot.isUndefined && botGradient2.pivot.usingFactor) {
                    var62.x = -Std.int(rawTileWidth * botGradient2.pivot.centerFactorX);
                    var62.y = -Std.int(rawTileHeight * botGradient2.pivot.centerFactorY);
                }
            }
        }
        botGradient2.rawTile.dx = var62.x;
        botGradient2.rawTile.dy = var62.y;
        botGradient4.posChanged = true;
        botGradient4.scaleY = var246 / botGradient2.rawTile.height;
        var botGradient5: HSprite = this.botGradient;
        var pixelScale: Float = this.get_pixelScale();
        botGradient5.posChanged = true;
        botGradient5.scaleX = pixelScale;
        if (this.topLine != null) {
            var topLine2: HSprite = this.topLine;
            var var339: Float = 15.0 * this.get_pixelScale();
            topLine2.posChanged = true;
            topLine2.x = var339;
            var topLine3: HSprite = this.topLine;
            var var343: String = (this.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v03: Null<Float> = (cast Data.gui.byId.get(var343) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + var343;
            }
            var process17: Process = this.process;
            var var357: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var357 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var357 = hxd.Window.getInstance().get_height();
            }
            topLine3.posChanged = true;
            topLine3.y = cast(v03, Float) * 0.01 * var357;
            var topLine4: HSprite = this.topLine;
            var process18: Process = this.process;
            var var371: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var371 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var371 = hxd.Window.getInstance().get_width();
            }
            topLine4.posChanged = true;
            topLine4.scaleX = var371 - this.topLine.x * 2.0;
            var topLine5: HSprite = this.topLine;
            var pixelScale2: Float = this.get_pixelScale();
            topLine5.posChanged = true;
            topLine5.scaleY = pixelScale2;
        }
        if (this.botLine != null) {
            var botLine2: HSprite = this.botLine;
            var var386: Float = 15.0 * this.get_pixelScale();
            botLine2.posChanged = true;
            botLine2.x = var386;
            var botLine3: HSprite = this.botLine;
            botLine3.posChanged = true;
            botLine3.y = this.botGradient.y;
            var botLine4: HSprite = this.botLine;
            var process19: Process = this.process;
            var var398: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var398 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var398 = hxd.Window.getInstance().get_width();
            }
            botLine4.posChanged = true;
            botLine4.scaleX = var398 - this.topLine.x * 2.0;
            var botLine5: HSprite = this.botLine;
            var pixelScale3: Float = this.get_pixelScale();
            botLine5.posChanged = true;
            botLine5.scaleY = pixelScale3;
        }
        var logo2: HSprite = this.logo;
        var pixelScale4: Float = this.get_pixelScale();
        logo2.posChanged = true;
        logo2.scaleX = pixelScale4;
        logo2.posChanged = true;
        logo2.scaleY = pixelScale4;
        var logo3: HSprite = this.logo;
        var process20: Process = this.process;
        var var420: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var420 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var420 = hxd.Window.getInstance().get_width();
        }
        logo3.posChanged = true;
        logo3.x = var420;
        var logo4: HSprite = this.logo;
        var process21: Process = this.process;
        var var430: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var430 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var430 = hxd.Window.getInstance().get_height();
        }
        logo4.posChanged = true;
        logo4.y = var430;
    }
}
