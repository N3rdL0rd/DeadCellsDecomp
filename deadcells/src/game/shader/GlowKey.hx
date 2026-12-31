// This file has been completely decompiled.
package shader;

class GlowKey extends hxsl.Shader {
    public static var DEFAULT_KEY: Int = -65281;
    public static var MAX_COUNT: Int = 4;
    static var SRC = {
        @const @param var animated : Bool;
        @global var time : Float;
        @param var colorsCount : Int;
        @param var colorKeys : Array<Vec4,4>;
        @param var innerColors : Array<Vec4,4>;
        @param var outerColors : Array<Vec4,4>;
        @param var power : Array<Vec4,4>;
        @param var animationMap : Sampler2D;
        @param var animationParams : Array<Vec4,4>;
        @param var glowColorFactor : Float;
        var pixelColor : Vec4;
        var glowColor : Vec3;
        var absolutePosition : Vec4;
        var selfIllu : Float;

        function fragment() {
            for( i in 0 ... colorsCount ) {
                var cdiff : Vec3 = pixelColor.xyz - colorKeys[i].xyz;
                var glowFactor : Float = if( (vec2(dot(cdiff, cdiff)) < vec2(0.001)).x * pixelColor.w > 0.0 ) 1.0 else 0.0;
                glowFactor *= glowColorFactor;
                var intensity : Float = 1.0;
                if( animated ) {
                    var uv : Vec2 = absolutePosition.xy * animationParams[i].xy;
                    uv += vec2(-0.25, 1.0) * time * animationParams[i].z;
                    intensity = animationMap.get(uv).x;
                    intensity *= intensity * intensity;
                    intensity = mix(1.0, intensity, animationParams[i].w);
                }
                var realIntensity : Float = saturate(intensity * power[i].x);
                selfIllu = max(selfIllu, glowFactor * realIntensity);
                pixelColor.xyz = mix(pixelColor.xyz, innerColors[i].xyz, glowFactor);
                glowColor = mix(glowColor, outerColors[i].xyz * realIntensity, glowFactor);
            }
        }
    };

    public function new(glowDatas: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>) {
        super();
        this.glowColorFactor = 1.0;
        this.setGlowDatas(glowDatas);
        this.priority = 29;
    }

