// This file has been completely decompiled.
package ui.popd;

import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.ColorLerpText;
import ui.PopDamage;

class PopDamageSts extends PopDamage {
    public var dy: Float;
    public var dx: Float;
    public var dyFallOffSpeed: Float;

    public function new(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }) {
        this.dyFallOffSpeed = 0.18;
        this.dx = 0.0;
        this.dy = 0.0;
        super(e, ad, dmgIdx, big, customFont);
        var lerpC:ColorLerpText = (cast this.text.addShader(new ColorLerpText(big ? 16711680 : this.text.textColor, 16777215, null)) : ColorLerpText);
        e._level.tw.createMs(lerpC.lerpPos, 0>1.0, 400.0);
        this.dy = 2.9 + Math.random() * 0.6000000000000001;
        var dirSourceToTarget:Int = ad.dirSourceToTarget();
        this.dx = dirSourceToTarget * (1.1 + Math.random() * 1.1);
    }

    public static function create(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }): PopDamageSts {
        if (PopDamage.popDamageCount >= 64) {
            return null;
        }
        return new PopDamageSts(e, ad, dmgIdx, big, customFont);
    }

    public override function doMovement(e: Entity, ad: tool.atk.AttackData): Void {
        var tw2: Tweenie = this.tw;
        var dirSourceToTarget: Int = ad.dirSourceToTarget();
        var rand: Float = 35 + Std.random(16);
        var n: Int = dirSourceToTarget * Std.int(this.get_pixelScale() * rand);
        var random: Int = Std.random(5);
        var randSign: Int = Std.random(2) * 2 - 1;
        var drift: Float = random * randSign;
        var scaledDrift = this.get_pixelScale() * drift;
        tw2.createMs(this.flow.x, n + Std.int(scaledDrift), TType.TEaseOut, 120);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.dy -= this.dyFallOffSpeed * this.tmod;
        var flow2: h2d.Flow = this.flow;
        var x: Float = flow2.x + Std.int(this.dx * this.get_pixelScale()) * this.tmod;
        flow2.x = x;
        var flow3: h2d.Flow = this.flow;
        var y: Float = flow3.y - Std.int(this.dy * this.get_pixelScale()) * this.tmod;
        flow3.y = y;
    }
}
