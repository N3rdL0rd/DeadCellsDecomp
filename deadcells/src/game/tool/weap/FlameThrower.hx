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
                    var owner11: en.Hero = this.owner;
                    var is2: Bool = Std.is(e2, en.inter.Door);
                    var flag14: Bool;
                    if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                        flag14 = false;
                    } else {
                        var levelMap: LevelMap = (owner11._level == null ? null : owner11._level.map);
                        var e1Cx15: Int = e2.cx;
                        var e1Cy15: Int = e2.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                            var wid4: Int = levelMap.wid;
                            flag14 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                        } else {
                            flag14 = true;
                        }
                    }
                    var flag15: Bool;
                    if (flag14) {
                        var e1Cx16: Int = e2.cx;
                        var leftECx: Int = e2.cx - 1;
                        var e1Cy16: Int = e2.cy;
                        flag15 = owner11.sightCheckCase(leftECx, e2.cy, (null : Null<Int>)) || owner11.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                    } else {
                        var cx16: Int = owner11.cx;
                        var cx17: Float = owner11.cx;
                        var xr9: Float = owner11.xr;
                        var cx: Int = Std.int((cx17 + owner11.xr) * 24.0 / 24.0);
                        var cy30: Int = owner11.cy;
                        var cy31: Float = owner11.cy;
                        var yr16: Float = owner11.yr;
                        var value60: Float = (cy31 + owner11.yr) * 24.0;
                        var hei9: Float = owner11.hei;
                        var n7: Int = Std.int((value60 - owner11.hei * 0.5) / 24.0);
                        var e1Cx17: Int = e2.cx;
                        var e1Cx18: Float = e2.cx;
                        var e1Xr8: Float = e2.xr;
                        var cx2: Int = Std.int((e1Cx18 + e2.xr) * 24.0 / 24.0);
                        var e1Cy17: Int = e2.cy;
                        var e1Cy18: Float = e2.cy;
                        var e1Yr8: Float = e2.yr;
                        var value61: Float = (e1Cy18 + e2.yr) * 24.0;
                        var e1Hei12: Float = e2.hei;
                        var n9: Int = Std.int((value61 - e2.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n10: Int = cx;
                            var n11: Int = n7;
                            var n12: Int = cx2;
                            var n3: Int = n9;
                            var levelMap2: LevelMap = (owner11._level == null ? null : owner11._level.map);
                            var levelMap3: LevelMap;
                            var collisions: Array<Int>;
                            var wid: Int;
                            var n13: Int;
                            var collision: Int;
                            var flag10: Bool;
                            if (cx >= 0 && cx < levelMap2.wid && n7 >= 0 && n7 < levelMap2.hei) {
                                var flag17: Bool;
                                if (cx >= 0 && cx < levelMap2.wid && n7 >= 0 && n7 < levelMap2.hei) {
                                    var wid2: Int = levelMap2.wid;
                                    flag17 = levelMap2.collisions[cx + n7 * levelMap2.wid] & 1 != 0;
                                } else {
                                    flag17 = true;
                                }
                                if (flag17) {
                                    var wid5: Int = levelMap2.wid;
                                    if (levelMap2.collisions[cx + n7 * levelMap2.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner11._level == null) {
                                                levelMap3 = null;
                                            } else {
                                                levelMap3 = owner11._level.map;
                                            }
                                            if (cx >= 0 && cx < levelMap3.wid && n7 >= 0 && n7 < levelMap3.hei) {
                                                collisions = cast levelMap3.collisions;
                                                wid = levelMap3.wid;
                                                n13 = cx + n7 * wid;
                                                collision = collisions[n13];
                                                flag10 = collision & 8 != 0
                                                    && (!levelMap3.hasColl(cx, n7 + 1) || cx >= 0 && cx < levelMap3.wid && n7 - 1 >= 0 && n7 - 1 < levelMap3.hei && levelMap3.collisions[cx + (n7 - 1) * levelMap3.wid] & 512 != 0);
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner11._level == null) {
                                        levelMap3 = null;
                                    } else {
                                        levelMap3 = owner11._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap3.wid && n7 >= 0 && n7 < levelMap3.hei) {
                                        collisions = cast levelMap3.collisions;
                                        wid = levelMap3.wid;
                                        n13 = cx + n7 * wid;
                                        collision = collisions[n13];
                                        flag10 = collision & 8 != 0
                                            && (!levelMap3.hasColl(cx, n7 + 1) || cx >= 0 && cx < levelMap3.wid && n7 - 1 >= 0 && n7 - 1 < levelMap3.hei && levelMap3.collisions[cx + (n7 - 1) * levelMap3.wid] & 512 != 0);
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            }
                            var flag11: Bool;
                            if (!flag10) {
                                var levelMap4: LevelMap = (owner11._level == null ? null : owner11._level.map);
                                var pickLimit2: Int = cast(pickLimit, Int);
                                var wid6: Int = levelMap4.wid;
                                var cellIdx: Int = cx + n7 * levelMap4.wid;
                                if (cellIdx >= levelMap4.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags> = cast levelMap4.fastSpots;
                                    var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                    flag11 = fastSpot != null
                                        && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0;
                                }
                            } else {
                                flag11 = true;
                            }
                            var flag19: Bool;
                            if (flag11) {
                                var levelMap5: LevelMap = (owner11._level == null ? null : owner11._level.map);
                                var levelMap6: LevelMap;
                                var collisions2: Array<Int>;
                                var wid17: Int;
                                var n15: Int;
                                var collision2: Int;
                                var flag12: Bool;
                                if (cx2 >= 0 && cx2 < levelMap5.wid && n9 >= 0 && n9 < levelMap5.hei) {
                                    var flag20: Bool;
                                    if (cx2 >= 0 && cx2 < levelMap5.wid && n9 >= 0 && n9 < levelMap5.hei) {
                                        var wid7: Int = levelMap5.wid;
                                        flag20 = levelMap5.collisions[cx2 + n9 * levelMap5.wid] & 1 != 0;
                                    } else {
                                        flag20 = true;
                                    }
                                    if (flag20) {
                                        var wid8: Int = levelMap5.wid;
                                        if (levelMap5.collisions[cx2 + n9 * levelMap5.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner11._level == null) {
                                                    levelMap6 = null;
                                                } else {
                                                    levelMap6 = owner11._level.map;
                                                }
                                                if (cx2 >= 0 && cx2 < levelMap6.wid && n9 >= 0 && n9 < levelMap6.hei) {
                                                    collisions2 = cast levelMap6.collisions;
                                                    wid17 = levelMap6.wid;
                                                    n15 = cx2 + n9 * wid17;
                                                    collision2 = collisions2[n15];
                                                    flag12 = collision2 & 8 != 0
                                                        && (!levelMap6.hasColl(cx2, n9 + 1) || cx2 >= 0 && cx2 < levelMap6.wid && n9 - 1 >= 0 && n9 - 1 < levelMap6.hei && levelMap6.collisions[cx2 + (n9 - 1) * levelMap6.wid] & 512 != 0);
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = true;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (owner11._level == null) {
                                            levelMap6 = null;
                                        } else {
                                            levelMap6 = owner11._level.map;
                                        }
                                        if (cx2 >= 0 && cx2 < levelMap6.wid && n9 >= 0 && n9 < levelMap6.hei) {
                                            collisions2 = cast levelMap6.collisions;
                                            wid17 = levelMap6.wid;
                                            n15 = cx2 + n9 * wid17;
                                            collision2 = collisions2[n15];
                                            flag12 = collision2 & 8 != 0
                                                && (!levelMap6.hasColl(cx2, n9 + 1) || cx2 >= 0 && cx2 < levelMap6.wid && n9 - 1 >= 0 && n9 - 1 < levelMap6.hei && levelMap6.collisions[cx2 + (n9 - 1) * levelMap6.wid] & 512 != 0);
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                }
                                var flag21: Bool;
                                if (!flag12) {
                                    var levelMap7: LevelMap = (owner11._level == null ? null : owner11._level.map);
                                    var pickLimit3: Int = cast(pickLimit, Int);
                                    var wid9: Int = levelMap7.wid;
                                    var cellIdx: Int = cx2 + n9 * levelMap7.wid;
                                    if (cellIdx >= levelMap7.fastSpots.length) {
                                        flag21 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags> = cast levelMap7.fastSpots;
                                        var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                        flag21 = fastSpot2 != null
                                            && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0;
                                    }
                                } else {
                                    flag21 = true;
                                }
                                flag19 = !flag21;
                            } else {
                                flag19 = true;
                            }
                            if (flag19) {
                                flag15 = false;
                            } else {
                                var diff: Int = n9 - n7;
                                var dx: Int = cx2 - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDx: Int = (dx < 0 ? -dx : dx);
                                var flag22: Bool = absDiff > absDx;
                                if (flag22) {
                                    n10 = n7;
                                    n11 = cx;
                                    n12 = n9;
                                    n3 = cx2;
                                }
                                if (n12 < n10) {
                                    var n21: Int = n10;
                                    n10 = n12;
                                    n12 = n21;
                                    var n22: Int = n11;
                                    n11 = n3;
                                    n3 = n22;
                                }
                                var diff2: Int = n12 - n10;
                                var diff3: Int = n3 - n11;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n27: Int = Math.floor(diff2 / 2.0);
                                var n2: Int = n11;
                                var n28: Int = (n11 < n3 ? 1 : -1);
                                var flag23: Bool = true;
                                if (flag22) {
                                    var n5: Int = n12 + 1;
                                    for (i in n10...n5) {
                                        var levelMap8: LevelMap = (owner11._level == null ? null : owner11._level.map);
                                        var levelMap9: LevelMap;
                                        var collisions3: Array<Int>;
                                        var wid18: Int;
                                        var n29: Int;
                                        var collision3: Int;
                                        var flag16: Bool;
                                        if (n2 >= 0 && n2 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var flag24: Bool;
                                            if (n2 >= 0 && n2 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                                var wid3: Int = levelMap8.wid;
                                                flag24 = levelMap8.collisions[n2 + i * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag24 = true;
                                            }
                                            if (flag24) {
                                                var wid10: Int = levelMap8.wid;
                                                if (levelMap8.collisions[n2 + i * levelMap8.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner11._level == null) {
                                                            levelMap9 = null;
                                                        } else {
                                                            levelMap9 = owner11._level.map;
                                                        }
                                                        if (n2 >= 0 && n2 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                            collisions3 = cast levelMap9.collisions;
                                                            wid18 = levelMap9.wid;
                                                            n29 = n2 + i * wid18;
                                                            collision3 = collisions3[n29];
                                                            flag16 = collision3 & 8 != 0
                                                                && (!levelMap9.hasColl(n2, i + 1) || n2 >= 0 && n2 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n2 + (i - 1) * levelMap9.wid] & 512 != 0);
                                                        } else {
                                                            flag16 = false;
                                                        }
                                                    } else {
                                                        flag16 = false;
                                                    }
                                                } else {
                                                    flag16 = true;
                                                }
                                            } else {
                                                flag16 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner11._level == null) {
                                                    levelMap9 = null;
                                                } else {
                                                    levelMap9 = owner11._level.map;
                                                }
                                                if (n2 >= 0 && n2 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                    collisions3 = cast levelMap9.collisions;
                                                    wid18 = levelMap9.wid;
                                                    n29 = n2 + i * wid18;
                                                    collision3 = collisions3[n29];
                                                    flag16 = collision3 & 8 != 0
                                                        && (!levelMap9.hasColl(n2, i + 1) || n2 >= 0 && n2 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n2 + (i - 1) * levelMap9.wid] & 512 != 0);
                                                } else {
                                                    flag16 = false;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        }
                                        var flag18: Bool;
                                        if (!flag16) {
                                            var levelMap10: LevelMap = (owner11._level == null ? null : owner11._level.map);
                                            var pickLimit4: Int = cast(pickLimit, Int);
                                            var wid11: Int = levelMap10.wid;
                                            var cellIdx: Int = n2 + i * levelMap10.wid;
                                            if (cellIdx >= levelMap10.fastSpots.length) {
                                                flag18 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags> = cast levelMap10.fastSpots;
                                                var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                                flag18 = fastSpot3 != null
                                                    && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0;
                                            }
                                        } else {
                                            flag18 = true;
                                        }
                                        if (!flag18) {
                                            flag23 = false;
                                            break;
                                        }
                                        var diff: Int = n27 - absDiff3;
                                        n27 = diff;
                                        if (diff < 0) {
                                            n2 += n28;
                                            n27 += diff2;
                                        }
                                    }
                                } else {
                                    var n32: Int = n12 + 1;
                                    for (i2 in n10...n32) {
                                        var levelMap11: LevelMap = (owner11._level == null ? null : owner11._level.map);
                                        var levelMap12: LevelMap;
                                        var collisions4: Array<Int>;
                                        var wid19: Int;
                                        var n33: Int;
                                        var collision4: Int;
                                        var flag25: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n2 >= 0 && n2 < levelMap11.hei) {
                                            var flag26: Bool;
                                            if (i2 >= 0 && i2 < levelMap11.wid && n2 >= 0 && n2 < levelMap11.hei) {
                                                var wid12: Int = levelMap11.wid;
                                                flag26 = levelMap11.collisions[i2 + n2 * levelMap11.wid] & 1 != 0;
                                            } else {
                                                flag26 = true;
                                            }
                                            if (flag26) {
                                                var wid13: Int = levelMap11.wid;
                                                if (levelMap11.collisions[i2 + n2 * levelMap11.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner11._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = owner11._level.map;
                                                        }
                                                        if (i2 >= 0 && i2 < levelMap12.wid && n2 >= 0 && n2 < levelMap12.hei) {
                                                            collisions4 = cast levelMap12.collisions;
                                                            wid19 = levelMap12.wid;
                                                            n33 = i2 + n2 * wid19;
                                                            collision4 = collisions4[n33];
                                                            flag25 = collision4 & 8 != 0
                                                                && (!levelMap12.hasColl(i2, n2 + 1) || i2 >= 0 && i2 < levelMap12.wid && n2 - 1 >= 0 && n2 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n2 - 1) * levelMap12.wid] & 512 != 0);
                                                        } else {
                                                            flag25 = false;
                                                        }
                                                    } else {
                                                        flag25 = false;
                                                    }
                                                } else {
                                                    flag25 = true;
                                                }
                                            } else {
                                                flag25 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner11._level == null) {
                                                    levelMap12 = null;
                                                } else {
                                                    levelMap12 = owner11._level.map;
                                                }
                                                if (i2 >= 0 && i2 < levelMap12.wid && n2 >= 0 && n2 < levelMap12.hei) {
                                                    collisions4 = cast levelMap12.collisions;
                                                    wid19 = levelMap12.wid;
                                                    n33 = i2 + n2 * wid19;
                                                    collision4 = collisions4[n33];
                                                    flag25 = collision4 & 8 != 0
                                                        && (!levelMap12.hasColl(i2, n2 + 1) || i2 >= 0 && i2 < levelMap12.wid && n2 - 1 >= 0 && n2 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n2 - 1) * levelMap12.wid] & 512 != 0);
                                                } else {
                                                    flag25 = false;
                                                }
                                            } else {
                                                flag25 = false;
                                            }
                                        }
                                        var flag27: Bool;
                                        if (!flag25) {
                                            var levelMap13: LevelMap = (owner11._level == null ? null : owner11._level.map);
                                            var pickLimit5: Int = cast(pickLimit, Int);
                                            var wid14: Int = levelMap13.wid;
                                            var cellIdx: Int = i2 + n2 * levelMap13.wid;
                                            if (cellIdx >= levelMap13.fastSpots.length) {
                                                flag27 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags> = cast levelMap13.fastSpots;
                                                var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                                flag27 = fastSpot4 != null
                                                    && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0;
                                            }
                                        } else {
                                            flag27 = true;
                                        }
                                        if (!flag27) {
                                            flag23 = false;
                                            break;
                                        }
                                        var diff: Int = n27 - absDiff3;
                                        n27 = diff;
                                        if (diff < 0) {
                                            n2 += n28;
                                            n27 += diff2;
                                        }
                                    }
                                }
                                flag15 = flag23;
                            }
                        } else {
                            var n36: Int = cx;
                            var n37: Int = n7;
                            var n38: Int = cx2;
                            var n39: Int = n9;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner11.isPositionEmptyWithoutOneWay : owner11.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay(cx, n7) && isPositionEmptyWithoutOneWay(cx2, n9)) {
                                var diff: Int = n9 - n7;
                                var dx: Int = cx2 - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDx: Int = (dx < 0 ? -dx : dx);
                                var flag28: Bool = absDiff > absDx;
                                if (flag28) {
                                    n36 = n7;
                                    n37 = cx;
                                    n38 = n9;
                                    n39 = cx2;
                                }
                                if (n38 < n36) {
                                    var n44: Int = n36;
                                    n36 = n38;
                                    n38 = n44;
                                    var n45: Int = n37;
                                    n37 = n39;
                                    n39 = n45;
                                }
                                var diff2: Int = n38 - n36;
                                var diff3: Int = n39 - n37;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n50: Int = Math.floor(diff2 / 2.0);
                                var n51: Int = n37;
                                var n52: Int = (n37 < n39 ? 1 : -1);
                                var flag29: Bool = true;
                                if (flag28) {
                                    var n53: Int = n38 + 1;
                                    for (i3 in n36...n53) {
                                        var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(n51, i3);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            flag29 = false;
                                            break;
                                        }
                                        var diff: Int = n50 - absDiff3;
                                        n50 = diff;
                                        if (diff < 0) {
                                            n51 += n52;
                                            n50 += diff2;
                                        }
                                    }
                                } else {
                                    var n55: Int = n38 + 1;
                                    for (i4 in n36...n55) {
                                        var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(i4, n51);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            flag29 = false;
                                            break;
                                        }
                                        var diff: Int = n50 - absDiff3;
                                        n50 = diff;
                                        if (diff < 0) {
                                            n51 += n52;
                                            n50 += diff2;
                                        }
                                    }
                                }
                                flag15 = flag29;
                            } else {
                                flag15 = false;
                            }
                        }
                    }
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