    public function getGlowData(index: Int): { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } {
        if (index >= this.colorsCount) {
            tool.log.LogUtils.logError('Out of bounds index $index for glow shader with colors count ${this.colorsCount}', cast { fileName: "src/shader/GlowKey.hx", lineNumber: 73, className: "shader.GlowKey", methodName: "getGlowData" });
            return cast { inner: 0 };
        }
        var colorKey: h3d.Vector = this.colorKeys[index];
        var w2: Float = colorKey.w;
        var w2_2: Float;
        if (w2 < 0.0) {
            w2_2 = 0.0;
        } else {
            if (w2 > 1.0) {
                w2_2 = 1.0;
            } else {
                w2_2 = w2;
            }
        }
        var n: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2: Float = colorKey.x;
        var x2_2: Float;
        if (x2 < 0.0) {
            x2_2 = 0.0;
        } else {
            if (x2 > 1.0) {
                x2_2 = 1.0;
            } else {
                x2_2 = x2;
            }
        }
        var n2: Int = n | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2: Float = colorKey.y;
        var y2_2: Float;
        if (y2 < 0.0) {
            y2_2 = 0.0;
        } else {
            if (y2 > 1.0) {
                y2_2 = 1.0;
            } else {
                y2_2 = y2;
            }
        }
        var n3: Int = n2 | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2: Float = colorKey.z;
        var z2_2: Float;
        if (z2 < 0.0) {
            z2_2 = 0.0;
        } else {
            if (z2 > 1.0) {
                z2_2 = 1.0;
            } else {
                z2_2 = z2;
            }
        }
        var n4: Null<Int> = -16777216 ^ (n3 | Std.int(z2_2 * 255.0 + 0.499));
        var innerColor: h3d.Vector = this.innerColors[index];
        var w3: Float = innerColor.w;
        var w3_2: Float;
        if (w3 < 0.0) {
            w3_2 = 0.0;
        } else {
            if (w3 > 1.0) {
                w3_2 = 1.0;
            } else {
                w3_2 = w3;
            }
        }
        var n5: Int = Std.int(w3_2 * 255.0 + 0.499) << 24;
        var x3: Float = innerColor.x;
        var x3_2: Float;
        if (x3 < 0.0) {
            x3_2 = 0.0;
        } else {
            if (x3 > 1.0) {
                x3_2 = 1.0;
            } else {
                x3_2 = x3;
            }
        }
        var n6: Int = n5 | Std.int(x3_2 * 255.0 + 0.499) << 16;
        var y3: Float = innerColor.y;
        var y3_2: Float;
        if (y3 < 0.0) {
            y3_2 = 0.0;
        } else {
            if (y3 > 1.0) {
                y3_2 = 1.0;
            } else {
                y3_2 = y3;
            }
        }
        var n7: Int = n6 | Std.int(y3_2 * 255.0 + 0.499) << 8;
        var z3: Float = innerColor.z;
        var z3_2: Float;
        if (z3 < 0.0) {
            z3_2 = 0.0;
        } else {
            if (z3 > 1.0) {
                z3_2 = 1.0;
            } else {
                z3_2 = z3;
            }
        }
        var n8: Int = -16777216 ^ (n7 | Std.int(z3_2 * 255.0 + 0.499));
        var outerColor: h3d.Vector = this.outerColors[index];
        var w4: Float = outerColor.w;
        var w4_2: Float;
        if (w4 < 0.0) {
            w4_2 = 0.0;
        } else {
            if (w4 > 1.0) {
                w4_2 = 1.0;
            } else {
                w4_2 = w4;
            }
        }
        var n9: Int = Std.int(w4_2 * 255.0 + 0.499) << 24;
        var x4: Float = outerColor.x;
        var x4_2: Float;
        if (x4 < 0.0) {
            x4_2 = 0.0;
        } else {
            if (x4 > 1.0) {
                x4_2 = 1.0;
            } else {
                x4_2 = x4;
            }
        }
        var n10: Int = n9 | Std.int(x4_2 * 255.0 + 0.499) << 16;
        var y4: Float = outerColor.y;
        var y4_2: Float;
        if (y4 < 0.0) {
            y4_2 = 0.0;
        } else {
            if (y4 > 1.0) {
                y4_2 = 1.0;
            } else {
                y4_2 = y4;
            }
        }
        var n11: Int = n10 | Std.int(y4_2 * 255.0 + 0.499) << 8;
        var z4: Float = outerColor.z;
        var z4_2: Float;
        if (z4 < 0.0) {
            z4_2 = 0.0;
        } else {
            if (z4 > 1.0) {
                z4_2 = 1.0;
            } else {
                z4_2 = z4;
            }
        }
        var result: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = { key: n4, inner: n8, outer: -16777216 ^ (n11 | Std.int(z4_2 * 255.0 + 0.499)), power: this.power[index].x };
        if (this.animationParams[index].w > 0.0) {
            result.animationTextureMask = this.animationMap;
            result.animationSpeed = this.animationParams[index].z;
            result.animationIntensity = this.animationParams[index].w;
            result.animationScale = new h3d.Vector(this.animationParams[index].x, this.animationParams[index].y);
        }
        return result;
    }

