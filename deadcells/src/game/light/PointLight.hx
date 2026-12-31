// This file has been completely decompiled.
package light;

import light.Light;
import light.Visibility;
import shader.PointLight as Pkg_shader_PointLight;

class PointLight extends Light {
    public static var nupdated: Int;
    public static var nvisible: Int;

    public var shader: Pkg_shader_PointLight;
    public var range: Float;
    public var ignoredByHero: Bool;
    public var visibilityGroup: Int;
    public var needUpdate: Bool;
    public var maxRange: Float;
    public var lastPos: h2d.col.Point;

    public function new(p: h2d.Object) {
        this.ignoredByHero = false;
        super(p);
        this.shader = new Pkg_shader_PointLight();
        (cast this.volume.addShader(this.shader) : Pkg_shader_PointLight);
        this.maxRange = this.set_range(96.0);
        this.lastPos = new h2d.col.Point();
        this.needUpdate = true;
        this.visibilityGroup = -1;
    }

    public function set_range(v: Float): Float {
        if (this.maxRange < v) {
            this.needUpdate = true;
            this.maxRange = v;
        }
        this.range = v;
        return v;
    }

    public override function setColor(c: Int): Void {
        this.needUpdate = true;
        super.setColor(c);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        if (this.culled || this.lightedLayers == null) {
            return;
        }
        PointLight.nvisible++;
        this.shader.depth = this.depth;
        this.shader.range = this.range;
        var lastPosX: Float = this.lastPos.x;
        if (lastPosX != this.x || this.lastPos.y != this.y) {
            this.needUpdate = true;
            var lastPos2: h2d.col.Point = this.lastPos;
            lastPos2.x = this.x;
            lastPos2.y = this.y;
        }
        var visibility: Visibility = this.lightedLayers.lightVisibility;
        var needUpdate: Bool = this.needUpdate;
        if (!needUpdate) {
            for (w in visibility.dynamicWalls) {
                if (w.changed && this.visibilityGroup & w.mask != 0) {
                    var lastPos3: h2d.col.Point;
                    lastPos3 = this.lastPos;
                    var value: Float;
                    value = lastPos3.x - w.x;
                    var value2: Float;
                    value2 = lastPos3.y - w.y;
                    var value3: Float;
                    value3 = value * w.dx + value2 * w.dy;
                    var value4: Float;
                    if (value3 < 0.0) {
                        value4 = value * value + value2 * value2;
                    } else {
                        if (w.lenSq < value3) {
                            var value5: Float;
                            value5 = lastPos3.x - (w.x + w.dx);
                            var value6: Float;
                            value6 = lastPos3.y - (w.y + w.dy);
                            value4 = value5 * value5 + value6 * value6;
                        } else {
                            var value7: Float;
                            value7 = value3 * w.invLenSq;
                            var value8: Float;
                            value8 = w.x + value7 * w.dx - lastPos3.x;
                            var value9: Float;
                            value9 = w.y + value7 * w.dy - lastPos3.y;
                            value4 = value8 * value8 + value9 * value9;
                        }
                    }
                    if (this.range * this.range < value4) {
                        continue;
                    }
                    this.needUpdate = true;
                    break;
                }
            }
        }
        if (!this.needUpdate) {
            return;
        }
        PointLight.nupdated++;
        this.volume.col = this.color;
        visibility.drawPolygon(this.volume, this.x, this.y, this.range, false, this.visibilityGroup);
        this.needUpdate = false;
    }

    public override function cull(ctx: h2d.RenderContext): Bool {
        if (this.visible) {
            var minX: Float = -this.range * this.matA + -this.range * this.matC + this.absX;
            var minY: Float = -this.range * this.matB + -this.range * this.matD + this.absY;
            var maxX: Float = this.range * this.matA + this.range * this.matC + this.absX;
            var maxY: Float = this.range * this.matB + this.range * this.matD + this.absY;
            return maxX < 0.0 || maxY < 0.0 || ctx.scene.width < minX || minY > ctx.scene.height;
        }
        return true;
    }
}
