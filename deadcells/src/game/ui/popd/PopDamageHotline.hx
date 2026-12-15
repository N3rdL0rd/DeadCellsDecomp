// This file has been completely decompiled.
package ui.popd;

import shader.HotlineText;
import ui.PopDamage;
import ui.Text;

class PopDamageHotline extends PopDamage {
    public var textLayer: Array<Text>;
    public var jiggle: Float;

    public function new(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }) {
        var text2: Text;
        var shad: HotlineText;
        this.jiggle = 1.0;
        this.textLayer = ([] : Array<Text>);
        super(e, ad, dmgIdx, big, customFont);
        for (i in 0...5) {
            text2 = new Text(null, big, ad.hitResult == HitResult.Critical || ad.dmgType == DamageType.BleedExplosion, null, null, customFont);
            text2.set_textAlign(h2d.Align.Center);
            text2.set_text(Std.string(ad.finalDmg) + (!(1.0 < ad.dmgBonusMul) && !(0.0 < ad.dmgScaledAdd) ? "" : "+"));
            shad = (cast text2.addShader(new HotlineText()) : HotlineText);
            shad.depth__ = i;
            text2.canHaveBackground = false;
            this.textLayer.push(text2);
            this.flow.addChildAt(text2, 0);
        }
        (cast this.text.addShader(new HotlineText()) : HotlineText);
        var text3: Text = this.text;
        text3.posChanged = true;
        text3.x = 0.0;
        var text4: Text = this.text;
        text4.posChanged = true;
        text4.y = 0.0;
        this.flow.set_needReflow(false);
    }

    public static function create(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }): PopDamageHotline {
        if (PopDamage.popDamageCount >= 64) {
            return null;
        }
        return new PopDamageHotline(e, ad, dmgIdx, big, customFont);
    }

    public override function postUpdate(): Void {
        var var11: Text;
        var textX: Float;
        var var29: Float;
        var var17: Float;
        var var35: Text;
        var textY: Float;
        var var47: Float;
        var var52: Float;
        super.postUpdate();
        this.jiggle += 0.15 * this.tmod;
        var textLayerLength: Int = this.textLayer.length;
        for (i in 0...textLayerLength) {
            var11 = this.textLayer[i];
            textX = this.text.x;
            var29 = 0.5 * (i + 1) * Math.sin(this.jiggle);
            var17 = Std.int(this.get_pixelScale() * var29);
            var11.posChanged = true;
            var11.x = textX + var17;
            var35 = this.textLayer[i];
            textY = this.text.y;
            var47 = 0.5 * (i + 1) * Math.sin(this.jiggle);
            var52 = Std.int(this.get_pixelScale() * var47);
            var35.posChanged = true;
            var35.y = textY + var52;
        }
    }
}
