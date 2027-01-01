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
        var biome: Data.Biome = (pr.Game.ME != null && pr.Game.ME.curLevel != null ? (pr.Game.ME.curLevel.map.biome) : null);
        var hSprite: HSprite = Assets.ui.h_get("walterWhite");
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
            var v02: Null<Float> = Data.gui.byId.get(layoutKey).v0;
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
            var v03: Null<Float> = Data.gui.byId.get(layoutKey).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            alphaBlue2 = cast(v03, Float);
        }
        this.bgColor.alpha = alphaBlue2;
        super.addChildAt(this.bgColor, 0);
        var hSprite2: HSprite = Assets.ui.h_get("logoDeadCells", 0, 1, 1);
        this.logo = hSprite2;
        super.addChildAt(this.logo, 0);
        var hSprite3: HSprite = Assets.ui.h_get("gradientTop", 0, 0, 0);
        this.botGradient = hSprite3;
        var botGradient: HSprite = this.botGradient;
        botGradient.rotation = -Math.PI / 2.0;
        this.botGradient.colorize(0);
        this.botGradient.alpha = ((biome != null ? biome.uiProps.alphaGradientBot : 0.2));
        super.addChildAt(this.botGradient, 0);
        if (lines) {
            var hSprite4: HSprite = Assets.ui.h_get("walterWhite");
            this.topLine = hSprite4;
            this.topLine.alpha = 0.2;
            super.addChildAt(this.topLine, 0);
            var hSprite5: HSprite = Assets.ui.h_get("walterWhite");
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
            var v02: Null<Float> = Data.gui.byId.get(str).v0;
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
            var v03: Null<Float> = Data.gui.byId.get(str2).v0;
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
