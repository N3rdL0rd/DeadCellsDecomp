// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import light.PointLight;
import shader.PointLight as Pkg_shader_PointLight;
import tool.Weapon;
import en.Active;

class FlameThrower extends tool.Weapon {
    public var l: PointLight;
    public var firing: Bool = false;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.l = new PointLight(null);
        this.owner._level.scroller.addChildAt(this.l, Const.DP_ROOM_MAIN_FX);
        this.owner._level.lDisp.applyLightConf(this.l, "GenericFlashLight");
        this.l.visibilityGroup = 2;
        this.l.shader.decayStart = 0.4;
        this.l.setColor(16463872);
        this.l.set_range(192.0);
        this.disableSounds = true;
        for (s in this.skills) {
            s.dynOnChargeStart = function(): Void { s.playChargeSfx(null, null); };
            s.dynOnCharging = function(r: Float) {
        if (r < 1.0) {
            return;
        }
        this.executeAffixes();
        this.tick();
        if (!this.firing) {
            this.firing = true;
            this.playReleaseSfx(1.0, this.isFiring, true, 0.2, null);
            this.owner.weaponsManager.onWeaponExecute(this);
        }
    };
            s.dynOnInterrupt = (r) -> {
        this.dynOnInterrupt(s, r);
        this.firing = false;
        return;
    };
        }
    }

    public override function get_shootX(): Float {
        return this.owner.get_headX() + this.owner.dir * 3;
    }

    public override function get_shootY(): Float {
        return this.owner.get_headY();
    }

    public function isFiring(): Bool {
        if (this.firing) {
            return !this.destroyed;
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.firing) {
            var l2: PointLight = this.l;
            var x: Float = this.get_shootX() + this.owner.dir * 40;
            var shootY: Float = this.get_shootY();
            l2.x = x;
            l2.y = shootY;
            var l3: PointLight = this.l;
            var cur: Float = l3.shader.intensity;
            var target: Float = 2.0 + Math.random();
            l3.shader.intensity = cur + (target - this.l.shader.intensity) * 0.2;
        } else {
            var lShader: Pkg_shader_PointLight = this.l.shader;
            lShader.intensity *= 0.9;
        }
    }

    public function tick(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var tickF: Float = cast(super.get_curSkillInf().props.tick, Float) * ownerCd2.baseFps;
        var flag: Bool;
        if (ownerCd.has("fireThrowTick")) {
            flag = true;
        } else {
            ownerCd.setF("fireThrowTick", tickF, false);
            flag = false;
        }
        if (!flag) {
            var item: tool.InventItem = this.item;
            var inf: Data.Item = item.getItemData();
            if (ui.Console.ME.flags.exists("area")) {
                this.owner._level.fx.debugArea(((this.areas != null ? this.areas[super.get_cycle()] : null)), null);
            }
            var wid: Int = Std.int(((this.areas != null ? this.areas[super.get_cycle()] : null)).widPx / 24.0);
            for (d in 2...wid) {
                var owner2: en.Hero = this.owner;
                var owner3: en.Hero = this.owner;
                var owner4: en.Hero = this.owner;
                if ((this.owner.sightCheckCase((this.owner.cx + this.owner.dir * d), this.owner.cy, (null : Null<Int>)))) {
                    this.owner._level.addAreaAffectS((this.owner.cx + this.owner.dir * d), this.owner.cy, cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), (Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item))) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
            }
            var owner9: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner9._team == null) {
                e = null;
            } else {
                var team: tool.Team = owner9._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity = e.next();
                var flag2: Bool;
                if (e2.canBeHitBy(this.owner)) {
                    var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
                    var flag3: Bool;
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
                            if (area.isCircle) {
                                var value: Float;
                                if (area.relativeTo == null) {
                                    value = area.x;
                                } else {
                                    var relativeTo3: Entity = area.relativeTo;
                                    var cx2: Int = relativeTo3.cx;
                                    var xr2: Float = relativeTo3.xr;
                                    var relativeTo2: Entity = area.relativeTo;
                                    value = ((relativeTo3.cx + relativeTo3.xr) * 24.0) + area.x * area.relativeTo.dir;
                                }
                                var e1Cx: Int = e2.cx;
                                var e1Xr: Float = e2.xr;
                                var e1Radius: Float = e2.radius;
                                var widPx2: Float = area.widPx;
                                var flag4: Bool;
                                if (value >= (((e2.cx + e2.xr) * 24.0) - e2.radius) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (area.relativeTo == null) {
                                        value2 = area.x;
                                    } else {
                                        var relativeTo4: Entity = area.relativeTo;
                                        var cx4: Int = relativeTo4.cx;
                                        var xr3: Float = relativeTo4.xr;
                                        var relativeTo5: Entity = area.relativeTo;
                                        value2 = ((relativeTo4.cx + relativeTo4.xr) * 24.0) + area.x * area.relativeTo.dir;
                                    }
                                    var e1Cx3: Int = e2.cx;
                                    var e1Xr2: Float = e2.xr;
                                    var e1Radius2: Float = e2.radius;
                                    var widPx3: Float = area.widPx;
                                    flag4 = value2 < (((e2.cx + e2.xr) * 24.0) + e2.radius) + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value3: Float;
                                    if (area.relativeTo == null) {
                                        value3 = area.y;
                                    } else {
                                        var relativeTo6: Entity = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity = area.relativeTo;
                                            var cy2: Int = relativeTo7.cy;
                                            var yr2: Float = relativeTo7.yr;
                                            var relativeTo8: Entity = area.relativeTo;
                                            value3 = ((relativeTo7.cy + relativeTo7.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo9: Entity = area.relativeTo;
                                            var cy4: Int = relativeTo9.cy;
                                            var yr3: Float = relativeTo9.yr;
                                            var hei2: Float = relativeTo9.hei;
                                            value3 = ((relativeTo9.cy + relativeTo9.yr) * 24.0) - relativeTo9.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy: Int = e2.cy;
                                    var e1Yr: Float = e2.yr;
                                    var e1Hei: Float = e2.hei;
                                    var e1Hei2: Float = e2.hei;
                                    var widPx4: Float = area.widPx;
                                    flag5 = value3 >= ((((e2.cy + e2.yr) * 24.0) - e2.hei * 0.5) - e2.hei * 0.5) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value4: Float;
                                    if (area.relativeTo == null) {
                                        value4 = area.y;
                                    } else {
                                        var relativeTo10: Entity = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity = area.relativeTo;
                                            var cy6: Int = relativeTo11.cy;
                                            var yr4: Float = relativeTo11.yr;
                                            var relativeTo12: Entity = area.relativeTo;
                                            value4 = ((relativeTo11.cy + relativeTo11.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo13: Entity = area.relativeTo;
                                            var cy8: Int = relativeTo13.cy;
                                            var yr5: Float = relativeTo13.yr;
                                            var relativeToY: Float = (relativeTo13.cy + relativeTo13.yr) * 24.0;
                                            var hei3: Float = relativeTo13.hei;
                                            value4 = relativeToY - relativeTo13.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy3: Int = e2.cy;
                                    var e1Cy4: Float = e2.cy;
                                    var e1Yr2: Float = e2.yr;
                                    var value6: Float = (e1Cy4 + e2.yr) * 24.0;
                                    var e1Hei3: Float = e2.hei;
                                    var value7: Float = value6 - e2.hei * 0.5;
                                    var e1Hei4: Float = e2.hei;
                                    var value8: Float = value7 + e2.hei * 0.5;
                                    var widPx5: Float = area.widPx;
                                    flag3 = value4 < value8 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                var value9: Float;
                                if (area.relativeTo == null) {
                                    value9 = area.x;
                                } else {
                                    var relativeTo14: Entity = area.relativeTo;
                                    var cx6: Int = relativeTo14.cx;
                                    var cx7: Float = relativeTo14.cx;
                                    var xr4: Float = relativeTo14.xr;
                                    var value10: Float = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity = area.relativeTo;
                                    value9 = value10 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx5: Int = e2.cx;
                                var e1Cx6: Float = e2.cx;
                                var e1Xr3: Float = e2.xr;
                                var value11: Float = (e1Cx6 + e2.xr) * 24.0;
                                var e1Radius3: Float = e2.radius;
                                var diff: Float = value11 - e2.radius;
                                var widPx6: Float = area.widPx;
                                var flag6: Bool;
                                if (value9 >= diff - area.widPx * 0.5) {
                                    var value13: Float;
                                    if (area.relativeTo == null) {
                                        value13 = area.x;
                                    } else {
                                        var relativeTo16: Entity = area.relativeTo;
                                        var cx8: Int = relativeTo16.cx;
                                        var cx9: Float = relativeTo16.cx;
                                        var xr5: Float = relativeTo16.xr;
                                        var value14: Float = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity = area.relativeTo;
                                        value13 = value14 + area.x * area.relativeTo.dir;
                                    }
                                    var e1Cx7: Int = e2.cx;
                                    var e1Cx8: Float = e2.cx;
                                    var e1Xr4: Float = e2.xr;
                                    var value15: Float = (e1Cx8 + e2.xr) * 24.0;
                                    var e1Radius4: Float = e2.radius;
                                    var value16: Float = value15 + e2.radius;
                                    var widPx7: Float = area.widPx;
                                    flag6 = value13 < value16 + area.widPx * 0.5;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value17: Float;
                                    if (area.relativeTo == null) {
                                        value17 = area.y;
                                    } else {
                                        var relativeTo18: Entity = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = area.relativeTo;
                                            var cy10: Int = relativeTo19.cy;
                                            var cy11: Float = relativeTo19.cy;
                                            var yr6: Float = relativeTo19.yr;
                                            var value18: Float = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity = area.relativeTo;
                                            value17 = value18 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo21: Entity = area.relativeTo;
                                            var cy12: Int = relativeTo21.cy;
                                            var cy13: Float = relativeTo21.cy;
                                            var yr7: Float = relativeTo21.yr;
                                            var value19: Float = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float = relativeTo21.hei;
                                            value17 = value19 - relativeTo21.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy5: Int = e2.cy;
                                    var e1Cy6: Float = e2.cy;
                                    var e1Yr3: Float = e2.yr;
                                    var value20: Float = (e1Cy6 + e2.yr) * 24.0;
                                    var e1Hei5: Float = e2.hei;
                                    var value21: Float = value20 - e2.hei * 0.5;
                                    var e1Hei6: Float = e2.hei;
                                    var value22: Float = value21 - e2.hei * 0.5;
                                    var heiPx2: Float = area.heiPx;
                                    flag7 = value17 >= value22 - area.heiPx * 0.5;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value23: Float;
                                    if (area.relativeTo == null) {
                                        value23 = area.y;
                                    } else {
                                        var relativeTo22: Entity = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity = area.relativeTo;
                                            var cy14: Int = relativeTo23.cy;
                                            var cy15: Float = relativeTo23.cy;
                                            var yr8: Float = relativeTo23.yr;
                                            var value24: Float = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity = area.relativeTo;
                                            value23 = value24 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo25: Entity = area.relativeTo;
                                            var cy16: Int = relativeTo25.cy;
                                            var cy17: Float = relativeTo25.cy;
                                            var yr9: Float = relativeTo25.yr;
                                            var value25: Float = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float = relativeTo25.hei;
                                            value23 = value25 - relativeTo25.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy7: Int = e2.cy;
                                    var e1Cy8: Float = e2.cy;
                                    var e1Yr4: Float = e2.yr;
                                    var value26: Float = (e1Cy8 + e2.yr) * 24.0;
                                    var e1Hei7: Float = e2.hei;
                                    var value27: Float = value26 - e2.hei * 0.5;
                                    var e1Hei8: Float = e2.hei;
                                    var value28: Float = value27 + e2.hei * 0.5;
                                    var heiPx3: Float = area.heiPx;
                                    flag3 = value23 < value28 + area.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                            }
                        } else {
                            if (area.isCircle) {
                                var value29: Float;
                                if (area.relativeTo == null) {
                                    value29 = area.x;
                                } else {
                                    var relativeTo26: Entity = area.relativeTo;
                                    var cx10: Int = relativeTo26.cx;
                                    var cx11: Float = relativeTo26.cx;
                                    var xr6: Float = relativeTo26.xr;
                                    var value30: Float = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity = area.relativeTo;
                                    value29 = value30 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var value31: Float;
                                if (area.relativeTo == null) {
                                    value31 = area.y;
                                } else {
                                    var relativeTo28: Entity = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity = area.relativeTo;
                                        var cy18: Int = relativeTo29.cy;
                                        var cy19: Float = relativeTo29.cy;
                                        var yr10: Float = relativeTo29.yr;
                                        var value32: Float = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity = area.relativeTo;
                                        value31 = value32 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo31: Entity = area.relativeTo;
                                        var cy20: Int = relativeTo31.cy;
                                        var cy21: Float = relativeTo31.cy;
                                        var yr11: Float = relativeTo31.yr;
                                        var value33: Float = cy21 + relativeTo31.yr;
                                        var hei6: Float = relativeTo31.hei;
                                        value31 = value33 * 24.0 - relativeTo31.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cx9: Int = e2.cx;
                                var e1Cx10: Float = e2.cx;
                                var e1Xr5: Float = e2.xr;
                                var value34: Float = (e1Cx10 + e2.xr) * 24.0;
                                var e1Cy9: Int = e2.cy;
                                var e1Cy10: Float = e2.cy;
                                var e1Yr5: Float = e2.yr;
                                var value35: Float = (e1Cy10 + e2.yr) * 24.0;
                                var e1Hei9: Float = e2.hei;
                                var value36: Float = value35 - e2.hei * 0.5;
                                var widPx8: Float = area.widPx;
                                var value37: Float = area.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float = e2.radius;
                                var value38: Float = value37 + e2.radius;
                                var widPx9: Float = area.widPx;
                                var wid: Float = area.widPx / 24.0;
                                var e1Radius6: Float = e2.radius;
                                flag3 = (value29 - value34) * (value29 - value34) + (value31 - value36) * (value31 - value36) <= value38 * (wid * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value40: Float;
                                if (area.relativeTo == null) {
                                    value40 = area.x;
                                } else {
                                    var relativeTo32: Entity = area.relativeTo;
                                    var cx12: Int = relativeTo32.cx;
                                    var cx13: Float = relativeTo32.cx;
                                    var xr7: Float = relativeTo32.xr;
                                    var value41: Float = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity = area.relativeTo;
                                    value40 = value41 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx11: Int = e2.cx;
                                var e1Cx12: Float = e2.cx;
                                var e1Xr6: Float = e2.xr;
                                var value42: Float = (e1Cx12 + e2.xr) * 24.0;
                                var widPx10: Float = area.widPx;
                                var value43: Float = value40 - area.widPx * 0.5;
                                var e1Radius7: Float = e2.radius;
                                var flag8: Bool;
                                if (value42 >= value43 - e2.radius * 0.75) {
                                    var value44: Float;
                                    if (area.relativeTo == null) {
                                        value44 = area.x;
                                    } else {
                                        var relativeTo34: Entity = area.relativeTo;
                                        var cx14: Int = relativeTo34.cx;
                                        var cx15: Float = relativeTo34.cx;
                                        var xr8: Float = relativeTo34.xr;
                                        var value45: Float = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity = area.relativeTo;
                                        value44 = value45 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var e1Cx13: Int = e2.cx;
                                    var e1Cx14: Float = e2.cx;
                                    var e1Xr7: Float = e2.xr;
                                    var value46: Float = e1Cx14 + e2.xr;
                                    var widPx11: Float = area.widPx;
                                    var value47: Float = value44 + area.widPx * 0.5;
                                    var e1Radius8: Float = e2.radius;
                                    flag8 = value46 * 24.0 < value47 + e2.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                var flag9: Bool;
                                if (flag8) {
                                    var value48: Float;
                                    if (area.relativeTo == null) {
                                        value48 = area.y;
                                    } else {
                                        var relativeTo36: Entity = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity = area.relativeTo;
                                            var cy22: Int = relativeTo37.cy;
                                            var cy23: Float = relativeTo37.cy;
                                            var yr12: Float = relativeTo37.yr;
                                            var value49: Float = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity = area.relativeTo;
                                            value48 = value49 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo39: Entity = area.relativeTo;
                                            var cy24: Int = relativeTo39.cy;
                                            var cy25: Float = relativeTo39.cy;
                                            var yr13: Float = relativeTo39.yr;
                                            var value50: Float = cy25 + relativeTo39.yr;
                                            var hei7: Float = relativeTo39.hei;
                                            value48 = value50 * 24.0 - relativeTo39.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy11: Int = e2.cy;
                                    var e1Cy12: Float = e2.cy;
                                    var e1Yr6: Float = e2.yr;
                                    var value51: Float = (e1Cy12 + e2.yr) * 24.0;
                                    var e1Hei10: Float = e2.hei;
                                    var value52: Float = value51 - e2.hei * 0.5;
                                    var heiPx4: Float = area.heiPx;
                                    var value53: Float = value48 - area.heiPx * 0.5;
                                    var e1Radius9: Float = e2.radius;
                                    flag9 = value52 >= value53 - e2.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                                if (flag9) {
                                    var value54: Float;
                                    if (area.relativeTo == null) {
                                        value54 = area.y;
                                    } else {
                                        var relativeTo40: Entity = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity = area.relativeTo;
                                            var cy26: Int = relativeTo41.cy;
                                            var cy27: Float = relativeTo41.cy;
                                            var yr14: Float = relativeTo41.yr;
                                            var value55: Float = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity = area.relativeTo;
                                            value54 = value55 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo43: Entity = area.relativeTo;
                                            var cy28: Int = relativeTo43.cy;
                                            var cy29: Float = relativeTo43.cy;
                                            var yr15: Float = relativeTo43.yr;
                                            var value56: Float = cy29 + relativeTo43.yr;
                                            var hei8: Float = relativeTo43.hei;
                                            value54 = value56 * 24.0 - relativeTo43.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy13: Int = e2.cy;
                                    var e1Cy14: Float = e2.cy;
                                    var e1Yr7: Float = e2.yr;
                                    var value57: Float = (e1Cy14 + e2.yr) * 24.0;
                                    var e1Hei11: Float = e2.hei;
                                    var value58: Float = value57 - e2.hei * 0.5;
                                    var heiPx5: Float = area.heiPx;
                                    var value59: Float = value54 + area.heiPx * 0.5;
                                    var e1Radius10: Float = e2.radius;
                                    flag3 = value58 < value59 + e2.radius * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            }
                        }
                    } else {
                        flag3 = false;
                    }
                    flag2 = !flag3;
                } else {
                    flag2 = true;
                }
                var flag13: Bool;
                if (!flag2) {
                    var flag15: Bool;
                    flag15 = this.owner.sightCheck(e2, pickFlag);
                    if (!flag15) {
                        var level2: pr.Level = e2._level;
                        var levelMap: LevelMap = e2._level.map;
                        var e1Cx19: Int = e2.cx;
                        var e1Cy19: Int = e2.cy;
                        var flag32: Bool;
                        if (e1Cx19 >= 0 && e1Cx19 < levelMap.wid && e1Cy19 >= 0 && e1Cy19 < levelMap.hei) {
                            var wid15: Int = levelMap.wid;
                            flag32 = levelMap.collisions[e1Cx19 + e1Cy19 * levelMap.wid] & 1 != 0;
                        } else {
                            flag32 = true;
                        }
                        flag13 = !flag32;
                    } else {
                        flag13 = false;
                    }
                } else {
                    flag13 = true;
                }
                if (flag13) {
                    continue;
                }
                this.hitFromWeapon(e2);
            }
        }
        if (!this.owner.cd.hasSetF("fireThrowFx", 0.03 * this.owner.cd.baseFps, false)) {
            this.owner._level.fx.burningHand(this.get_shootX(), this.get_shootY(), this.owner.dir);
            var dist: Int = 0;
            while (true) {
                var dist2: Float = dist;
                var area2: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
                var widPx12: Float = area2.widPx;
                var flag33: Bool;
                if (dist2 < area2.widPx / 24.0) {
                    var owner12: en.Hero = this.owner;
                    var levelMap: LevelMap = this.owner._level.map;
                    var owner13: en.Hero = this.owner;
                    var ownerCx: Int = this.owner.cx;
                    var owner14: en.Hero = this.owner;
                    var n57: Int = ownerCx + this.owner.dir * dist;
                    var owner15: en.Hero = this.owner;
                    var aboveOwnerCy: Int = this.owner.cy - 1;
                    var flag34: Bool;
                    if (n57 >= 0 && n57 < levelMap.wid && aboveOwnerCy >= 0 && aboveOwnerCy < levelMap.hei) {
                        var wid16: Int = levelMap.wid;
                        flag34 = levelMap.collisions[n57 + aboveOwnerCy * levelMap.wid] & 1 != 0;
                    } else {
                        flag34 = true;
                    }
                    flag33 = !flag34;
                } else {
                    flag33 = false;
                }
                if (!flag33) {
                    break;
                }
                dist++;
            }
            if (dist > 1) {
                this.owner._level.fx.fireThrow(this.get_shootX() - this.owner.dir * 8, this.get_shootY(), this.owner.dir, dist * 24, this.owner);
            }
        }
        var ownerCd5: tool.Cooldown = this.owner.cd;
        var ownerCd4: tool.Cooldown = this.owner.cd;
        var rand: Float = (0.2 + Math.random() * 0.04999999999999999) * ownerCd4.baseFps;
        var flag35: Bool;
        if (ownerCd5.has("fireThrowLight")) {
            flag35 = true;
        } else {
            ownerCd5.setF("fireThrowLight", rand, false);
            flag35 = false;
        }
        if (!flag35) {
            var level3: pr.Level = this.owner._level;
            var shootX: Float = this.get_shootX();
            var ownerDir: Int = this.owner.dir;
            var value63: Float = Math.random() * 100.0;
            var l: FlashLight = FlashLight.create(level3, shootX + ownerDir * (20.0 + value63), this.get_shootY() + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 14225681, 24.0 * (4.0 + Math.random() * 2.0), 2.0 + Math.random(), 0.35 + Math.random() * 0.10000000000000003, null);
            l.light.shader.decayStart = 0.2;
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var item: tool.InventItem = this.item;
        var inf: Data.Item = item.getItemData();
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.dmgType = DamageType.Fire;
        a.setTag(2, e.affects[94].length > 0);
        tool.atk.AttackUtils.hit(a, e);
        var flag: Bool;
        if (a.isSuccess()) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n: Int = 1287651328 | (e.__uid & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var frames: Float = cast(super.get_curSkillInf().props.limit, Float) * ownerCd2.baseFps;
            flag = !ownerCd._hasSetF(n, frames, false);
        } else {
            flag = false;
        }
        if (flag) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e, this);
            e.setAffectS(88, cast(inf.props.duration, Float), dotDmg, null);
        }
    }
}
