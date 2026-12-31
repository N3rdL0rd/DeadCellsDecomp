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
        this.tw.create_(function(): Dynamic { return this.root.alpha; }, function(_setV: Dynamic): Void { this.root.alpha = cast(_setV, Float); }, cast 0, 1.0, null, cast 1500);
        this.f = new h2d.Flow(this.root);
        this.f.set_isVertical(true);
        this.f.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        var zzSmooth0: Null<Bool> = null;
        var f2: h2d.Flow = this.f;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "levelNameLine", 0);
        if (f2 != null) {
            f2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.topLine = hSprite;
        var topLineColor: h3d.Vector = this.topLine.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 8593714;
        topLineColor.x = (n2 >> 16 & 255) / 255.0;
        topLineColor.y = (n2 >> 8 & 255) / 255.0;
        topLineColor.z = (n2 & 255) / 255.0;
        topLineColor.w = (n2 >>> 24) / 255.0;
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
            var msg: String = (n > 1 ? GetText.inlineL113(Lang.t, "Vous avez perdu ::n:: cellules !", { _n: n }) : GetText.inlineL113(Lang.t, "Vous n'avez perdu qu'une cellule.", null));
            this.cellText = Assets.makeMedievalText(msg, null, this.f, customFont);
            this.cellText.set_textColor(11620660);
        }
        var n3: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = cast 1;
        var zzSmooth1: Null<Bool> = null;
        var f3: h2d.Flow = this.f;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "levelNameLine", n3);
        if (f3 != null) {
            f3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.botLine = hSprite2;
        var botLineColor: h3d.Vector = this.botLine.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var n4: Int = Std.int(cast(value2, Float) * 255.0) << 24 | 8593714;
        botLineColor.x = (n4 >> 16 & 255) / 255.0;
        botLineColor.y = (n4 >> 8 & 255) / 255.0;
        botLineColor.z = (n4 & 255) / 255.0;
        botLineColor.w = (n4 >>> 24) / 255.0;
        this.onResize();
    }

    public override function onResize(): Void {
        super.onResize();
        this.f.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        var s: HSprite = this.topLine;
        var p: Float = this.get_pixelScale();
        s.scaleX = p;
        s.scaleY = p;
        this.mainText.onResize();
        var n: Int = Std.int(this.get_pixelScale() * 10.0);
        this.f.getProperties(this.mainText).paddingTop = -n;
        if (this.cellText != null) {
            this.cellText.onResize();
        }
        s = this.botLine;
        p = this.get_pixelScale();
        s.scaleX = p;
        s.scaleY = p;
        s = this.botLine;
        s.scaleY *= -1.0;
        this.f.set_minWidth(this.f.set_maxWidth((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width() : Int)));
        this.f.reflow();
        var f4: h2d.Flow = this.f;
        var y: Float = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.25 - this.f.get_outerHeight() * 0.5;
        f4.y = y;
    }

    public function dispose(): Void {
        var root: h2d.Layers = this.root;
        if (root != null && root.parent != null) {
            root.parent.removeChild(root);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        GameOver.ME = null;
    }
}
