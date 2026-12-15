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
        var var64: Float;
        var var91: String;
        var t: String;
        var var134: CdInst;
        super(e._level.game);
        this.e = e;
        this.level = e._level;
        this.fromX = (e.cx + e.xr) * 24.0;
        if (cast(isTop, Bool)) {
            var64 = (e.cy + e.yr) * 24.0 - e.hei;
        } else {
            var64 = (e.cy + e.yr) * 24.0;
        }
        this.fromY = var64;
        this.isTop = cast(isTop, Bool);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        this.f = new h2d.Flow(this.root);
        this.f.set_isVertical(true);
        this.f.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.f.set_verticalAlign(h2d.FlowAlign.Middle);
        var f2: h2d.Flow = this.f;
        var var5: Int = Std.int(3.0 * this.get_pixelScale());
        var5 = f2.set_verticalSpacing(var5);
        this.distance = 8.0 + Math.random() * 4.0;
        this.offY = 40.0;
        this.text = new Text(this.f, true, null);
        var text2: Text = this.text;
        if (cast(isTop, Bool)) {
            var langT: GetText = Lang.t;
            var5 = Std.int(cast 5);
            var91 = GetText.inlineL113(langT, "Bonus +::num:: points !", { _num: var5 });
        } else {
            if (cast(v, Int) <= 1) {
                var91 = GetText.inlineL113(Lang.t, "::n:: pt", { _n: v });
            } else {
                var91 = GetText.inlineL113(Lang.t, "::n:: pts", { _n: v });
            }
        }
        text2.set_text(var91);
        this.text.set_textColor((cast(isTop, Bool) ? 11459583 : 8770815));
        if (!cast(isTop, Bool) && cast(stepExtra, Int) > 0) {
            if (stepExtra == null) {
                t = "dailyRunBonus20";
            } else {
                var5 = cast(stepExtra, Int);
                t = switch (var5) {
                    case 1: "dailyRunBonus5";
                    case 2: "dailyRunBonus10";
                    case 3: "dailyRunBonus15";
                    case 4: "dailyRunBonus20";
                    default: "dailyRunBonus20";
                }
            }
            var hSprite: HSprite = new HSprite(Assets.gameElements, t, 0, null);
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
            this.hs = hSprite;
            var hs2: HSprite = this.hs;
            var pixelScale: Float = this.get_pixelScale();
            hs2.posChanged = true;
            hs2.scaleX = pixelScale;
            hs2.posChanged = true;
            hs2.scaleY = pixelScale;
            this.f.addChild(this.hs);
        }
        var cd2: Cooldown = this.cd;
        var var122: Float = Math.ffloor((cast(isTop, Bool) ? 2.0 : 1.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var var46: CdInst = cd2._getCdObject(8388608);
        if (var46 == null || !(var122 < var46.frames) || !false) {
            if (var122 <= 0.0) {
                if (var46 != null) {
                    cd2.cdList.remove(var46);
                    var46.frames = 0.0;
                    var46.cb = null;
                    cd2.fastCheck.remove(var46.k);
                }
            } else {
                cd2.fastCheck.set(8388608, true);
                if (var46 != null) {
                    var46.frames = var122;
                } else {
                    cd2.cdList.push(new CdInst(8388608, var122));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var122 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var134 = cd2._getCdObject(8388608);
                    if (var134 == null) {
                        throw 'cannot bind onComplete(${8388608}): cooldown ${8388608} isn\'t running';
                    }
                    var134.cb = null;
                }
            }
        }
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
            hs2.posChanged = true;
            hs2.scaleX = pixelScale;
            hs2.posChanged = true;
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
        var var24: Int = Std.int(-this.f.get_innerWidth() * 0.5);
        f2.posChanged = true;
        f2.x = var24;
        if (this.isTop) {
            var f3: h2d.Flow = this.f;
            var var37: Int = Std.int(-this.offY * this.get_pixelScale() - this.f.get_outerHeight());
            f3.posChanged = true;
            f3.y = var37;
            var root2: h2d.Layers = this.root;
            var globalUiX: Float = this.e.get_globalUiX();
            root2.posChanged = true;
            root2.x = globalUiX;
            var root3: h2d.Layers = this.root;
            var var49: Float = this.e.get_globalUiY() - 84.0 * this.get_pixelScale();
            root3.posChanged = true;
            root3.y = var49;
        } else {
            var f4: h2d.Flow = this.f;
            var var56: Int = Std.int(this.offY * this.get_pixelScale());
            f4.posChanged = true;
            f4.y = var56;
            var root4: h2d.Layers = this.root;
            var toGlobalX2: Float = this.level.toGlobalX(this.fromX);
            root4.posChanged = true;
            root4.x = toGlobalX2;
            var root5: h2d.Layers = this.root;
            var var71: Float = this.level.toGlobalY(this.fromY) + this.distance * this.get_pixelScale();
            root5.posChanged = true;
            root5.y = var71;
        }
        if (!this.cd.fastCheck.exists(8388608)) {
            var f5: h2d.Flow = this.f;
            var alpha2: Float = f5.alpha;
            var var82: Float = (0.0 - this.f.alpha) * 0.075;
            f5.alpha = alpha2 + var82 * this.tmod;
            if (this.f.alpha <= 0.03) {
                this.destroyed = true;
            }
        } else {
            this.offY *= Math.pow(0.8, this.tmod);
        }
    }
}
