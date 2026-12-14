// This file has been completely decompiled.
package tool;

import shader.GlowKey;

class DrawableExtender {
    public static function getOrCreateShader_shader_GlowKey(drawableObject: h2d.Drawable, shaderType: Class<Dynamic>): GlowKey {
        var shader_: GlowKey = (cast drawableObject.getShader(shaderType) : GlowKey);
        if (shader_ == null) {
            var glowKey: GlowKey = new GlowKey(cast null);
            shader_ = glowKey;
            (cast drawableObject.addShader(glowKey) : GlowKey);
        }
        return shader_;
    }
}