    public function getGlowDatas(): Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> {
        var glowDatas: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        for (i in 0...this.colorsCount) {
            var kv: h3d.Vector = this.colorKeys[i];
            var kw: Float = kv.w;
            var kwMin: Float = 0.0;
            var kwMax: Float = 1.0;
            var ka: Int = Std.int((kw < kwMin ? kwMin : (kw > kwMax ? kwMax : kw)) * 255.0 + 0.499) << 24;
            var kx: Float = kv.x;
            var kxMin: Float = 0.0;
            var kxMax: Float = 1.0;
            var kb: Int = ka | Std.int((kx < kxMin ? kxMin : (kx > kxMax ? kxMax : kx)) * 255.0 + 0.499) << 16;
            var ky: Float = kv.y;
            var kyMin: Float = 0.0;
            var kyMax: Float = 1.0;
            var kc: Int = kb | Std.int((ky < kyMin ? kyMin : (ky > kyMax ? kyMax : ky)) * 255.0 + 0.499) << 8;
            var kz: Float = kv.z;
            var kzMin: Float = 0.0;
            var kzMax: Float = 1.0;
            var kd: Float = (kz < kzMin ? kzMin : (kz > kzMax ? kzMax : kz)) * 255.0 + 0.499;
            var key: Null<Int> = -16777216 ^ (kc | Std.int(kd));
            var nv: h3d.Vector = this.innerColors[i];
            var nw: Float = nv.w;
            var nwMin: Float = 0.0;
            var nwMax: Float = 1.0;
            var na: Int = Std.int((nw < nwMin ? nwMin : (nw > nwMax ? nwMax : nw)) * 255.0 + 0.499) << 24;
            var nx: Float = nv.x;
            var nxMin: Float = 0.0;
            var nxMax: Float = 1.0;
            var nb: Int = na | Std.int((nx < nxMin ? nxMin : (nx > nxMax ? nxMax : nx)) * 255.0 + 0.499) << 16;
            var ny: Float = nv.y;
            var nyMin: Float = 0.0;
            var nyMax: Float = 1.0;
            var nc: Int = nb | Std.int((ny < nyMin ? nyMin : (ny > nyMax ? nyMax : ny)) * 255.0 + 0.499) << 8;
            var nz: Float = nv.z;
            var nzMin: Float = 0.0;
            var nzMax: Float = 1.0;
            var nd: Float = (nz < nzMin ? nzMin : (nz > nzMax ? nzMax : nz)) * 255.0 + 0.499;
            var inner: Int = -16777216 ^ (nc | Std.int(nd));
            var ov: h3d.Vector = this.outerColors[i];
            var ow: Float = ov.w;
            var owMin: Float = 0.0;
            var owMax: Float = 1.0;
            var oa: Int = Std.int((ow < owMin ? owMin : (ow > owMax ? owMax : ow)) * 255.0 + 0.499) << 24;
            var ox: Float = ov.x;
            var oxMin: Float = 0.0;
            var oxMax: Float = 1.0;
            var ob: Int = oa | Std.int((ox < oxMin ? oxMin : (ox > oxMax ? oxMax : ox)) * 255.0 + 0.499) << 16;
            var oy: Float = ov.y;
            var oyMin: Float = 0.0;
            var oyMax: Float = 1.0;
            var oc: Int = ob | Std.int((oy < oyMin ? oyMin : (oy > oyMax ? oyMax : oy)) * 255.0 + 0.499) << 8;
            var oz: Float = ov.z;
            var ozMin: Float = 0.0;
            var ozMax: Float = 1.0;
            var od: Float = (oz < ozMin ? ozMin : (oz > ozMax ? ozMax : oz)) * 255.0 + 0.499;
            var data = { key: key, inner: inner, outer: ((-16777216 ^ (oc | Std.int(od))) : Null<Int>), power: (this.power[i].x : Null<Float>) };
            var data2: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = data;
            if (this.animationParams[i].w > 0.0) {
                data2.animationTextureMask = this.animationMap;
                data2.animationSpeed = this.animationParams[i].z;
                data2.animationIntensity = this.animationParams[i].w;
                data2.animationScale = new h3d.Vector(this.animationParams[i].x, this.animationParams[i].y);
            }
            glowDatas.push(data2);
        }
        return glowDatas;
    }

