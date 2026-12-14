// This file has been completely decompiled.
package tool;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSpriteBE;
import light.PointLight;

class EntityLight {
    public static var DEBUG_LIGHTS_FLAGS: String = "elights";

    public var level: pr.Level;
    public var l: PointLight;
    public var e: Entity;
    public var killed: Bool;
    public var globalAlpha: Float;
    public var coreColor: Int;
    public var coreAlpha: Float;
    public var intensity: Float;
    public var offX: Float;
    public var offY: Float;
    public var lastStable: tool.FPoint;
    public var core: HSpriteBE;
    public var debug: h2d.Graphics;
    public var invalidateDebug: Bool;

    public function new(lvl: pr.Level, e: Entity, conf: String, col: Null<Int>) {
        var var127: Float;
        var var136: Float;
        this.invalidateDebug = false;
        this.level = lvl;
        this.e = e;
        this.offX = this.offY = 0.0;
        this.globalAlpha = 1.0;
        var var10: Float = (1.0 < 0.0 ? 0.0 : (1.0 < 1.0 ? 1.0 : 1.0));
        this.invalidateDebug = true;
        if (this.core != null) {
            this.core.a = var10 * this.globalAlpha;
        }
        this.coreAlpha = var10;
        if (this.core != null) {
            var core2: HSpriteBE = this.core;
            var var44: Float = 16777215 >>> 16;
            var var50: Float = var44 + ((0 >>> 16) - var44) * 1.0;
            core2.r = Std.int((var50 > 0.0 ? var50 + 0.5 : (var50 < 0.0 ? var50 - 0.5 : 0.0))) / 255.0;
            var var64: Float = 16777215 >>> 8 & 255;
            var var72: Float = var64 + ((0 >>> 8 & 255) - var64) * 1.0;
            core2.g = Std.int((var72 > 0.0 ? var72 + 0.5 : (var72 < 0.0 ? var72 - 0.5 : 0.0))) / 255.0;
            var var84: Float = 16777215 & 255;
            var var90: Float = var84 + ((0 & 255) - var84) * 1.0;
            core2.b = Std.int((var90 > 0.0 ? var90 + 0.5 : (var90 < 0.0 ? var90 - 0.5 : 0.0))) / 255.0;
        }
        this.invalidateDebug = true;
        this.coreColor = 0;
        this.killed = false;
        var radius: Int = 120;
        this.l = new PointLight(null);
        this.l.visibilityGroup = 2;
        if (conf != null) {
            this.setConf(conf);
        } else {
            this.invalidateDebug = true;
            this.l.shader.intensity__ = 2.0 * this.globalAlpha;
            this.intensity = 2.0;
            if (col != null) {
                this.l.setColor(cast(col, Int));
            }
            this.l.set_range(radius);
            this.l.depth = 0.2;
            this.l.shader.decayStart__ = 0.6;
            this.l.shader.intensity__ = this.intensity;
        }
        var l2: PointLight = this.l;
        l2.posChanged = true;
        if (e.spr != null) {
            var127 = e.spr.x;
        } else {
            var127 = (e.cx + e.xr) * 24.0;
        }
        l2.x = var127;
        l2.posChanged = true;
        if (e.spr != null) {
            var136 = e.spr.y;
        } else {
            var136 = (e.cy + e.yr) * 24.0;
        }
        l2.y = var136 - e.hei * 0.5;
        this.level.scroller.addChildAt(this.l, Const.DP_ROOM_MAIN_FX);
        this.level.entityLights.push(this);
        e.registerLight(this);
        this.l.ignoredByHero = Std.is(e, en.Hero);
        this.lastStable = new tool.FPoint(this.l.x, this.l.y);
    }

    public function removeAdditiveCore(): Void {
        if (this.core != null) {
            this.core.remove();
            this.core = null;
        }
    }

    public function dispose(): Void {
        this.removeAdditiveCore();
        if (this.level != null && this.level.entityLights != null) {
            this.level.entityLights.remove(this);
        }
        if (this.e != null) {
            this.e.unregisterLight(this);
        }
        if (this.l != null) {
            var l2: PointLight = this.l;
            if (l2 != null && l2.parent != null) {
                l2.parent.removeChild(l2);
            }
        }
        this.l = null;
        this.e = null;
        if (this.debug != null) {
            var debug2: h2d.Graphics = this.debug;
            if (debug2 != null && debug2.parent != null) {
                debug2.parent.removeChild(debug2);
            }
            this.debug = null;
        }
    }

