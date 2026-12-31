// This file has been completely decompiled.
package ui.popd;

import shader.HotlineText;
import ui.PopDamage;
import ui.Text;

class PopDamageHotline extends PopDamage {
    public var textLayer: Array<Text>;
    public var jiggle: Float;

    public function new(e: Entity, ad: tool.atk.AttackData, dmgIdx: Int, big: Bool = false, customFont: { var chars: String; var font: String; }) {
        this.jiggle = 1.0;
        this.textLayer = ([] : Array<Text>);
        super(e, ad, dmgIdx, big, customFont);
        for (i in 0...5) {
            var text2: Text;
            text2 = new Text(null, big, ad.hitResult == HitResult.Critical || ad.dmgType == DamageType.BleedExplosion, (null : Null<Float>), null, customFont);
            text2.set_textAlign(h2d.Text.Align.Center);
            text2.set_text(Std.string(ad.finalDmg) + (!(1.0 < ad.dmgBonusMul) && !(0.0 < ad.dmgScaledAdd) ? "" : "+"));
            var shad: HotlineText;
            shad = (cast text2.addShader(new HotlineText()) : HotlineText);
            shad.depth = i;
            text2.canHaveBackground = false;
            this.textLayer.push(text2);
            this.flow.addChildAt(text2, 0);
        }
        (cast this.text.addShader(new HotlineText()) : HotlineText);
        var text3: Text = this.text;
        text3.x = 0.0;
        var text4: Text = this.text;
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
        super.postUpdate();
        this.jiggle += 0.15 * this.tmod;
        var textLayerLength: Int = this.textLayer.length;
        for (i in 0...textLayerLength) {
            var textLayer: Text;
            textLayer = this.textLayer[i];
            var textX: Float;
            textX = this.text.x;
            var value: Float;
            value = 0.5 * (i + 1) * Math.sin(this.jiggle);
            var value2: Float;
            value2 = Std.int(this.get_pixelScale() * value);
            textLayer.x = textX + value2;
            var textLayer2: Text;
            textLayer2 = this.textLayer[i];
            var textY: Float;
            textY = this.text.y;
            var value3: Float;
            value3 = 0.5 * (i + 1) * Math.sin(this.jiggle);
            var value4: Float;
            value4 = Std.int(this.get_pixelScale() * value3);
            textLayer2.y = textY + value4;
        }
    }
}