    public function setGlowData(index: Int, glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }): Void {
        this.applyGlowData(index, glowData);
    }

    public function setGlowDatas(glowDatas: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>): Void {
        if (glowDatas == null) {
            this.colorsCount = 0;
            return;
        }
        if (glowDatas.length > GlowKey.MAX_COUNT) {
            tool.log.LogUtils.logError("Trying to set too many colors data. Keeping only the " + GlowKey.MAX_COUNT + " first.", cast { fileName: "src/shader/GlowKey.hx", lineNumber: 101, className: "shader.GlowKey", methodName: "setGlowDatas" });
            var slice: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = glowDatas.slice(0, GlowKey.MAX_COUNT);
            glowDatas = slice;
        }
        this.colorsCount = glowDatas.length;
        this.animated = false;
        for (i in 0...this.colorsCount) {
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; };
            glowData = glowDatas[i];
            this.applyGlowData(i, glowData);
        }
    }

    public function applyGlowData(i: Int, glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }): Void {
        var flag: Bool = glowData.key == null;
        if (flag) {
            glowData.key = GlowKey.DEFAULT_KEY;
        }
        var flag2: Bool = glowData.outer == null;
        if (flag2) {
            glowData.outer = glowData.inner;
        }
        if (glowData.power == null) {
            glowData.power = 1.0;
        }
        if (glowData.animationTextureMask != null) {
            glowData.animationTextureMask.set_wrap(h3d.mat.Data.Wrap.Repeat);
            if (glowData.animationScale == null) {
                glowData.animationScale = new h3d.Vector(3.0 / glowData.animationTextureMask.width, 3.0 / glowData.animationTextureMask.height);
            }
        }
        if (glowData.animationSpeed == null) {
            glowData.animationSpeed = 0.15;
        }
        if (glowData.animationIntensity == null) {
            glowData.animationIntensity = 1.0;
        }
        var glowDataKey: Int = cast(glowData.key, Int);
        glowData.key = -16777216 | glowDataKey;
        var glowDataInner: Int = glowData.inner;
        glowData.inner = -16777216 | glowDataInner;
        var glowDataOuter: Int = cast(glowData.outer, Int);
        glowData.outer = -16777216 | glowDataOuter;
        var keyColor: Int = cast(glowData.key, Int);
        var keyScale: Float = 0.00392156862745098;
        this.colorKeys[i] = new h3d.Vector((keyColor >> 16 & 255) * keyScale, (keyColor >> 8 & 255) * keyScale, (keyColor & 255) * keyScale, (keyColor >>> 24) * keyScale);
        var innerColor: Int = glowData.inner;
        var innerScale: Float = 0.00392156862745098;
        this.innerColors[i] = new h3d.Vector((innerColor >> 16 & 255) * innerScale, (innerColor >> 8 & 255) * innerScale, (innerColor & 255) * innerScale, (innerColor >>> 24) * innerScale);
        var outerColor: Int = cast(glowData.outer, Int);
        var outerScale: Float = 0.00392156862745098;
        this.outerColors[i] = new h3d.Vector((outerColor >> 16 & 255) * outerScale, (outerColor >> 8 & 255) * outerScale, (outerColor & 255) * outerScale, (outerColor >>> 24) * outerScale);
        this.power[i] = new h3d.Vector(glowData.power);
        this.animationParams[i] = new h3d.Vector(0, 0, 0, 0);
        if (glowData != null && glowData.animationTextureMask != null) {
            this.animated = true;
            this.animationMap = glowData.animationTextureMask;
            this.animationParams[i].z = cast(glowData.animationSpeed, Float);
            this.animationParams[i].w = cast(glowData.animationIntensity, Float);
            this.animationParams[i].x = glowData.animationScale.x;
            this.animationParams[i].y = glowData.animationScale.y;
        }
    }

    public function hasColorData(glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }): Bool {
        var flag: Bool = glowData.key == null;
        if (flag) {
            glowData.key = GlowKey.DEFAULT_KEY;
        }
        var flag2: Bool = glowData.outer == null;
        if (flag2) {
            glowData.outer = glowData.inner;
        }
        if (glowData.power == null) {
            glowData.power = 1.0;
        }
        if (glowData.animationTextureMask != null) {
            glowData.animationTextureMask.set_wrap(h3d.mat.Data.Wrap.Repeat);
            if (glowData.animationScale == null) {
                glowData.animationScale = new h3d.Vector(3.0 / glowData.animationTextureMask.width, 3.0 / glowData.animationTextureMask.height);
            }
        }
        if (glowData.animationSpeed == null) {
            glowData.animationSpeed = 0.15;
        }
        if (glowData.animationIntensity == null) {
            glowData.animationIntensity = 1.0;
        }
        var glowDataKey: Int = cast(glowData.key, Int);
        glowData.key = -16777216 | glowDataKey;
        var glowDataInner: Int = glowData.inner;
        glowData.inner = -16777216 | glowDataInner;
        var glowDataOuter: Int = cast(glowData.outer, Int);
        glowData.outer = -16777216 | glowDataOuter;
        var colorsCount__2: Int = this.colorsCount;
        for (i in 0...colorsCount__2) {
            var colorKey: h3d.Vector;
            colorKey = this.colorKeys[i];
            var w2: Float;
            w2 = colorKey.w;
            var w2_2: Float;
            if (w2 < 0.0) {
                w2_2 = 0.0;
            } else {
                if (w2 > 1.0) {
                    w2_2 = 1.0;
                } else {
                    w2_2 = w2;
                }
            }
            var n: Int;
            n = Std.int(w2_2 * 255.0 + 0.499);
            var x2: Float;
            x2 = colorKey.x;
            var x2_2: Float;
            if (x2 < 0.0) {
                x2_2 = 0.0;
            } else {
                if (x2 > 1.0) {
                    x2_2 = 1.0;
                } else {
                    x2_2 = x2;
                }
            }
            var n2: Int;
            n2 = Std.int(x2_2 * 255.0 + 0.499);
            var y2: Float;
            y2 = colorKey.y;
            var y2_2: Float;
            if (y2 < 0.0) {
                y2_2 = 0.0;
            } else {
                if (y2 > 1.0) {
                    y2_2 = 1.0;
                } else {
                    y2_2 = y2;
                }
            }
            var n3: Int;
            n3 = Std.int(y2_2 * 255.0 + 0.499);
            var z2: Float;
            z2 = colorKey.z;
            var z2_2: Float;
            if (z2 < 0.0) {
                z2_2 = 0.0;
            } else {
                if (z2 > 1.0) {
                    z2_2 = 1.0;
                } else {
                    z2_2 = z2;
                }
            }
            var flag3: Bool;
            flag3 = n << 24 | n2 << 16 | n3 << 8 | Std.int(z2_2 * 255.0 + 0.499) == glowData.key;
            var flag4: Bool;
            if (flag3) {
                var innerColor: h3d.Vector;
                innerColor = this.innerColors[i];
                var w3: Float;
                w3 = innerColor.w;
                var w3_2: Float;
                if (w3 < 0.0) {
                    w3_2 = 0.0;
                } else {
                    if (w3 > 1.0) {
                        w3_2 = 1.0;
                    } else {
                        w3_2 = w3;
                    }
                }
                var n4: Int;
                n4 = Std.int(w3_2 * 255.0 + 0.499) << 24;
                var x3: Float;
                x3 = innerColor.x;
                var x3_2: Float;
                if (x3 < 0.0) {
                    x3_2 = 0.0;
                } else {
                    if (x3 > 1.0) {
                        x3_2 = 1.0;
                    } else {
                        x3_2 = x3;
                    }
                }
                var n5: Int;
                n5 = n4 | Std.int(x3_2 * 255.0 + 0.499) << 16;
                var y3: Float;
                y3 = innerColor.y;
                var y3_2: Float;
                if (y3 < 0.0) {
                    y3_2 = 0.0;
                } else {
                    if (y3 > 1.0) {
                        y3_2 = 1.0;
                    } else {
                        y3_2 = y3;
                    }
                }
                var n6: Int;
                n6 = n5 | Std.int(y3_2 * 255.0 + 0.499) << 8;
                var z3: Float;
                z3 = innerColor.z;
                var z3_2: Float;
                if (z3 < 0.0) {
                    z3_2 = 0.0;
                } else {
                    if (z3 > 1.0) {
                        z3_2 = 1.0;
                    } else {
                        z3_2 = z3;
                    }
                }
                flag4 = n6 | Std.int(z3_2 * 255.0 + 0.499) == glowData.inner;
            } else {
                flag4 = false;
            }
            var flag5: Bool;
            if (flag4) {
                var outerColor: h3d.Vector;
                outerColor = this.outerColors[i];
                var w4: Float;
                w4 = outerColor.w;
                var w4_2: Float;
                if (w4 < 0.0) {
                    w4_2 = 0.0;
                } else {
                    if (w4 > 1.0) {
                        w4_2 = 1.0;
                    } else {
                        w4_2 = w4;
                    }
                }
                var n7: Int;
                n7 = Std.int(w4_2 * 255.0 + 0.499) << 24;
                var x4: Float;
                x4 = outerColor.x;
                var x4_2: Float;
                if (x4 < 0.0) {
                    x4_2 = 0.0;
                } else {
                    if (x4 > 1.0) {
                        x4_2 = 1.0;
                    } else {
                        x4_2 = x4;
                    }
                }
                var n8: Int;
                n8 = n7 | Std.int(x4_2 * 255.0 + 0.499) << 16;
                var y4: Float;
                y4 = outerColor.y;
                var y4_2: Float;
                if (y4 < 0.0) {
                    y4_2 = 0.0;
                } else {
                    if (y4 > 1.0) {
                        y4_2 = 1.0;
                    } else {
                        y4_2 = y4;
                    }
                }
                var n9: Int;
                n9 = n8 | Std.int(y4_2 * 255.0 + 0.499) << 8;
                var z4: Float;
                z4 = outerColor.z;
                var z4_2: Float;
                if (z4 < 0.0) {
                    z4_2 = 0.0;
                } else {
                    if (z4 > 1.0) {
                        z4_2 = 1.0;
                    } else {
                        z4_2 = z4;
                    }
                }
                flag5 = n9 | Std.int(z4_2 * 255.0 + 0.499) == glowData.outer;
            } else {
                flag5 = false;
            }
            if (flag5) {
                if (this.power[i].x == glowData.power) {
                    return true;
                }
            }
        }
        return false;
    }
}
