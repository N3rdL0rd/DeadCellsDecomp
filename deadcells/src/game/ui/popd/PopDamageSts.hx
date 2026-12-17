// This file has been completely decompiled.
package ui.popd;

import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.ColorLerpText;
import ui.PopDamage;
import ui.Text;

class PopDamageSts extends PopDamage {
    public var dy: Float;
    public var dx: Float;
    public var dyFallOffSpeed: Float;

    public function new(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }) {
        var var9: Int;
        var var23: (Void -> Float);
        var var25: ((Float) -> Void);
        this.dyFallOffSpeed = 0.18;
        this.dx = 0.0;
        this.dy = 0.0;
        super(e, ad, dmgIdx, big, customFont);
        var text2: Text = this.text;
        if (big) {
            var9 = 16711680;
        } else {
            var9 = this.text.textColor;
        }
        var lerpC: ColorLerpText = (cast text2.addShader(new ColorLerpText(var9, 16777215, null)) : ColorLerpText);
        var tw2: Tweenie = e._level.tw;
        var var22: (Void -> Dynamic) = () -> lerpC.lerpPos__;
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> lerpC.lerpPos__ = cast(_setV, Float);
        var25 = var24;
        var _tween: Tween = tw2.create_(var23, var25, cast 0, 1.0, null, 400.0);
        this.dy = 2.9 + Math.random() * 0.6000000000000001;
        var dirSourceToTarget2: Int = ad.dirSourceToTarget();
        var var45: Float = Math.random() * 1.1;
        this.dx = dirSourceToTarget2 * (1.1 + var45);
    }

    public static function create(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }): PopDamageSts {
        if (PopDamage.popDamageCount >= 64) {
            return null;
        }
        return new PopDamageSts(e, ad, dmgIdx, big, customFont);
    }

    public override function doMovement(e: Entity, ad: tool.atk.AttackData): Void {
        var tw2: Tweenie = this.tw;
        var dirSourceToTarget2: Int = ad.dirSourceToTarget();
        var var8: Float = 35 + Std.random(16);
        var var29: Int = dirSourceToTarget2 * Std.int(this.get_pixelScale() * var8);
        var random2: Int = Std.random(5);
        var var35: Int = Std.random(2) * 2 - 1;
        var drift: Float = random2 * var35;
        var scaledDrift = this.get_pixelScale() * drift;
        tw2.create_(function(): Dynamic { return this.flow.x; }, function(value: Dynamic): Void {
            var flow = this.flow;
            flow.posChanged = true;
            flow.x = cast(value, Float);
        }, null, var29 + Std.int(scaledDrift), TType.TEaseOut, (120 : Float));
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.dy -= this.dyFallOffSpeed * this.tmod;
        var flow2: h2d.Flow = this.flow;
        var var7: Float = flow2.x + Std.int(this.dx * this.get_pixelScale()) * this.tmod;
        flow2.posChanged = true;
        flow2.x = var7;
        var flow3: h2d.Flow = this.flow;
        var var29: Float = flow3.y - Std.int(this.dy * this.get_pixelScale()) * this.tmod;
        flow3.posChanged = true;
        flow3.y = var29;
    }
}
