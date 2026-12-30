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
        var var15: h3d.Vector = this.colorKeys[index];
        var w2: Float = var15.w;
        var var21: Float;
        if (w2 < 0.0) {
            var21 = 0.0;
        } else {
            if (w2 > 1.0) {
                var21 = 1.0;
            } else {
                var21 = w2;
            }
        }
        var var110: Int = Std.int(var21 * 255.0 + 0.499) << 24;
        var x2: Float = var15.x;
        var var25: Float;
        if (x2 < 0.0) {
            var25 = 0.0;
        } else {
            if (x2 > 1.0) {
                var25 = 1.0;
            } else {
                var25 = x2;
            }
        }
        var var116: Int = var110 | Std.int(var25 * 255.0 + 0.499) << 16;
        var y2: Float = var15.y;
        var var31: Float;
        if (y2 < 0.0) {
            var31 = 0.0;
        } else {
            if (y2 > 1.0) {
                var31 = 1.0;
            } else {
                var31 = y2;
            }
        }
        var var123: Int = var116 | Std.int(var31 * 255.0 + 0.499) << 8;
        var z2: Float = var15.z;
        var var36: Float;
        if (z2 < 0.0) {
            var36 = 0.0;
        } else {
            if (z2 > 1.0) {
                var36 = 1.0;
            } else {
                var36 = z2;
            }
        }
        var var39: Null<Int> = -16777216 ^ (var123 | Std.int(var36 * 255.0 + 0.499));
        var var18: h3d.Vector = this.innerColors[index];
        var w3: Float = var18.w;
        var var43: Float;
        if (w3 < 0.0) {
            var43 = 0.0;
        } else {
            if (w3 > 1.0) {
                var43 = 1.0;
            } else {
                var43 = w3;
            }
        }
        var var141: Int = Std.int(var43 * 255.0 + 0.499) << 24;
        var x3: Float = var18.x;
        var var47: Float;
        if (x3 < 0.0) {
            var47 = 0.0;
        } else {
            if (x3 > 1.0) {
                var47 = 1.0;
            } else {
                var47 = x3;
            }
        }
        var var148: Int = var141 | Std.int(var47 * 255.0 + 0.499) << 16;
        var y3: Float = var18.y;
        var var52: Float;
        if (y3 < 0.0) {
            var52 = 0.0;
        } else {
            if (y3 > 1.0) {
                var52 = 1.0;
            } else {
                var52 = y3;
            }
        }
        var var155: Int = var148 | Std.int(var52 * 255.0 + 0.499) << 8;
        var z3: Float = var18.z;
        var var57: Float;
        if (z3 < 0.0) {
            var57 = 0.0;
        } else {
            if (z3 > 1.0) {
                var57 = 1.0;
            } else {
                var57 = z3;
            }
        }
        var var162: Int = -16777216 ^ (var155 | Std.int(var57 * 255.0 + 0.499));
        var var40: h3d.Vector = this.outerColors[index];
        var w4: Float = var40.w;
        var var63: Float;
        if (w4 < 0.0) {
            var63 = 0.0;
        } else {
            if (w4 > 1.0) {
                var63 = 1.0;
            } else {
                var63 = w4;
            }
        }
        var var173: Int = Std.int(var63 * 255.0 + 0.499) << 24;
        var x4: Float = var40.x;
        var var67: Float;
        if (x4 < 0.0) {
            var67 = 0.0;
        } else {
            if (x4 > 1.0) {
                var67 = 1.0;
            } else {
                var67 = x4;
            }
        }
        var var179: Int = var173 | Std.int(var67 * 255.0 + 0.499) << 16;
        var y4: Float = var40.y;
        var var73: Float;
        if (y4 < 0.0) {
            var73 = 0.0;
        } else {
            if (y4 > 1.0) {
                var73 = 1.0;
            } else {
                var73 = y4;
            }
        }
        var var186: Int = var179 | Std.int(var73 * 255.0 + 0.499) << 8;
        var z4: Float = var40.z;
        var var78: Float;
        if (z4 < 0.0) {
            var78 = 0.0;
        } else {
            if (z4 > 1.0) {
                var78 = 1.0;
            } else {
                var78 = z4;
            }
        }
        var var197: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = { key: var39, inner: var162, outer: -16777216 ^ (var186 | Std.int(var78 * 255.0 + 0.499)), power: this.power[index].x };
        if (this.animationParams[index].w > 0.0) {
            var197.animationTextureMask = this.animationMap;
            var197.animationSpeed = this.animationParams[index].z;
            var197.animationIntensity = this.animationParams[index].w;
            var197.animationScale = new h3d.Vector(this.animationParams[index].x, this.animationParams[index].y);
        }
        return var197;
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
            var var80: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = data;
            if (this.animationParams[i].w > 0.0) {
                var80.animationTextureMask = this.animationMap;
                var80.animationSpeed = this.animationParams[i].z;
                var80.animationIntensity = this.animationParams[i].w;
                var80.animationScale = new h3d.Vector(this.animationParams[i].x, this.animationParams[i].y);
            }
            glowDatas.push(var80);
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
            var slice2: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = glowDatas.slice(0, GlowKey.MAX_COUNT);
            glowDatas = slice2;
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
        var var4: Bool = glowData.key == null;
        if (var4) {
            glowData.key = GlowKey.DEFAULT_KEY;
        }
        var var52: Bool = glowData.outer == null;
        if (var52) {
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
        var var3: Bool = glowData.key == null;
        if (var3) {
            glowData.key = GlowKey.DEFAULT_KEY;
        }
        var var71: Bool = glowData.outer == null;
        if (var71) {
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
            var var102: h3d.Vector;
            var102 = this.colorKeys[i];
            var w2: Float;
            w2 = var102.w;
            var var29: Float;
            if (w2 < 0.0) {
                var29 = 0.0;
            } else {
                if (w2 > 1.0) {
                    var29 = 1.0;
                } else {
                    var29 = w2;
                }
            }
            var var21: Int;
            var21 = Std.int(var29 * 255.0 + 0.499);
            var x2: Float;
            x2 = var102.x;
            var var33: Float;
            if (x2 < 0.0) {
                var33 = 0.0;
            } else {
                if (x2 > 1.0) {
                    var33 = 1.0;
                } else {
                    var33 = x2;
                }
            }
            var var35: Int;
            var35 = Std.int(var33 * 255.0 + 0.499);
            var y2: Float;
            y2 = var102.y;
            var var39: Float;
            if (y2 < 0.0) {
                var39 = 0.0;
            } else {
                if (y2 > 1.0) {
                    var39 = 1.0;
                } else {
                    var39 = y2;
                }
            }
            var var119: Int;
            var119 = Std.int(var39 * 255.0 + 0.499);
            var z2: Float;
            z2 = var102.z;
            var var44: Float;
            if (z2 < 0.0) {
                var44 = 0.0;
            } else {
                if (z2 > 1.0) {
                    var44 = 1.0;
                } else {
                    var44 = z2;
                }
            }
            var var130: Bool;
            var130 = var21 << 24 | var35 << 16 | var119 << 8 | Std.int(var44 * 255.0 + 0.499) == glowData.key;
            var var65: Bool;
            if (var130) {
                var var26: h3d.Vector;
                var26 = this.innerColors[i];
                var w3: Float;
                w3 = var26.w;
                var var48: Float;
                if (w3 < 0.0) {
                    var48 = 0.0;
                } else {
                    if (w3 > 1.0) {
                        var48 = 1.0;
                    } else {
                        var48 = w3;
                    }
                }
                var var141: Int;
                var141 = Std.int(var48 * 255.0 + 0.499) << 24;
                var x3: Float;
                x3 = var26.x;
                var var52: Float;
                if (x3 < 0.0) {
                    var52 = 0.0;
                } else {
                    if (x3 > 1.0) {
                        var52 = 1.0;
                    } else {
                        var52 = x3;
                    }
                }
                var var147: Int;
                var147 = var141 | Std.int(var52 * 255.0 + 0.499) << 16;
                var y3: Float;
                y3 = var26.y;
                var var58: Float;
                if (y3 < 0.0) {
                    var58 = 0.0;
                } else {
                    if (y3 > 1.0) {
                        var58 = 1.0;
                    } else {
                        var58 = y3;
                    }
                }
                var var154: Int;
                var154 = var147 | Std.int(var58 * 255.0 + 0.499) << 8;
                var z3: Float;
                z3 = var26.z;
                var var63: Float;
                if (z3 < 0.0) {
                    var63 = 0.0;
                } else {
                    if (z3 > 1.0) {
                        var63 = 1.0;
                    } else {
                        var63 = z3;
                    }
                }
                var65 = var154 | Std.int(var63 * 255.0 + 0.499) == glowData.inner;
            } else {
                var65 = false;
            }
            var var66: Bool;
            if (var65) {
                var var164: h3d.Vector;
                var164 = this.outerColors[i];
                var w4: Float;
                w4 = var164.w;
                var var170: Float;
                if (w4 < 0.0) {
                    var170 = 0.0;
                } else {
                    if (w4 > 1.0) {
                        var170 = 1.0;
                    } else {
                        var170 = w4;
                    }
                }
                var var177: Int;
                var177 = Std.int(var170 * 255.0 + 0.499) << 24;
                var x4: Float;
                x4 = var164.x;
                var var181: Float;
                if (x4 < 0.0) {
                    var181 = 0.0;
                } else {
                    if (x4 > 1.0) {
                        var181 = 1.0;
                    } else {
                        var181 = x4;
                    }
                }
                var var189: Int;
                var189 = var177 | Std.int(var181 * 255.0 + 0.499) << 16;
                var y4: Float;
                y4 = var164.y;
                var var193: Float;
                if (y4 < 0.0) {
                    var193 = 0.0;
                } else {
                    if (y4 > 1.0) {
                        var193 = 1.0;
                    } else {
                        var193 = y4;
                    }
                }
                var var201: Int;
                var201 = var189 | Std.int(var193 * 255.0 + 0.499) << 8;
                var z4: Float;
                z4 = var164.z;
                var var205: Float;
                if (z4 < 0.0) {
                    var205 = 0.0;
                } else {
                    if (z4 > 1.0) {
                        var205 = 1.0;
                    } else {
                        var205 = z4;
                    }
                }
                var66 = var201 | Std.int(var205 * 255.0 + 0.499) == glowData.outer;
            } else {
                var66 = false;
            }
            if (var66) {
                if (this.power[i].x == glowData.power) {
                    return true;
                }
            }
        }
        return false;
    }
}
