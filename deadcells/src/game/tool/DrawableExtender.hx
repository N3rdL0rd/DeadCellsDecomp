// This file has been completely decompiled.
package tool;

import shader.GlowKey;

class DrawableExtender {
    public static function getOrCreateShader_shader_GlowKey<T:GlowKey>(drawableObject: h2d.Drawable, shaderType: Class<T>): T {
        var shader_: T = (cast drawableObject.getShader(shaderType) : T);
        if (shader_ == null) {
            var glowKey: GlowKey = new GlowKey(cast null);
            shader_ = (cast glowKey : T);
            (cast drawableObject.addShader(glowKey) : GlowKey);
        }
        return shader_;
    }
}
