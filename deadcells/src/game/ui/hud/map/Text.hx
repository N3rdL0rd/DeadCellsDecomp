// This file has been completely decompiled.
package ui.hud.map;

import shader.Macros.FowText;
import ui.Text as Pkg_ui_Text;
import ui.hud.map.MapFow;

class Text extends Pkg_ui_Text {
    public var fow: MapFow;
    public var shader: FowText;

    public function new(p: h2d.Object<Dynamic>, fow: MapFow, str: String) {
        super(p, false, null, (null : Null<Float>), null, null);
        super.set_text(str);
        this.fow = fow;
        this.shader = new FowText(fow.getTile().innerTex);
        (cast super.addShader(this.shader) : FowText);
        (cast this.background.addShader(this.shader) : FowText);
    }
}
