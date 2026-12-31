// This file has been completely decompiled.
package ui;

import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.Process;
import ui.Text;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class ScoreTip extends Process {
    public var f: h2d.Flow;
    public var hs: HSprite;
    public var text: Text;
    public var e: Entity;
    public var level: pr.Level;
    public var offY: Float;
    public var distance: Float;
    public var isTop: Bool;
    public var fromX: Float;
    public var fromY: Float;

    public function new(e: Entity, v: Null<Int> = 0, stepExtra: Null<Int> = 0, isTop: Null<Bool> = false) {
        super(e._level.game);
        this.e = e;
        this.level = e._level;
        this.fromX = (e.cx + e.xr) * 24.0;
        this.fromY = cast(isTop, Bool) ? (e.cy + e.yr) * 24.0 - e.hei : (e.cy + e.yr) * 24.0;
        this.isTop = cast(isTop, Bool);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        this.f = new h2d.Flow(this.root);
        this.f.set_isVertical(true);
        this.f.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.f.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.f.set_verticalSpacing(Std.int(3.0 * this.get_pixelScale()));
        this.distance = 8.0 + Math.random() * 4.0;
        this.offY = 40.0;
        this.text = new Text(this.f, true);
        this.text.set_text(cast(isTop, Bool) ? GetText.inlineL113(Lang.t, "Bonus +::num:: points !", { _num: Std.int(cast 5) }) : (cast(v, Int) <= 1 ? GetText.inlineL113(Lang.t, "::n:: pt", { _n: v }) : GetText.inlineL113(Lang.t, "::n:: pts", { _n: v })));
        this.text.set_textColor(cast(isTop, Bool) ? 11459583 : 8770815);
        if (!cast(isTop, Bool) && cast(stepExtra, Int) > 0) {
            var t: String;
            if (stepExtra == null) {
                t = "dailyRunBonus20";
            } else {
                t = switch (cast(stepExtra, Int)) {
                    case 1: "dailyRunBonus5";
                    case 2: "dailyRunBonus10";
                    case 3: "dailyRunBonus15";
                    case 4: "dailyRunBonus20";
                    default: "dailyRunBonus20";
                };
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, t, 0);
            var zzParent: h2d.Object = null;
            if (zzParent != null) {
                zzParent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            var zzSmooth: Null<Bool> = null;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            this.hs = hSprite;
            var hs2: HSprite = this.hs;
            var pixelScale: Float = this.get_pixelScale();
            hs2.scaleX = pixelScale;
            hs2.scaleY = pixelScale;
            this.f.addChild(this.hs);
        }
        this.cd._setCd(8388608, (cast(isTop, Bool) ? 2.0 : 1.0) * this.cd.baseFps, false, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.f.removeChildren();
        this.f = null;
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.hs != null) {
            var hs2: HSprite = this.hs;
            var pixelScale: Float = this.get_pixelScale();
            hs2.scaleX = pixelScale;
            hs2.scaleY = pixelScale;
        }
        if (this.text != null) {
            this.text.onResize();
        }
        this.f.set_verticalSpacing(Std.int(3.0 * this.get_pixelScale()));
        this.f.set_needReflow(true);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.root.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        var f2: h2d.Flow = this.f;
        var x: Int = Std.int(-this.f.get_innerWidth() * 0.5);
        f2.x = x;
        if (this.isTop) {
            var f3: h2d.Flow = this.f;
            var y: Int = Std.int(-this.offY * this.get_pixelScale() - this.f.get_outerHeight());
            f3.y = y;
            var root2: h2d.Layers = this.root;
            var globalUiX: Float = this.e.get_globalUiX();
            root2.x = globalUiX;
            var root3: h2d.Layers = this.root;
            var y2: Float = this.e.get_globalUiY() - 84.0 * this.get_pixelScale();
            root3.y = y2;
        } else {
            var f4: h2d.Flow = this.f;
            var y3: Int = Std.int(this.offY * this.get_pixelScale());
            f4.y = y3;
            var root4: h2d.Layers = this.root;
            var toGlobalX2: Float = this.level.toGlobalX(this.fromX);
            root4.x = toGlobalX2;
            var root5: h2d.Layers = this.root;
            var y4: Float = this.level.toGlobalY(this.fromY) + this.distance * this.get_pixelScale();
            root5.y = y4;
        }
        if (!this.cd.fastCheck.exists(8388608)) {
            var f5: h2d.Flow = this.f;
            var alpha: Float = f5.alpha;
            var value: Float = (0.0 - this.f.alpha) * 0.075;
            f5.alpha = alpha + value * this.tmod;
            if (this.f.alpha <= 0.03) {
                this.destroyed = true;
            }
        } else {
            this.offY *= Math.pow(0.8, this.tmod);
        }
    }
}
