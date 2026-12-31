// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;

class SnakeFang extends tool.Cooldown.Weapon {
    public var tpArea: tool.Area;
    public var tpSfx: hxd.res.Sound;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.tpArea = new tool.Area(cast(this.itemInf.props.width, Float) * 0.5 * 24.0, null);
        this.tpArea.setRelativePos(this.owner, cast(this.itemInf.props.range, Float) * 24.0, 0.0);
        var loader = hxd.Res.get_loader();
        this.tpSfx = (cast loader.loadCache("sfx/enm/enm_tp.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        this.owner.spr.get_anim().unsuspend();
        super.dynOnAttackAnim(s, cinf);
    }

    public override function onExecute(): Bool {
        var rtThis = this;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var ownerDir: Float = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var value: Float = ownerDir * propsBump;
        var left: Int;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value4: Float;
            if (owner2.get_pf() == null) {
                value4 = 0.0;
            } else {
                var value5: Float;
                value5 = owner2.cx + owner2.xr;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value6: Float;
                value6 = value5 - left;
                value4 = (value6 < 0.0 ? -value6 : value6);
            }
            if (value3 < value4) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var reset: tool.Team.TeamIterator;
        if (owner3._team == null) {
            reset = null;
        } else {
            var team: tool.Team = owner3._team;
            reset = team.opponentsIterator.reset(team);
        }
        var shortRangeOpponents: Array<Entity> = ([] : Array<Entity>);
        var value8: Float;

        for (item in reset.toArray()) {
            var area: tool.Area = (rtThis.areas != null ? rtThis.areas[rtThis.get_cycle()] : null);
            var flag: Bool;
            if (item.life <= 0 || item.destroyed) { flag = false; } else {
                if (item.useRectHitbox) {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var relativeTo23: Entity;
                            relativeTo23 = area.relativeTo;
                            value9 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value9 >= (item.cx + item.xr) * 24.0 - item.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value10: Float;
                            if (area.relativeTo == null) {
                                value10 = area.x;
                            } else {
                                var relativeTo24: Entity;
                                relativeTo24 = area.relativeTo;
                                value10 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value10 < (item.cx + item.xr) * 24.0 + item.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag4: Bool;
                        if (flag2) {
                            var value11: Float;
                            if (area.relativeTo == null) {
                                value11 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo25: Entity;
                                    relativeTo25 = area.relativeTo;
                                    value11 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = area.relativeTo;
                                    value11 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + area.y;
                                }
                            }
                            flag4 = value11 >= (item.cy + item.yr) * 24.0 - item.hei * 0.5 - item.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            var value12: Float;
                            if (area.relativeTo == null) {
                                value12 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo27: Entity;
                                    relativeTo27 = area.relativeTo;
                                    value12 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = area.relativeTo;
                                    value12 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + area.y;
                                }
                            }
                            flag = value12 < (item.cy + item.yr) * 24.0 - item.hei * 0.5 + item.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var relativeTo29: Entity;
                            relativeTo29 = area.relativeTo;
                            value13 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value13 >= (item.cx + item.xr) * 24.0 - item.radius - area.widPx * 0.5) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo30: Entity;
                                relativeTo30 = area.relativeTo;
                                value14 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag5 = value14 < (item.cx + item.xr) * 24.0 + item.radius + area.widPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo31: Entity;
                                    relativeTo31 = area.relativeTo;
                                    value15 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = area.relativeTo;
                                    value15 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + area.y;
                                }
                            }
                            flag6 = value15 >= (item.cy + item.yr) * 24.0 - item.hei * 0.5 - item.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo33: Entity;
                                    relativeTo33 = area.relativeTo;
                                    value16 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = area.relativeTo;
                                    value16 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + area.y;
                                }
                            }
                            flag = value16 < (item.cy + item.yr) * 24.0 - item.hei * 0.5 + item.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            value8 = area.x;
                        } else {
                            var relativeTo35: Entity;
                            relativeTo35 = area.relativeTo;
                            value8 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value17: Float;
                        if (area.relativeTo == null) {
                            value17 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo36: Entity;
                                relativeTo36 = area.relativeTo;
                                value17 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo37: Entity;
                                relativeTo37 = area.relativeTo;
                                value17 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + area.y;
                            }
                        }
                        var value18 = (item.cx + item.xr) * 24.0;
                        var value19: Float;
                        value19 = (item.cy + item.yr) * 24.0 - item.hei * 0.5;
                        flag = (value8 - value18) * (value8 - value18) + (value17 - value19) * (value17 - value19) <= (area.widPx / 24.0 * 24.0 * 0.5 + item.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + item.radius);
                    } else {
                        var value20: Float;
                        if (area.relativeTo == null) {
                            value20 = area.x;
                        } else {
                            var relativeTo38: Entity;
                            relativeTo38 = area.relativeTo;
                            value20 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if ((item.cx + item.xr) * 24.0 >= value20 - area.widPx * 0.5 - item.radius * 0.75) {
                            var value21: Float;
                            if (area.relativeTo == null) {
                                value21 = area.x;
                            } else {
                                var relativeTo39: Entity;
                                relativeTo39 = area.relativeTo;
                                value21 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag7 = (item.cx + item.xr) * 24.0 < value21 + area.widPx * 0.5 + item.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            var value22: Float;
                            if (area.relativeTo == null) {
                                value22 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo40: Entity;
                                    relativeTo40 = area.relativeTo;
                                    value22 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo41: Entity;
                                    relativeTo41 = area.relativeTo;
                                    value22 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + area.y;
                                }
                            }
                            flag8 = (item.cy + item.yr) * 24.0 - item.hei * 0.5 >= value22 - area.heiPx * 0.5 - item.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var value23: Float;
                            if (area.relativeTo == null) {
                                value23 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo42: Entity;
                                    relativeTo42 = area.relativeTo;
                                    value23 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo43: Entity;
                                    relativeTo43 = area.relativeTo;
                                    value23 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + area.y;
                                }
                            }
                            flag = (item.cy + item.yr) * 24.0 - item.hei * 0.5 < value23 + area.heiPx * 0.5 + item.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            var flag9: Bool;
            if (flag) {
                var owner4: en.Hero;
                owner4 = rtThis.owner;
                var value24: Float;
                if (item == null) {
                    value24 = 99999.0;
                } else {
                    var value25: Float;
                    if (item == null) {
                        value25 = 99999.0;
                    } else {
                        var rtFactor = 0.020833333333333332;
                        var value26: Float;
                        value26 = owner4.cx + owner4.xr - (item.cx + item.xr);
                        var value27: Float;
                        value27 = owner4.cy + owner4.yr - rtFactor * owner4.hei - (item.cy + item.yr - rtFactor * item.hei);
                        value25 = value26 * value26 + value27 * value27;
                    }
                    value24 = Math.sqrt(value25);
                }
                flag9 = value24 <= cast(rtThis.itemInf.props.distance, Float);
            } else {
                flag9 = false;
            }
            if (flag9) {
                shortRangeOpponents.push(item);
            }
        }
        var e: tool.Team.TeamIterator;
        if (shortRangeOpponents.length == 0) {
            var owner5: en.Hero = this.owner;
            var th: tool.TargetHelper = owner5._team.get_targetHelper().init(owner5);
            th.filterBySight(null, (null : Null<Int>));
            th.keepIf(function(e: Entity): Bool {
        var value7: Float;
        var relativeTo2: Entity;
        var value28: Float;
        var relativeTo3: Entity;

        var left: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;

        var value29: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var value30: Float;
        var relativeTo8: Entity;
        var value31: Float;
        var relativeTo9: Entity;

        var value32: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;

        var value33: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var value2: Float;
        var relativeTo14: Entity;
        var value34: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;

        var value8: Float;
        var relativeTo17: Entity;
        var value35: Float;
        var relativeTo18: Entity;

        var value36: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;

        var value37: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var arg0TpArea: tool.Area = rtThis.tpArea;
        if (e.life <= 0 || e.destroyed) return false;
        if (e.useRectHitbox) {
            if (arg0TpArea.isCircle) {
                if (arg0TpArea.relativeTo == null) {
                    value7 = arg0TpArea.x;
                } else {
                    relativeTo2 = arg0TpArea.relativeTo;
                    value7 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                }
                var flag3: Bool;
                if (value7 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                    if (arg0TpArea.relativeTo == null) {
                        value28 = arg0TpArea.x;
                    } else {
                        relativeTo3 = arg0TpArea.relativeTo;
                        value28 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    flag3 = value28 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                } else {
                    flag3 = false;
                }
                var flag10: Bool;
                if (flag3) {
                    if (arg0TpArea.relativeTo == null) {
                        left = arg0TpArea.y;
                    } else {
                        if (arg0TpArea.relativeTo.affects[0].length > 0) {
                            relativeTo4 = arg0TpArea.relativeTo;
                            left = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                        } else {
                            relativeTo5 = arg0TpArea.relativeTo;
                            left = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0TpArea.y;
                        }
                    }
                    flag10 = left >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                } else {
                    flag10 = false;
                }
                if (flag10) {
                    if (arg0TpArea.relativeTo == null) {
                        value29 = arg0TpArea.y;
                    } else {
                        if (arg0TpArea.relativeTo.affects[0].length > 0) {
                            relativeTo6 = arg0TpArea.relativeTo;
                            value29 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                        } else {
                            relativeTo7 = arg0TpArea.relativeTo;
                            value29 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0TpArea.y;
                        }
                    }
                    return value29 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                } else {
                    return false;
                }
            }
            if (arg0TpArea.relativeTo == null) {
                value30 = arg0TpArea.x;
            } else {
                relativeTo8 = arg0TpArea.relativeTo;
                value30 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
            }
            var flag11: Bool;
            if (value30 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx * 0.5) {
                if (arg0TpArea.relativeTo == null) {
                    value31 = arg0TpArea.x;
                } else {
                    relativeTo9 = arg0TpArea.relativeTo;
                    value31 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                }
                flag11 = value31 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx * 0.5;
            } else {
                flag11 = false;
            }
            var flag12: Bool;
            if (flag11) {
                if (arg0TpArea.relativeTo == null) {
                    value32 = arg0TpArea.y;
                } else {
                    if (arg0TpArea.relativeTo.affects[0].length > 0) {
                        relativeTo10 = arg0TpArea.relativeTo;
                        value32 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                    } else {
                        relativeTo11 = arg0TpArea.relativeTo;
                        value32 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0TpArea.y;
                    }
                }
                flag12 = value32 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.heiPx * 0.5;
            } else {
                flag12 = false;
            }
            if (flag12) {
                if (arg0TpArea.relativeTo == null) {
                    value33 = arg0TpArea.y;
                } else {
                    if (arg0TpArea.relativeTo.affects[0].length > 0) {
                        relativeTo12 = arg0TpArea.relativeTo;
                        value33 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                    } else {
                        relativeTo13 = arg0TpArea.relativeTo;
                        value33 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0TpArea.y;
                    }
                }
                return value33 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.heiPx * 0.5;
            } else {
                return false;
            }
        }
        if (arg0TpArea.isCircle) {
            if (arg0TpArea.relativeTo == null) {
                value2 = arg0TpArea.x;
            } else {
                relativeTo14 = arg0TpArea.relativeTo;
                value2 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
            }
            if (arg0TpArea.relativeTo == null) {
                value34 = arg0TpArea.y;
            } else {
                if (arg0TpArea.relativeTo.affects[0].length > 0) {
                    relativeTo15 = arg0TpArea.relativeTo;
                    value34 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                } else {
                    relativeTo16 = arg0TpArea.relativeTo;
                    value34 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0TpArea.y;
                }
            }
            var value38 = (e.cx + e.xr) * 24.0;
            var value39 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            return (value2 - value38) * (value2 - value38) + (value34 - value39) * (value34 - value39) <= (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
        }
        if (arg0TpArea.relativeTo == null) {
            value8 = arg0TpArea.x;
        } else {
            relativeTo17 = arg0TpArea.relativeTo;
            value8 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
        }
        var value18: Bool;
        if ((e.cx + e.xr) * 24.0 >= value8 - arg0TpArea.widPx * 0.5 - e.radius * 0.75) {
            if (arg0TpArea.relativeTo == null) {
                value35 = arg0TpArea.x;
            } else {
                relativeTo18 = arg0TpArea.relativeTo;
                value35 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
            }
            value18 = (e.cx + e.xr) * 24.0 < value35 + arg0TpArea.widPx * 0.5 + e.radius * 0.75;
        } else {
            value18 = false;
        }
        var flag13: Bool;
        if (value18) {
            if (arg0TpArea.relativeTo == null) {
                value36 = arg0TpArea.y;
            } else {
                if (arg0TpArea.relativeTo.affects[0].length > 0) {
                    relativeTo19 = arg0TpArea.relativeTo;
                    value36 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                } else {
                    relativeTo20 = arg0TpArea.relativeTo;
                    value36 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0TpArea.y;
                }
            }
            flag13 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value36 - arg0TpArea.heiPx * 0.5 - e.radius * 0.75;
        } else {
            flag13 = false;
        }
        if (flag13) {
            if (arg0TpArea.relativeTo == null) {
                value37 = arg0TpArea.y;
            } else {
                if (arg0TpArea.relativeTo.affects[0].length > 0) {
                    relativeTo21 = arg0TpArea.relativeTo;
                    value37 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                } else {
                    relativeTo22 = arg0TpArea.relativeTo;
                    value37 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0TpArea.y;
                }
            }
            return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value37 + arg0TpArea.heiPx * 0.5 + e.radius * 0.75;
        } else {
            return false;
        }
    });

            th.scoreDistance(this.tpArea.widPx / 24.0);
            var rtIndex = 0;
            th.currents.sort((var0: { var e: Entity; var out: Bool; var score: Float; }, var1: { var e: Entity; var out: Bool; var score: Float; }) -> -Reflect.compare(var0.score, var1.score));
            var entitys: Array<Entity> = ([] : Array<Entity>);
            for (value28 in th.currents) {
                if (!value28.out) {
                    entitys.push(value28.e);
                }
            }
            for (e1001 in entitys) {
                if (Std.is(e1001, en.Mob) && !(cast e1001 : en.Mob).hidden) {
                    this.teleportTo(e1001);
                    break;
                }
            }
        }
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var team2: tool.Team = owner6._team;
            e = team2.opponentsIterator.reset(team2);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!super.canHit(e1, null)) {
                continue;
            }
            this.hitFromWeapon(e1);
            anyHit = true;
        }
        if (anyHit) {
            var value40: Float = 60.0 * cast(this.itemInf.props.duration2, Float);
            this.owner.spr.get_anim().suspendForF(value40);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, e.countAffect(90) >= cast(this.itemInf.props.count, Int));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
            e.setAffectS(90, cast(this.itemInf.props.duration, Float), dotDmg, null);
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * 0.5, 0.0, null);
        }
    }

    public function teleportTo(e: Entity): Void {
        var x: Float = (e.cx + e.xr) * 24.0 - this.owner.dir * (e.radius + this.owner.radius);
        var y: Float = 0.0;
        y = (e.hei > 288.0 ? (e.cy + e.yr) * 24.0 - e.hei * 0.5 - 2.4000000000000004 : (e.cy + e.yr) * 24.0 - 2.4000000000000004);
        var tcx: Int = Std.int(x / 24.0);
        var tcy: Int = Std.int(y / 24.0);
        var txr: Float = (x - tcx * 24) / 24.0;
        var tyr: Float = (y - tcy * 24) / 24.0;
        var owner: en.Hero = this.owner;
        var dirToE: Int = (e == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
        if (this.owner._level.map.hasColl(tcx, tcy)) {
            if (!this.owner._level.map.hasColl(tcx, tcy - 1)) {
                tcy--;
            } else {
                if (this.owner._level.map.hasColl(tcx - dirToE, tcy)) {
                    return;
                }
                tcx -= dirToE;
                txr = 0.5 + 0.4 * dirToE;
            }
        }
        if (this.owner._level.map.hasColl(tcx, tcy + 1)) {
        } else {
            tcy++;
        }
        this.owner.setAffectS(13, super.get_curSkillInf().lockCtrlAfter);
        var t: h2d.Tile = this.owner.spr.lib.getTile(super.get_curSkillInf().animId, super.get_curSkillInf().hitFrame - 1, (null : libs.heaps.slib.TileFlipMode)).clone();
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(t.height);
        var s: tool.OnionSkin = tool.OnionSkin.fromEntity(this.owner, null, super.get_curSkillInf().props.color, 1.0, cast 1);
        s.offset(-this.owner.dir * cast(super.get_curSkillInf().props.limit, Float), 0.0);
        s.dx = this.owner.dir * 1.2;
        s.ds = 0.0;
        s.frict = 0.87;
        var previousEyeX: Float = this.owner.get_headX() + this.owner.dir * 24 * 1.0;
        var previousEyeY: Float = this.owner.get_headY();
        this.owner.safeTpTo(tcx, tcy, txr, tyr, true);
        Boot.ME.slowMo(0.1, 0.2, null, null);
        this.owner._level.fx.dash(this.owner, -this.owner.dir, cast(super.get_curSkillInf().props.color2, Int));
        this.owner._level.fx.entityTeleport(previousEyeX, previousEyeY, this.owner.get_headX(), this.owner.get_headY(), cast(super.get_curSkillInf().props.color2, Int), false, true, true);
        this.owner._level.lAudio.playEventOn(this.tpSfx, this.owner, 1.0, 1.0, null);
    }
}
