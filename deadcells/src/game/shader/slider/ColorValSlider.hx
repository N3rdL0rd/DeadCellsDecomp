// This file has been completely decompiled.
package shader.slider;

import shader.slider.ColorSlider;

class ColorValSlider extends ColorSlider {
    static var SRC = {
        @param var currentColor : Vec3;

        function fragment() {
            var hsvColor : Vec3 = vec3(currentColor.x, currentColor.y, distributedPos(input.position.x));
            pixelColor.xyz = hsv2rgb(hsvColor);
        }
    };

    public function new(color: { var h: Float; var l: Float; var s: Float; }, width: Float = 1.0, step: Float = 1.0) {
        super(width, step);
        if (color != null) {
            this.currentColor.x = color.h;
            this.currentColor.y = color.s;
        }
    }

    public function updateColor(color: { var h: Float; var l: Float; var s: Float; }): Void {
        this.currentColor.x = color.h;
        this.currentColor.y = color.s;
    }
}
