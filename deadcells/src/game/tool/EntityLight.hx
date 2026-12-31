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
        this.invalidateDebug = false;
        this.level = lvl;
        this.e = e;
        this.offX = this.offY = 0.0;
        this.globalAlpha = 1.0;
        var coreAlpha: Float = 1.0;
        coreAlpha = coreAlpha < 0.0 ? 0.0 : (coreAlpha > 1.0 ? 1.0 : coreAlpha);
        this.invalidateDebug = true;
        if (this.core != null) {
            this.core.a = coreAlpha * this.globalAlpha;
        }
        this.coreAlpha = coreAlpha;
        if (this.core != null) {
            var core: HSpriteBE = this.core;
            var k: Float = 1.0;
            var red: Float = (16777215 : UInt) >>> 16;
            var mixedRed: Float = red + (((0 : UInt) >>> 16) - red) * k;
            core.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
            var green: Float = (16777215 : UInt) >>> 8 & 255;
            var mixedGreen: Float = green + (((0 : UInt) >>> 8 & 255) - green) * k;
            core.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = (16777215 : UInt) & 255;
            var mixedBlue: Float = blue + (((0 : UInt) & 255) - blue) * k;
            core.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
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
            this.l.shader.intensity = 2.0 * this.globalAlpha;
            this.intensity = 2.0;
            var hasCol: Bool = col != null;
            if (hasCol) {
                this.l.setColor(cast(col, Int));
            }
            this.l.set_range(radius);
            this.l.depth = 0.2;
            this.l.shader.decayStart = 0.6;
            this.l.shader.intensity = this.intensity;
        }
        var l2: PointLight = this.l;
        l2.x = (e.spr != null ? e.spr.x : (e.cx + e.xr) * 24.0);
        l2.y = (e.spr != null ? e.spr.y : (e.cy + e.yr) * 24.0) - e.hei * 0.5;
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
            var debug: h2d.Graphics = this.debug;
            if (debug != null && debug.parent != null) {
                debug.parent.removeChild(debug);
            }
            this.debug = null;
        }
    }

    public function update(dt: Float): Void {
        var n: Int;
        if (this.e == null || this.e.destroyed || this.killed) {
            this.globalAlpha *= 0.97;
            if (this.globalAlpha <= 0.05) {
                this.dispose();
                return;
            }
        }
        this.onUpdate();
        var e4: Entity = this.e;
        var value: Float;
        if (e4.spr != null) {
            value = e4.spr.x;
        } else {
            value = (e4.cx + e4.xr) * 24.0;
        }
        var tx: Float = value + this.offX;
        var e2: Entity = this.e;
        var value2: Float;
        if (e2.spr != null) {
            value2 = e2.spr.y;
        } else {
            value2 = (e2.cy + e2.yr) * 24.0;
        }
        var ty: Float = value2 - this.e.hei * 0.5 + this.offY;
        var oldAng: Float = Math.atan2(ty - this.l.y, tx - this.l.x);
        var e5: Entity = this.e;
        var value3: Float = e5.dx + e5.bdx;
        var e3: Entity = this.e;
        var value4: Float = e3.dy + e3.bdy;
        var recal: Float = (value3 < 0.0 ? -value3 : value3) + ((value4 < 0.0 ? -value4 : value4) >= 0.5 ? 0.8 : 0.4);
        var flag: Bool;
        if (this.l.x != 0.0) {
            var lX: Float = this.l.x;
            var lY: Float = this.l.y;
            flag = (lX - tx) * (lX - tx) + (lY - ty) * (lY - ty) >= 10000.0;
        } else {
            flag = true;
        }
        if (flag) {
            var l2: PointLight = this.l;
            l2.x = tx;
            l2.y = ty;
        }
        var l3: PointLight = this.l;
        l3.x += (tx - this.l.x) * recal * dt;
        var l4: PointLight = this.l;
        l4.y += (ty - this.l.y) * recal * dt;
        var ang: Float = Math.atan2(ty - this.l.y, tx - this.l.x);
        while (ang < -3.141592653589793) {
            ang += 6.283185307179586;
        }
        while (ang > 3.141592653589793) {
            ang -= 6.283185307179586;
        }
        var oldAng2: Float = oldAng;
        while (oldAng2 < -3.141592653589793) {
            oldAng2 += 6.283185307179586;
        }
        while (oldAng2 > 3.141592653589793) {
            oldAng2 -= 6.283185307179586;
        }
        var value6: Float = ang - oldAng2;
        while (value6 < -3.141592653589793) {
            value6 += 6.283185307179586;
        }
        while (value6 > 3.141592653589793) {
            value6 -= 6.283185307179586;
        }
        if ((value6 < 0.0 ? -value6 : value6) >= 1.57) {
            var l5: PointLight = this.l;
            l5.x = tx;
            l5.y = ty;
        }
        var levelMap: LevelMap = this.level.map;
        var cellX: Int = Std.int(this.l.x / 24.0);
        var cellY: Int = Std.int(this.l.y / 24.0);
        var flag2: Bool;
        if (levelMap.hasColl(cellX, cellY)) {
            var levelMap2: LevelMap = this.level.map;
            var flag3: Bool;
            var rpBit2 = 0;
            var idx: Int = Std.int(this.l.x / 24.0) + Std.int(this.l.y / 24.0) * levelMap2.wid;
            if (idx >= levelMap2.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot: SpotFlags = levelMap2.fastSpots[idx];
                flag3 = fastSpot != null && (31 < rpBit2 ? fastSpot.high : fastSpot.low) & (1 << rpBit2) != 0;
            }
            flag2 = !flag3;
        } else {
            flag2 = false;
        }
        var flag4: Bool;
        if (flag2) {
            var levelMap5: LevelMap = this.level.map;
            var cellX: Int = Std.int(this.l.x / 24.0);
            var cellY: Int = Std.int(this.l.y / 24.0);
            flag4 = !(cellX >= 0 && cellX < levelMap5.wid && cellY >= 0 && cellY < levelMap5.hei && levelMap5.collisions[cellX + cellY * levelMap5.wid] & 64 != 0);
        } else {
            flag4 = false;
        }
        if (flag4) {
            var levelMap6: LevelMap = this.level.map;
            var cellX: Int = Std.int(this.lastStable.x / 24.0);
            var cellY: Int = Std.int(this.l.y / 24.0);
            var flag5: Bool;
            if (levelMap6.hasColl(cellX, cellY)) {
                var levelMap3: LevelMap = this.level.map;
                var rpBit3 = 0;
                var idx: Int = Std.int(this.lastStable.x / 24.0) + Std.int(this.l.y / 24.0) * levelMap3.wid;
                if (idx >= levelMap3.fastSpots.length) {
                    flag5 = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap3.fastSpots[idx];
                    flag5 = fastSpot2 != null && (31 < rpBit3 ? fastSpot2.high : fastSpot2.low) & (1 << rpBit3) != 0;
                }
            } else {
                flag5 = true;
            }
            if (flag5) {
                var l6: PointLight = this.l;
                l6.x = this.lastStable.x;
                l6.y = this.l.y;
                this.lastStable.y = this.l.y;
            } else {
                var levelMap7: LevelMap = this.level.map;
                var cellX: Int = Std.int(this.l.x / 24.0);
                var cellY: Int = Std.int(this.lastStable.y / 24.0);
                var flag6: Bool;
                if (levelMap7.hasColl(cellX, cellY)) {
                    var levelMap4: LevelMap = this.level.map;
                    var rpBit4 = 0;
                    var idx: Int = Std.int(this.l.x / 24.0) + Std.int(this.lastStable.y / 24.0) * levelMap4.wid;
                    if (idx >= levelMap4.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot3: SpotFlags = levelMap4.fastSpots[idx];
                        flag6 = fastSpot3 != null && (31 < rpBit4 ? fastSpot3.high : fastSpot3.low) & (1 << rpBit4) != 0;
                    }
                } else {
                    flag6 = true;
                }
                if (flag6) {
                    var l7: PointLight = this.l;
                    l7.x = this.l.x;
                    l7.y = this.lastStable.y;
                    this.lastStable.x = this.l.x;
                } else {
                    var l8: PointLight = this.l;
                    l8.x = this.lastStable.x;
                    l8.y = this.lastStable.y;
                }
            }
        } else {
            var lastStable: tool.FPoint = this.lastStable;
            lastStable.x = this.l.x;
            lastStable.y = this.l.y;
        }
        this.l.shader.intensity = this.intensity * this.globalAlpha;
        if (this.core != null) {
            this.core.a = this.coreAlpha * this.globalAlpha;
            var core: HSpriteBE = this.core;
            core.x = this.l.x;
            core.y = this.l.y;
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
                var debug4: h2d.Graphics = this.debug;
                var lColor: h3d.Vector = this.l.color;
                var w2: Float = lColor.w;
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
                var n13: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
                var x2: Float = lColor.x;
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
                var color: Int = n13 | Std.int(x2_2 * 255.0 + 0.499) << 16;
                var y2: Float = lColor.y;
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
                var n15: Int = color | Std.int(y2_2 * 255.0 + 0.499) << 8;
                var z2: Float = lColor.z;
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
                debug4.lineStyle(cast 1, n15 | Std.int(z2_2 * 255.0 + 0.499) & 16777215, 0.3);
                this.debug.drawCircle(0.0, 0.0, this.l.range * this.l.shader.decayStart);
                var debug5: h2d.Graphics = this.debug;
                var lColor2: h3d.Vector = this.l.color;
                var w3: Float = lColor2.w;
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
                var n16: Int = Std.int(w3_2 * 255.0 + 0.499) << 24;
                var x3: Float = lColor2.x;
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
                var color2: Int = n16 | Std.int(x3_2 * 255.0 + 0.499) << 16;
                var y3: Float = lColor2.y;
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
                var n18: Int = color2 | Std.int(y3_2 * 255.0 + 0.499) << 8;
                var z3: Float = lColor2.z;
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
                debug5.beginFill(n18 | Std.int(z3_2 * 255.0 + 0.499) & 16777215, 0.05 + 0.3 * this.globalAlpha);
                var debug2: h2d.Graphics = this.debug;
                var lColor3: h3d.Vector = this.l.color;
                var w4: Float = lColor3.w;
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
                var n19: Int = Std.int(w4_2 * 255.0 + 0.499) << 24;
                var x4: Float = lColor3.x;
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
                var color3: Int = n19 | Std.int(x4_2 * 255.0 + 0.499) << 16;
                var y4: Float = lColor3.y;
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
                var n21: Int = color3 | Std.int(y4_2 * 255.0 + 0.499) << 8;
                var z4: Float = lColor3.z;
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
                debug2.lineStyle(cast 2, n21 | Std.int(z4_2 * 255.0 + 0.499) & 16777215, 0.9);
                this.debug.drawCircle(0.0, 0.0, this.l.range);
                this.debug.endFill();
                this.debug.lineStyle(cast 0);
                var debug6: h2d.Graphics = this.debug;
                var lColor4: h3d.Vector = this.l.color;
                var w5: Float = lColor4.w;
                var w5_2: Float;
                if (w5 < 0.0) {
                    w5_2 = 0.0;
                } else {
                    if (w5 > 1.0) {
                        w5_2 = 1.0;
                    } else {
                        w5_2 = w5;
                    }
                }
                var n22: Int = Std.int(w5_2 * 255.0 + 0.499) << 24;
                var x5: Float = lColor4.x;
                var x5_2: Float;
                if (x5 < 0.0) {
                    x5_2 = 0.0;
                } else {
                    if (x5 > 1.0) {
                        x5_2 = 1.0;
                    } else {
                        x5_2 = x5;
                    }
                }
                var color4: Int = n22 | Std.int(x5_2 * 255.0 + 0.499) << 16;
                var y5: Float = lColor4.y;
                var y5_2: Float;
                if (y5 < 0.0) {
                    y5_2 = 0.0;
                } else {
                    if (y5 > 1.0) {
                        y5_2 = 1.0;
                    } else {
                        y5_2 = y5;
                    }
                }
                var n24: Int = color4 | Std.int(y5_2 * 255.0 + 0.499) << 8;
                var z5: Float = lColor4.z;
                var z5_2: Float;
                if (z5 < 0.0) {
                    z5_2 = 0.0;
                } else {
                    if (z5 > 1.0) {
                        z5_2 = 1.0;
                    } else {
                        z5_2 = z5;
                    }
                }
                debug6.beginFill(n24 | Std.int(z5_2 * 255.0 + 0.499) & 16777215, 0.8);
                this.debug.drawCircle(0.0, 0.0, 4.0);
                this.debug.endFill();
            }
            var debug7: h2d.Graphics = this.debug;
            debug7.x = this.l.x;
            debug7.y = this.l.y;
        }
    }

    public function setConf(kind: String): Void {
        this.level.lDisp.applyLightConf(this.l, kind);
        var shaderIntensity__: Float = this.l.shader.intensity;
        this.invalidateDebug = true;
        this.l.shader.intensity = shaderIntensity__ * this.globalAlpha;
        this.intensity = shaderIntensity__;
    }

    public dynamic function onUpdate(): Void {
    }
}
