// This file has been completely decompiled.
package ui.hud.map;

import shader.Macros.FowText;
import ui.Text as UiText;
import ui.hud.map.MapFow;

class Text extends UiText {
    public var fow: MapFow;
    public var shader: FowText;

    public function new(p: h2d.Object, fow: MapFow, str: String) {
        super(p, false, null, (null : Null<Float>), null, null);
        super.set_text(str);
        this.fow = fow;
        this.shader = new FowText(fow.getTile().innerTex);
        (cast super.addShader(this.shader) : FowText);
        (cast this.background.addShader(this.shader) : FowText);
    }
}
