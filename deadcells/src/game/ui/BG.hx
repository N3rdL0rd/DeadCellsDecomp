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
        var layoutKey: String;
        super(null);
        this.process = process;
        this.exceptionDeMerde = false;
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (pr.Game.ME != null && pr.Game.ME.curLevel != null ? (cast pr.Game.ME.curLevel.map.biome) : null);
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        var zzParent0: h2d.Object = null;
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
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
        bgBlackColor.x = (color >> 16 & 255) / 255.0;
        bgBlackColor.y = (color >> 8 & 255) / 255.0;
        bgBlackColor.z = (color & 255) / 255.0;
        bgBlackColor.w = (color >>> 24) / 255.0;
        var alphaBlack2: Float;
        if (biome != null) {
            alphaBlack2 = biome.uiProps.alphaBlack;
        } else {
            layoutKey = "co_defaultOpacityBlack";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            alphaBlack2 = cast(v02, Float);
        }
        this.bgBlack.alpha = alphaBlack2;
        super.addChildAt(this.bgBlack, 0);
        this.bgColor = new h2d.Graphics(null);
        var alphaBlue2: Float;
        if (biome != null) {
            alphaBlue2 = biome.uiProps.alphaBlue;
        } else {
            layoutKey = "co_defaultOpacityBlue";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            alphaBlue2 = cast(v03, Float);
        }
        this.bgColor.alpha = alphaBlue2;
        super.addChildAt(this.bgColor, 0);
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 1;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "logoDeadCells", n2);
        var zzParent1: h2d.Object = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.logo = hSprite2;
        super.addChildAt(this.logo, 0);
        var n3: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 0;
        var centerFactorY2: Null<Float> = cast 0;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "gradientTop", n3);
        var zzParent2: h2d.Object = null;
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX2, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.botGradient = hSprite3;
        var botGradient: HSprite = this.botGradient;
        botGradient.rotation = -Math.PI / 2.0;
        var botGradientColor: h3d.Vector = this.botGradient.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var color2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 0;
        botGradientColor.x = (color2 >> 16 & 255) / 255.0;
        botGradientColor.y = (color2 >> 8 & 255) / 255.0;
        botGradientColor.z = (color2 & 255) / 255.0;
        botGradientColor.w = (color2 >>> 24) / 255.0;
        this.botGradient.alpha = ((biome != null ? biome.uiProps.alphaGradientBot : 0.2));
        super.addChildAt(this.botGradient, 0);
        if (lines) {
            var hSprite4: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            var zzParent3: h2d.Object = null;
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
            var hSprite5: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            var zzParent4: h2d.Object = null;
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
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var rpvar68: Float = customStageWidth;
        bgBlack2.scaleX = rpvar68;
        var bgBlack3: HSprite = this.bgBlack;
        var process12: Process = this.process;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var rpvar75: Float = customStageHeight;
        bgBlack3.scaleY = rpvar75;
        var gUIColor: Int = Cdb.getGUIColor("co_colorBGDark");
        var rpvar88 = gUIColor >> 16 & 255;
        var rpvar90 = gUIColor >> 8 & 255;
        var rpvar92 = gUIColor & 255;
        var value: Float = rpvar88 / 255.0;
        var value2: Float = rpvar90 / 255.0;
        var value3: Float = rpvar92 / 255.0;
        var rpAlphavar92: Float = 1.0;
        var gUIColor2: Int = Cdb.getGUIColor("co_colorBGLight");
        var rpvar102 = gUIColor2 >> 16 & 255;
        var rpvar104 = gUIColor2 >> 8 & 255;
        var rpvar106 = gUIColor2 & 255;
        var value4: Float = rpvar102 / 255.0;
        var value5: Float = rpvar104 / 255.0;
        var value6: Float = rpvar106 / 255.0;
        var rpAlphavar106: Float = 1.0;
        this.bgColor.clear();
        this.bgColor.beginFill(0);
        this.bgColor.addVertex(0.0, 0.0, value4, value5, value6, 1.0);
        var process13: Process = this.process;
        var bgColor5: h2d.Graphics = this.bgColor;
        bgColor5.addVertex((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.1, 0.0, value, value2, value3, 1.0);
        var process3: Process = this.process;
        var bgColor6: h2d.Graphics = this.bgColor;
        bgColor6.addVertex(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) : Int), 0.0, value, value2, value3, 1.0);
        var bgColor7: h2d.Graphics = this.bgColor;
        var process4: Process = this.process;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var process5: Process = this.process;
        bgColor7.addVertex(customStageWidth2, (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.9, value, value2, value3, 1.0);
        var bgColor2: h2d.Graphics = this.bgColor;
        var process6: Process = this.process;
        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var process7: Process = this.process;
        bgColor2.addVertex(customStageWidth3, ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int), value4, value5, value6, 1.0);
        var bgColor3: h2d.Graphics = this.bgColor;
        var process8: Process = this.process;
        var customStageWidth4: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var process9: Process = this.process;
        bgColor3.addVertex(customStageWidth4 * 0.9, ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int), value, value2, value3, 1.0);
        var process10: Process = this.process;
        var bgColor4: h2d.Graphics = this.bgColor;
        bgColor4.addVertex(0.0, ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) : Int), value, value2, value3, 1.0);
        var process11: Process = this.process;
        var bgColor8: h2d.Graphics = this.bgColor;
        bgColor8.addVertex(0.0, (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.1, value, value2, value3, 1.0);
        this.bgColor.endFill();
        var botGradient3: HSprite = this.botGradient;
        var process14: Process = this.process;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        {
            var str: String = (this.topBotSame ? "op_paddingTop" : "op_paddingBot");
            var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + str;
            }
            var process15: Process = this.process;
            var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            botGradient3.y = customStageHeight2 - cast(v02, Float) * 0.01 * customStageHeight3;
        }
        var botGradient4: HSprite = this.botGradient;
        var process16: Process = this.process;
        var customStageWidth5: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var botGradient2: HSprite = this.botGradient;
        var iPoint: h2d.col.IPoint;
        if (!botGradient2.destroyed && botGradient2.lib != null && botGradient2.groupName != null && botGradient2.frameData != null) {
            var frameData: FrameData = botGradient2.frameData;
            botGradient2.rawTile.setPosition(frameData.x, frameData.y);
            botGradient2.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var rpPivot = botGradient2.pivot;
            if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                iPoint.x = -Std.int(botGradient2.pivot.coordX + realX2);
                iPoint.y = -Std.int(botGradient2.pivot.coordY + realY2);
            } else {
                var rpPivot2 = botGradient2.pivot;
                if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * botGradient2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * botGradient2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = botGradient2.rawTile.width;
            var rawTileHeight: Float = botGradient2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var rpPivot3 = botGradient2.pivot;
            if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                iPoint.x = -Std.int(botGradient2.pivot.coordX);
                iPoint.y = -Std.int(botGradient2.pivot.coordY);
            } else {
                var rpPivot4 = botGradient2.pivot;
                if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * botGradient2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * botGradient2.pivot.centerFactorY);
                }
            }
        }
        botGradient2.rawTile.dx = iPoint.x;
        botGradient2.rawTile.dy = iPoint.y;
        botGradient4.scaleY = customStageWidth5 / botGradient2.rawTile.height;
        var botGradient5: HSprite = this.botGradient;
        var pixelScale: Float = this.get_pixelScale();
        botGradient5.scaleX = pixelScale;
        if (this.topLine != null) {
            var topLine2: HSprite = this.topLine;
            var x: Float = 15.0 * this.get_pixelScale();
            topLine2.x = x;
            var topLine3: HSprite = this.topLine;
            var str2: String = (this.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v03: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + str2;
            }
            var process17: Process = this.process;
            var customStageHeight4: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            topLine3.y = cast(v03, Float) * 0.01 * customStageHeight4;
            var topLine4: HSprite = this.topLine;
            var process18: Process = this.process;
            var customStageWidth6: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            topLine4.scaleX = customStageWidth6 - this.topLine.x * 2.0;
            var topLine5: HSprite = this.topLine;
            var pixelScale2: Float = this.get_pixelScale();
            topLine5.scaleY = pixelScale2;
        }
        if (this.botLine != null) {
            var botLine2: HSprite = this.botLine;
            var x2: Float = 15.0 * this.get_pixelScale();
            botLine2.x = x2;
            var botLine3: HSprite = this.botLine;
            botLine3.y = this.botGradient.y;
            var botLine4: HSprite = this.botLine;
            var process19: Process = this.process;
            var customStageWidth7: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            botLine4.scaleX = customStageWidth7 - this.topLine.x * 2.0;
            var botLine5: HSprite = this.botLine;
            var pixelScale3: Float = this.get_pixelScale();
            botLine5.scaleY = pixelScale3;
        }
        var logo2: HSprite = this.logo;
        var pixelScale4: Float = this.get_pixelScale();
        logo2.scaleX = pixelScale4;
        logo2.scaleY = pixelScale4;
        var logo3: HSprite = this.logo;
        var process20: Process = this.process;
        var customStageWidth8: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var rpvar420: Float = customStageWidth8;
        logo3.x = rpvar420;
        var logo4: HSprite = this.logo;
        var process21: Process = this.process;
        var customStageHeight5: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var rpvar430: Float = customStageHeight5;
        logo4.y = rpvar430;
    }
}
