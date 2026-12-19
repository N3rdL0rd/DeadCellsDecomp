// This file has been completely decompiled.
package ui;

import achievements.EAchievement;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;

class GameOver extends Process {
    public static var ME: GameOver;

    public var f: h2d.Flow;
    public var topLine: HSprite;
    public var mainText: Text;
    public var cellText: Text;
    public var botLine: HSprite;

    public function new(str: Dynamic, isReal: Bool, customFont: { var chars: String; var font: String; }) {
        super(pr.Game.ME);
        GameOver.ME = this;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MASK);
        var str1: String = StringTools.replace(StringTools.replace(StringTools.replace(StringTools.replace(StringTools.replace(Std.string(str), " !", Lang.NBSP + "!"), " ?", Lang.NBSP + "?"), " :", Lang.NBSP + ":"), " ;", Lang.NBSP + ";"), " / ", Lang.NBSP + "/" + Lang.NBSP);
        var tw2: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> this.root.alpha;
        var var23: (Void -> Float);
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
        var var25: ((Float) -> Void);
        var25 = var24;
        var _tween: Tween = tw2.create_(var23, var25, cast 0, 1.0, null, cast 1500);
        this.f = new h2d.Flow(this.root);
        this.f.set_isVertical(true);
        this.f.set_horizontalAlign(h2d.FlowAlign.Middle);
        var f2: h2d.Flow = this.f;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "levelNameLine", 0, null);
        if (f2 != null) {
            f2.addChild(hSprite);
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
        this.topLine = hSprite;
        var topLineColor: h3d.Vector = this.topLine.color;
        var var103: Null<Float> = 1.0;
        if (var103 == null) {
            var103 = 1.0;
        }
        var var110: Int = Std.int(cast(var103, Float) * 255.0) << 24 | 8593714;
        topLineColor.x = (var110 >> 16 & 255) / 255.0;
        topLineColor.y = (var110 >> 8 & 255) / 255.0;
        topLineColor.z = (var110 & 255) / 255.0;
        topLineColor.w = (var110 >>> 24) / 255.0;
        this.mainText = Assets.makeMedievalText(str1, true, this.f, customFont);
        this.mainText.set_textColor(12070470);
        var n: Int = pr.Game.ME.hero.cells;
        if (isReal) {
            var userUserStats: UserStats = pr.Game.ME.user.userStats;
            userUserStats.cellsLost += n;
            if (n >= 100) {
                Achievements.setAchievement(EAchievement.FEAT_DEATH_LOST_100_CELLS);
            }
        }
        if (n > 0) {
            var msg: String;
            if (n > 1) {
                msg = GetText.inlineL113(Lang.t, "Vous avez perdu ::n:: cellules !", { _n: n });
            } else {
                msg = GetText.inlineL113(Lang.t, "Vous n'avez perdu qu'une cellule.", null);
            }
            this.cellText = Assets.makeMedievalText(msg, null, this.f, customFont);
            this.cellText.set_textColor(11620660);
        }
        var var55: Null<Int> = 0;
        var var151: Null<Float> = cast 0;
        var var153: Null<Float> = cast 1;
        var f3: h2d.Flow = this.f;
        if (var153 == null) {
            var153 = 0.0;
        }
        if (var151 == null) {
            var151 = 0.0;
        }
        if (var55 == null) {
            var55 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "levelNameLine", var55, null);
        if (f3 != null) {
            f3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var151, Float);
        pivot3.centerFactorY = cast(var153, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.botLine = hSprite2;
        var botLineColor: h3d.Vector = this.botLine.color;
        var var171: Null<Float> = 1.0;
        if (var171 == null) {
            var171 = 1.0;
        }
        var var179: Int = Std.int(cast(var171, Float) * 255.0) << 24 | 8593714;
        botLineColor.x = (var179 >> 16 & 255) / 255.0;
        botLineColor.y = (var179 >> 8 & 255) / 255.0;
        botLineColor.z = (var179 & 255) / 255.0;
        botLineColor.w = (var179 >>> 24) / 255.0;
        this.onResize();
    }

    public override function onResize(): Void {
        super.onResize();
        this.f.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        var topLine2: HSprite = this.topLine;
        var pixelScale: Float = this.get_pixelScale();
        topLine2.posChanged = true;
        topLine2.scaleX = pixelScale;
        topLine2.posChanged = true;
        topLine2.scaleY = pixelScale;
        this.mainText.onResize();
        var var29: Int = Std.int(this.get_pixelScale() * 10.0);
        this.f.getProperties(this.mainText).paddingTop = -var29;
        if (this.cellText != null) {
            this.cellText.onResize();
        }
        var botLine2: HSprite = this.botLine;
        var pixelScale2: Float = this.get_pixelScale();
        botLine2.posChanged = true;
        botLine2.scaleX = pixelScale2;
        botLine2.posChanged = true;
        botLine2.scaleY = pixelScale2;
        var botLine3: HSprite = this.botLine;
        botLine3.posChanged = true;
        botLine3.scaleY *= -1.0;
        var f3: h2d.Flow = this.f;
        var f2: h2d.Flow = this.f;
        var var45: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var45 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var45 = hxd.Window.getInstance().get_width();
        }
        f3.set_minWidth(f2.set_maxWidth(var45));
        this.f.reflow();
        var f4: h2d.Flow = this.f;
        var var54: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var54 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var54 = hxd.Window.getInstance().get_height();
        }
        var var63: Float = var54 * 0.25 - this.f.get_outerHeight() * 0.5;
        f4.posChanged = true;
        f4.y = var63;
    }

    public function dispose(): Void {
        var root2: h2d.Layers = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        GameOver.ME = null;
    }
}
