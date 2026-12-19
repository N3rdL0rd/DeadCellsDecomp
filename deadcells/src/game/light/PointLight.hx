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

    public function new(p: h2d.Object<Dynamic>) {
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
        this.shader.depth__ = this.depth;
        this.shader.range__ = this.range;
        var lastPosX: Float = this.lastPos.x;
        if (lastPosX != this.x || this.lastPos.y != this.y) {
            this.needUpdate = true;
            var lastPos2: h2d.col.Point = this.lastPos;
            lastPos2.x = this.x;
            lastPos2.y = this.y;
        }
        var visibility: Visibility = this.lightedLayers.lightVisibility;
        var needUpdate2: Bool = this.needUpdate;
        if (!needUpdate2) {
            for (w in visibility.dynamicWalls) {
                if (w.changed && this.visibilityGroup & w.mask != 0) {
                    var lastPos3: h2d.col.Point;
                    lastPos3 = this.lastPos;
                    var var49: Float;
                    var49 = lastPos3.x - w.x;
                    var var51: Float;
                    var51 = lastPos3.y - w.y;
                    var var54: Float;
                    var54 = var49 * w.dx + var51 * w.dy;
                    var var58: Float;
                    if (var54 < 0.0) {
                        var58 = var49 * var49 + var51 * var51;
                    } else {
                        if (w.lenSq < var54) {
                            var var63: Float;
                            var63 = lastPos3.x - (w.x + w.dx);
                            var var67: Float;
                            var67 = lastPos3.y - (w.y + w.dy);
                            var58 = var63 * var63 + var67 * var67;
                        } else {
                            var var72: Float;
                            var72 = var54 * w.invLenSq;
                            var var78: Float;
                            var78 = w.x + var72 * w.dx - lastPos3.x;
                            var var83: Float;
                            var83 = w.y + var72 * w.dy - lastPos3.y;
                            var58 = var78 * var78 + var83 * var83;
                        }
                    }
                    if (this.range * this.range < var58) {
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