    public function update(dt: Float): Void {
        var var165: Float;
        var var173: Float;
        var var21: Bool;
        var var41: Int;
        var var45: Bool;
        var var46: SpotFlags;
        var var298: Bool;
        var var319: Bool;
        var levelMap3: LevelMap;
        var var347: Int;
        var var55: Bool;
        var var352: SpotFlags;
        var var356: Int;
        var l6: PointLight;
        var levelMap7: LevelMap;
        var var377: Int;
        var levelMap4: LevelMap;
        var var404: Int;
        var var56: Int;
        var var408: Int;
        var var60: Bool;
        var var413: SpotFlags;
        var l7: PointLight;
        var l8: PointLight;
        var debug4: h2d.Graphics;
        var lColor: h3d.Vector;
        var w2: Float;
        var var481: Float;
        var var488: Int;
        var x2: Float;
        var var76: Float;
        var var497: Int;
        var y2: Float;
        var var80: Float;
        var var503: Int;
        var z2: Float;
        var var84: Float;
        var debug5: h2d.Graphics;
        var lColor2: h3d.Vector;
        var w3: Float;
        var var519: Float;
        var var525: Int;
        var x3: Float;
        var var98: Float;
        var var532: Int;
        var y3: Float;
        var var102: Float;
        var var538: Int;
        var z3: Float;
        var var106: Float;
        var debug2: h2d.Graphics;
        var lColor3: h3d.Vector;
        var w4: Float;
        var var113: Float;
        var var554: Int;
        var x4: Float;
        var var117: Float;
        var var560: Int;
        var y4: Float;
        var var123: Float;
        var var565: Int;
        var z4: Float;
        var var128: Float;
        var debug6: h2d.Graphics;
        var lColor4: h3d.Vector;
        var w5: Float;
        var var136: Float;
        var var590: Int;
        var x5: Float;
        var var141: Float;
        var var596: Int;
        var y5: Float;
        var var147: Float;
        var var601: Int;
        var z5: Float;
        var var152: Float;
        if (this.e == null || this.e.destroyed || this.killed) {
            this.globalAlpha *= 0.97;
            if (this.globalAlpha <= 0.05) {
                this.dispose();
                return;
            }
        }
        this.onUpdate();
        var e4: Entity = this.e;
        if (e4.spr != null) {
            var165 = e4.spr.x;
        } else {
            var165 = (e4.cx + e4.xr) * 24.0;
        }
        var tx: Float = var165 + this.offX;
        var e2: Entity = this.e;
        if (e2.spr != null) {
            var173 = e2.spr.y;
        } else {
            var173 = (e2.cy + e2.yr) * 24.0;
        }
        var ty: Float = var173 - this.e.hei * 0.5 + this.offY;
        var oldAng: Float = Math.atan2(ty - this.l.y, tx - this.l.x);
        var e5: Entity = this.e;
        var var189: Float = e5.dx + e5.bdx;
        var e3: Entity = this.e;
        var var191: Float = e3.dy + e3.bdy;
        var recal: Float = (var189 < 0.0 ? -var189 : var189) + ((var191 < 0.0 ? -var191 : var191) >= 0.5 ? 0.8 : 0.4);
        if (this.l.x != 0.0) {
            var lX: Float = this.l.x;
            var lY: Float = this.l.y;
            var21 = (lX - tx) * (lX - tx) + (lY - ty) * (lY - ty) >= 10000.0;
        } else {
            var21 = true;
        }
        if (var21) {
            var l2: PointLight = this.l;
            l2.posChanged = true;
            l2.x = tx;
            l2.posChanged = true;
            l2.y = ty;
        }
        var l3: PointLight = this.l;
        l3.posChanged = true;
        l3.x += (tx - this.l.x) * recal * dt;
        var l4: PointLight = this.l;
        l4.posChanged = true;
        l4.y += (ty - this.l.y) * recal * dt;
        var var236: Float = Math.atan2(ty - this.l.y, tx - this.l.x);
        while (var236 < -3.141592653589793) {
            var236 += 6.283185307179586;
        }
        while (var236 > 3.141592653589793) {
            var236 -= 6.283185307179586;
        }
        var var244: Float = oldAng;
        while (var244 < -3.141592653589793) {
            var244 += 6.283185307179586;
        }
        while (var244 > 3.141592653589793) {
            var244 -= 6.283185307179586;
        }
        var var250: Float = var236 - var244;
        while (var250 < -3.141592653589793) {
            var250 += 6.283185307179586;
        }
        while (var250 > 3.141592653589793) {
            var250 -= 6.283185307179586;
        }
        if ((var250 < 0.0 ? -var250 : var250) >= 1.57) {
            var l5: PointLight = this.l;
            l5.posChanged = true;
            l5.x = tx;
            l5.posChanged = true;
            l5.y = ty;
        }
        var levelMap: LevelMap = this.level.map;
        var var265: Int = Std.int(this.l.x / 24.0);
        var var32: Int = Std.int(this.l.y / 24.0);
        if (var265 < 0 || var265 >= levelMap.wid || var32 < 0 || var32 >= levelMap.hei || levelMap.collisions[var265 + var32 * levelMap.wid] & 1 != 0) {
            var levelMap2: LevelMap = this.level.map;
            var var286: Int = Std.int(this.l.x / 24.0);
            var41 = Std.int(this.l.y / 24.0) * levelMap2.wid;
            var var290: Int = var286 + var41;
            if (var290 >= levelMap2.fastSpots.length) {
                var45 = false;
            } else {
                var46 = levelMap2.fastSpots[var290];
                if (var46 != null) {
                    if (31 < 0) {
                        var41 = var46.high;
                    } else {
                        var41 = var46.low;
                    }
                    var41 = var41 & 1 << 0;
                    var45 = var41 != 0;
                } else {
                    var45 = false;
                }
            }
            var298 = !var45;
        } else {
            var298 = false;
        }
        if (var298) {
            var levelMap5: LevelMap = this.level.map;
            var var306: Int = Std.int(this.l.x / 24.0);
            var var311: Int = Std.int(this.l.y / 24.0);
            var319 = !(var306 >= 0 && var306 < levelMap5.wid && var311 >= 0 && var311 < levelMap5.hei && levelMap5.collisions[var306 + var311 * levelMap5.wid] & 64 != 0);
        } else {
            var319 = false;
        }
        if (var319) {
            var levelMap6: LevelMap = this.level.map;
            var var325: Int = Std.int(this.lastStable.x / 24.0);
            var var330: Int = Std.int(this.l.y / 24.0);
            if (var325 < 0 || var325 >= levelMap6.wid || var330 < 0 || var330 >= levelMap6.hei || levelMap6.collisions[var325 + var330 * levelMap6.wid] & 1 != 0) {
                levelMap3 = this.level.map;
                var347 = Std.int(this.lastStable.x / 24.0) + Std.int(this.l.y / 24.0) * levelMap3.wid;
                if (var347 >= levelMap3.fastSpots.length) {
                    var55 = false;
                } else {
                    var352 = levelMap3.fastSpots[var347];
                    if (var352 != null) {
                        if (31 < 0) {
                            var356 = var352.high;
                        } else {
                            var356 = var352.low;
                        }
                        var55 = var356 & 1 << 0 != 0;
                    } else {
                        var55 = false;
                    }
                }
            } else {
                var55 = true;
            }
            if (var55) {
                l6 = this.l;
                l6.posChanged = true;
                l6.x = this.lastStable.x;
                l6.posChanged = true;
                l6.y = this.l.y;
                this.lastStable.y = this.l.y;
            } else {
                levelMap7 = this.level.map;
                var377 = Std.int(this.l.x / 24.0);
                var41 = Std.int(this.lastStable.y / 24.0);
                if (var377 < 0 || var377 >= levelMap7.wid || var41 < 0 || var41 >= levelMap7.hei || levelMap7.collisions[var377 + var41 * levelMap7.wid] & 1 != 0) {
                    levelMap4 = this.level.map;
                    var404 = Std.int(this.l.x / 24.0);
                    var56 = Std.int(this.lastStable.y / 24.0) * levelMap4.wid;
                    var408 = var404 + var56;
                    if (var408 >= levelMap4.fastSpots.length) {
                        var60 = false;
                    } else {
                        var413 = levelMap4.fastSpots[var408];
                        if (var413 != null) {
                            if (31 < 0) {
                                var56 = var413.high;
                            } else {
                                var56 = var413.low;
                            }
                            var56 = var56 & 1 << 0;
                            var60 = var56 != 0;
                        } else {
                            var60 = false;
                        }
                    }
                } else {
                    var60 = true;
                }
                if (var60) {
                    l7 = this.l;
                    l7.posChanged = true;
                    l7.x = this.l.x;
                    l7.posChanged = true;
                    l7.y = this.lastStable.y;
                    this.lastStable.x = this.l.x;
                } else {
                    l8 = this.l;
                    l8.posChanged = true;
                    l8.x = this.lastStable.x;
                    l8.posChanged = true;
                    l8.y = this.lastStable.y;
                }
            }
        } else {
            var lastStable2: tool.FPoint = this.lastStable;
            lastStable2.x = this.l.x;
            lastStable2.y = this.l.y;
        }
        this.l.shader.intensity__ = this.intensity * this.globalAlpha;
        if (this.core != null) {
            this.core.a = this.coreAlpha * this.globalAlpha;
            var core2: HSpriteBE = this.core;
            core2.x = this.l.x;
            core2.y = this.l.y;
        }
        if (this.debug != null && !ui.Console.ME.flags.exists(tool.EntityLight.DEBUG_LIGHTS_FLAGS)) {
            var debug3: h2d.Graphics = this.debug;
            if (debug3 != null && debug3.parent != null) {
                debug3.parent.removeChild(debug3);
            }
            this.debug = null;
        }
        if (this.debug == null && ui.Console.ME.flags.exists(tool.EntityLight.DEBUG_LIGHTS_FLAGS)) {
            this.debug = new h2d.Graphics(null);
            this.level.scroller.addChildAt(this.debug, Const.DP_DEBUG);
            this.invalidateDebug = true;
        }
        if (this.debug != null) {
            if (this.invalidateDebug) {
                this.invalidateDebug = false;
                this.debug.clear();
                debug4 = this.debug;
                lColor = this.l.color;
                w2 = lColor.w;
                if (w2 < 0.0) {
                    var481 = 0.0;
                } else {
                    if (w2 > 1.0) {
                        var481 = 1.0;
                    } else {
                        var481 = w2;
                    }
                }
                var488 = Std.int(var481 * 255.0 + 0.499) << 24;
                x2 = lColor.x;
                if (x2 < 0.0) {
                    var76 = 0.0;
                } else {
                    if (x2 > 1.0) {
                        var76 = 1.0;
                    } else {
                        var76 = x2;
                    }
                }
                var497 = var488 | Std.int(var76 * 255.0 + 0.499) << 16;
                y2 = lColor.y;
                if (y2 < 0.0) {
                    var80 = 0.0;
                } else {
                    if (y2 > 1.0) {
                        var80 = 1.0;
                    } else {
                        var80 = y2;
                    }
                }
                var503 = var497 | Std.int(var80 * 255.0 + 0.499) << 8;
                z2 = lColor.z;
                if (z2 < 0.0) {
                    var84 = 0.0;
                } else {
                    if (z2 > 1.0) {
                        var84 = 1.0;
                    } else {
                        var84 = z2;
                    }
                }
                debug4.lineStyle(cast 1, var503 | Std.int(var84 * 255.0 + 0.499) & 16777215, 0.3);
                this.debug.drawCircle(0.0, 0.0, this.l.range * this.l.shader.decayStart__);
                debug5 = this.debug;
                lColor2 = this.l.color;
                w3 = lColor2.w;
                if (w3 < 0.0) {
                    var519 = 0.0;
                } else {
                    if (w3 > 1.0) {
                        var519 = 1.0;
                    } else {
                        var519 = w3;
                    }
                }
                var525 = Std.int(var519 * 255.0 + 0.499) << 24;
                x3 = lColor2.x;
                if (x3 < 0.0) {
                    var98 = 0.0;
                } else {
                    if (x3 > 1.0) {
                        var98 = 1.0;
                    } else {
                        var98 = x3;
                    }
                }
                var532 = var525 | Std.int(var98 * 255.0 + 0.499) << 16;
                y3 = lColor2.y;
                if (y3 < 0.0) {
                    var102 = 0.0;
                } else {
                    if (y3 > 1.0) {
                        var102 = 1.0;
                    } else {
                        var102 = y3;
                    }
                }
                var538 = var532 | Std.int(var102 * 255.0 + 0.499) << 8;
                z3 = lColor2.z;
                if (z3 < 0.0) {
                    var106 = 0.0;
                } else {
                    if (z3 > 1.0) {
                        var106 = 1.0;
                    } else {
                        var106 = z3;
                    }
                }
                debug5.beginFill(var538 | Std.int(var106 * 255.0 + 0.499) & 16777215, 0.05 + 0.3 * this.globalAlpha);
                debug2 = this.debug;
                lColor3 = this.l.color;
                w4 = lColor3.w;
                if (w4 < 0.0) {
                    var113 = 0.0;
                } else {
                    if (w4 > 1.0) {
                        var113 = 1.0;
                    } else {
                        var113 = w4;
                    }
                }
                var554 = Std.int(var113 * 255.0 + 0.499) << 24;
                x4 = lColor3.x;
                if (x4 < 0.0) {
                    var117 = 0.0;
                } else {
                    if (x4 > 1.0) {
                        var117 = 1.0;
                    } else {
                        var117 = x4;
                    }
                }
                var560 = var554 | Std.int(var117 * 255.0 + 0.499) << 16;
                y4 = lColor3.y;
                if (y4 < 0.0) {
                    var123 = 0.0;
                } else {
                    if (y4 > 1.0) {
                        var123 = 1.0;
                    } else {
                        var123 = y4;
                    }
                }
                var565 = var560 | Std.int(var123 * 255.0 + 0.499) << 8;
                z4 = lColor3.z;
                if (z4 < 0.0) {
                    var128 = 0.0;
                } else {
                    if (z4 > 1.0) {
                        var128 = 1.0;
                    } else {
                        var128 = z4;
                    }
                }
                debug2.lineStyle(cast 2, var565 | Std.int(var128 * 255.0 + 0.499) & 16777215, 0.9);
                this.debug.drawCircle(0.0, 0.0, this.l.range);
                this.debug.endFill();
                this.debug.lineStyle(cast 0);
                debug6 = this.debug;
                lColor4 = this.l.color;
                w5 = lColor4.w;
                if (w5 < 0.0) {
                    var136 = 0.0;
                } else {
                    if (w5 > 1.0) {
                        var136 = 1.0;
                    } else {
                        var136 = w5;
                    }
                }
                var590 = Std.int(var136 * 255.0 + 0.499) << 24;
                x5 = lColor4.x;
                if (x5 < 0.0) {
                    var141 = 0.0;
                } else {
                    if (x5 > 1.0) {
                        var141 = 1.0;
                    } else {
                        var141 = x5;
                    }
                }
                var596 = var590 | Std.int(var141 * 255.0 + 0.499) << 16;
                y5 = lColor4.y;
                if (y5 < 0.0) {
                    var147 = 0.0;
                } else {
                    if (y5 > 1.0) {
                        var147 = 1.0;
                    } else {
                        var147 = y5;
                    }
                }
                var601 = var596 | Std.int(var147 * 255.0 + 0.499) << 8;
                z5 = lColor4.z;
                if (z5 < 0.0) {
                    var152 = 0.0;
                } else {
                    if (z5 > 1.0) {
                        var152 = 1.0;
                    } else {
                        var152 = z5;
                    }
                }
                debug6.beginFill(var601 | Std.int(var152 * 255.0 + 0.499) & 16777215, 0.8);
                this.debug.drawCircle(0.0, 0.0, 4.0);
                this.debug.endFill();
            }
            var debug7: h2d.Graphics = this.debug;
            debug7.posChanged = true;
            debug7.x = this.l.x;
            debug7.posChanged = true;
            debug7.y = this.l.y;
        }
    }

    public function setConf(kind: String): Void {
        this.level.lDisp.applyLightConf(this.l, kind);
        var shaderIntensity__: Float = this.l.shader.intensity__;
        this.invalidateDebug = true;
        this.l.shader.intensity__ = shaderIntensity__ * this.globalAlpha;
        this.intensity = shaderIntensity__;
    }

    public dynamic function onUpdate(): Void {
    }
}
