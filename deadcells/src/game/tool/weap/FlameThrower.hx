// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import light.PointLight;
import shader.PointLight as Pkg_shader_PointLight;
import tool.Cooldown.Weapon;
import en.Active;

class FlameThrower extends tool.Cooldown.Weapon {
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
            s.dynOnInterrupt = (this_) -> {
        this.dynOnInterrupt(s, this_);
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
        if (ownerCd.fastCheck.exists(1285554176)) {
            flag = true;
        } else {
            ownerCd._setF(1285554176, tickF, false);
            flag = false;
        }
        if (!flag) {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var enumParam: String;
                switch (item.kind) {
                    case Weapon(enumParam1655):
                        enumParam = enumParam1655;
                    case Active(enumParam1656):
                        enumParam = enumParam1656;
                    case Talisman(enumParam1657):
                        enumParam = enumParam1657;
                    case BagItem(enumParam1658):
                        enumParam = enumParam1658;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam1659):
                        enumParam = enumParam1659;
                    case PreciousLoot(enumParam1660):
                        enumParam = enumParam1660;
                    case Meta(enumParam1661):
                        enumParam = enumParam1661;
                    case Perk(enumParam1662):
                        enumParam = enumParam1662;
                    case Skin(enumParam1663):
                        enumParam = enumParam1663;
                    case Head(enumParam1664):
                        enumParam = enumParam1664;
                    case Aspect(enumParam1665):
                        enumParam = enumParam1665;
                    case BossRushStatueUnlock(enumParam1666):
                        enumParam = enumParam1666;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            var inf: Rows.ItemRow2 = item._itemData;
            if (ui.Console.ME.flags.exists("area")) {
                this.owner._level.fx.debugArea(((this.areas != null ? this.areas[super.get_cycle()] : null)), null);
            }
            var n: Int = Std.int(((this.areas != null ? this.areas[super.get_cycle()] : null)).widPx / 24.0);
            for (d in 2...n) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner4: en.Hero;
                owner4 = this.owner;
                if ((this.owner.sightCheckCase((this.owner.cx + this.owner.dir * d), this.owner.cy, (null : Null<Int>)))) {
                    this.owner._level.addAreaAffectS((this.owner.cx + this.owner.dir * d), this.owner.cy, cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), (Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item))) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
            }
            var owner9: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner9._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner9._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var flag2: Bool;
                if (e1.canBeHitBy(this.owner)) {
                    var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
                    var flag3: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (area.isCircle) {
                                var value: Float;
                                if (area.relativeTo == null) {
                                    value = area.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = area.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var relativeTo2: Entity;
                                    relativeTo2 = area.relativeTo;
                                    value = ((relativeTo3.cx + relativeTo3.xr) * 24.0) + area.x * area.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var widPx2: Float;
                                widPx2 = area.widPx;
                                var flag4: Bool;
                                if (value >= (((e1.cx + e1.xr) * 24.0) - e1.radius) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (area.relativeTo == null) {
                                        value2 = area.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = area.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var relativeTo5: Entity;
                                        relativeTo5 = area.relativeTo;
                                        value2 = ((relativeTo4.cx + relativeTo4.xr) * 24.0) + area.x * area.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var widPx3: Float;
                                    widPx3 = area.widPx;
                                    flag4 = value2 < (((e1.cx + e1.xr) * 24.0) + e1.radius) + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value3: Float;
                                    if (area.relativeTo == null) {
                                        value3 = area.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = area.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var relativeTo8: Entity;
                                            relativeTo8 = area.relativeTo;
                                            value3 = ((relativeTo7.cy + relativeTo7.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = area.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            value3 = ((relativeTo9.cy + relativeTo9.yr) * 24.0) - relativeTo9.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var widPx4: Float;
                                    widPx4 = area.widPx;
                                    flag5 = value3 >= ((((e1.cy + e1.yr) * 24.0) - e1.hei * 0.5) - e1.hei * 0.5) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value4: Float;
                                    if (area.relativeTo == null) {
                                        value4 = area.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = area.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var relativeTo12: Entity;
                                            relativeTo12 = area.relativeTo;
                                            value4 = ((relativeTo11.cy + relativeTo11.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = area.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var value5: Float;
                                            value5 = (relativeTo13.cy + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            value4 = value5 - relativeTo13.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var value6: Float;
                                    value6 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var value7: Float;
                                    value7 = value6 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var value8: Float;
                                    value8 = value7 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = area.widPx;
                                    flag3 = value4 < value8 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                var value9: Float;
                                if (area.relativeTo == null) {
                                    value9 = area.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = area.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var value10: Float;
                                    value10 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = area.relativeTo;
                                    value9 = value10 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var value11: Float;
                                value11 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var value12: Float;
                                value12 = value11 - e1.radius;
                                var widPx6: Float;
                                widPx6 = area.widPx;
                                var flag6: Bool;
                                if (value9 >= value12 - area.widPx * 0.5) {
                                    var value13: Float;
                                    if (area.relativeTo == null) {
                                        value13 = area.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = area.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var value14: Float;
                                        value14 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = area.relativeTo;
                                        value13 = value14 + area.x * area.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var value15: Float;
                                    value15 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var value16: Float;
                                    value16 = value15 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = area.widPx;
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
                                        var relativeTo18: Entity;
                                        relativeTo18 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = area.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var value18: Float;
                                            value18 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = area.relativeTo;
                                            value17 = value18 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = area.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var value19: Float;
                                            value19 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            value17 = value19 - relativeTo21.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var value20: Float;
                                    value20 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var value21: Float;
                                    value21 = value20 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var value22: Float;
                                    value22 = value21 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = area.heiPx;
                                    flag7 = value17 >= value22 - area.heiPx * 0.5;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value23: Float;
                                    if (area.relativeTo == null) {
                                        value23 = area.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = area.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var value24: Float;
                                            value24 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = area.relativeTo;
                                            value23 = value24 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = area.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var value25: Float;
                                            value25 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            value23 = value25 - relativeTo25.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var value26: Float;
                                    value26 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var value27: Float;
                                    value27 = value26 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var value28: Float;
                                    value28 = value27 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = area.heiPx;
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
                                    var relativeTo26: Entity;
                                    relativeTo26 = area.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var value30: Float;
                                    value30 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = area.relativeTo;
                                    value29 = value30 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var value31: Float;
                                if (area.relativeTo == null) {
                                    value31 = area.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = area.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var value32: Float;
                                        value32 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = area.relativeTo;
                                        value31 = value32 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = area.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var value33: Float;
                                        value33 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        value31 = value33 * 24.0 - relativeTo31.hei * 0.5 + area.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var value34: Float;
                                value34 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var value35: Float;
                                value35 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var value36: Float;
                                value36 = value35 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = area.widPx;
                                var value37: Float;
                                value37 = area.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var value38: Float;
                                value38 = value37 + e1.radius;
                                var widPx9: Float;
                                widPx9 = area.widPx;
                                var value39: Float;
                                value39 = area.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                flag3 = (value29 - value34) * (value29 - value34) + (value31 - value36) * (value31 - value36) <= value38 * (value39 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value40: Float;
                                if (area.relativeTo == null) {
                                    value40 = area.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = area.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var value41: Float;
                                    value41 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = area.relativeTo;
                                    value40 = value41 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var value42: Float;
                                value42 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = area.widPx;
                                var value43: Float;
                                value43 = value40 - area.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var flag8: Bool;
                                if (value42 >= value43 - e1.radius * 0.75) {
                                    var value44: Float;
                                    if (area.relativeTo == null) {
                                        value44 = area.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = area.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var value45: Float;
                                        value45 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = area.relativeTo;
                                        value44 = value45 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var value46: Float;
                                    value46 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = area.widPx;
                                    var value47: Float;
                                    value47 = value44 + area.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    flag8 = value46 * 24.0 < value47 + e1.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                var flag9: Bool;
                                if (flag8) {
                                    var value48: Float;
                                    if (area.relativeTo == null) {
                                        value48 = area.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = area.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var value49: Float;
                                            value49 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = area.relativeTo;
                                            value48 = value49 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = area.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var value50: Float;
                                            value50 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            value48 = value50 * 24.0 - relativeTo39.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var value51: Float;
                                    value51 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var value52: Float;
                                    value52 = value51 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = area.heiPx;
                                    var value53: Float;
                                    value53 = value48 - area.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    flag9 = value52 >= value53 - e1.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                                if (flag9) {
                                    var value54: Float;
                                    if (area.relativeTo == null) {
                                        value54 = area.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = area.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var value55: Float;
                                            value55 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = area.relativeTo;
                                            value54 = value55 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = area.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var value56: Float;
                                            value56 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            value54 = value56 * 24.0 - relativeTo43.hei * 0.5 + area.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var value57: Float;
                                    value57 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var value58: Float;
                                    value58 = value57 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = area.heiPx;
                                    var value59: Float;
                                    value59 = value54 + area.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e1.radius;
                                    flag3 = value58 < value59 + e1.radius * 0.75;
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
                    var owner11: en.Hero;
                    owner11 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var flag14: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        flag14 = false;
                    } else {
                        var levelMap: LevelMap = (owner11._level == null ? null : owner11._level.map);
                        var e1Cx15: Int;
                        e1Cx15 = e1.cx;
                        var e1Cy15: Int;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                            var wid4: Int;
                            wid4 = levelMap.wid;
                            flag14 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                        } else {
                            flag14 = true;
                        }
                    }
                    var flag15: Bool;
                    if (flag14) {
                        var e1Cx16: Int;
                        e1Cx16 = e1.cx;
                        var n4: Int;
                        n4 = e1.cx - 1;
                        var e1Cy16: Int;
                        e1Cy16 = e1.cy;
                        flag15 = owner11.sightCheckCase(n4, e1.cy, (null : Null<Int>)) || owner11.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                    } else {
                        var cx16: Int;
                        cx16 = owner11.cx;
                        var cx17: Float;
                        cx17 = owner11.cx;
                        var xr9: Float;
                        xr9 = owner11.xr;
                        var n6: Int;
                        n6 = Std.int((cx17 + owner11.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner11.cy;
                        var cy31: Float;
                        cy31 = owner11.cy;
                        var yr16: Float;
                        yr16 = owner11.yr;
                        var value60: Float;
                        value60 = (cy31 + owner11.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner11.hei;
                        var n7: Int;
                        n7 = Std.int((value60 - owner11.hei * 0.5) / 24.0);
                        var e1Cx17: Int;
                        e1Cx17 = e1.cx;
                        var e1Cx18: Float;
                        e1Cx18 = e1.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e1.xr;
                        var n8: Int;
                        n8 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        var e1Cy17: Int;
                        e1Cy17 = e1.cy;
                        var e1Cy18: Float;
                        e1Cy18 = e1.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e1.yr;
                        var value61: Float;
                        value61 = (e1Cy18 + e1.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e1.hei;
                        var n9: Int;
                        n9 = Std.int((value61 - e1.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n10: Int;
                            n10 = n6;
                            var n11: Int;
                            n11 = n7;
                            var n12: Int;
                            n12 = n8;
                            var n3: Int;
                            n3 = n9;
                            var levelMap2: LevelMap = (owner11._level == null ? null : owner11._level.map);
                            var levelMap3: LevelMap;
                            var collisions: Array<Int>;
                            var wid: Int;
                            var n13: Int;
                            var collision: Int;
                            var flag10: Bool;
                            if (n6 >= 0 && n6 < levelMap2.wid && n7 >= 0 && n7 < levelMap2.hei) {
                                var flag17: Bool;
                                if (n6 >= 0 && n6 < levelMap2.wid && n7 >= 0 && n7 < levelMap2.hei) {
                                    var wid2: Int;
                                    wid2 = levelMap2.wid;
                                    flag17 = levelMap2.collisions[n6 + n7 * levelMap2.wid] & 1 != 0;
                                } else {
                                    flag17 = true;
                                }
                                if (flag17) {
                                    var wid5: Int;
                                    wid5 = levelMap2.wid;
                                    if (levelMap2.collisions[n6 + n7 * levelMap2.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner11._level == null) {
                                                levelMap3 = null;
                                            } else {
                                                levelMap3 = owner11._level.map;
                                            }
                                            if (n6 >= 0 && n6 < levelMap3.wid && n7 >= 0 && n7 < levelMap3.hei) {
                                                collisions = cast levelMap3.collisions;
                                                wid = levelMap3.wid;
                                                n13 = n6 + n7 * wid;
                                                collision = collisions[n13];
                                                if (collision & 8 != 0) {
                                                    if (levelMap3.hasColl(n6, n7 + 1)) {
                                                        flag10 = n6 >= 0 && n6 < levelMap3.wid && n7 - 1 >= 0 && n7 - 1 < levelMap3.hei && levelMap3.collisions[n6 + (n7 - 1) * levelMap3.wid] & 512 != 0;
                                                    } else {
                                                        flag10 = true;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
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
                                    if (n6 >= 0 && n6 < levelMap3.wid && n7 >= 0 && n7 < levelMap3.hei) {
                                        collisions = cast levelMap3.collisions;
                                        wid = levelMap3.wid;
                                        n13 = n6 + n7 * wid;
                                        collision = collisions[n13];
                                        if (collision & 8 != 0) {
                                            if (levelMap3.hasColl(n6, n7 + 1)) {
                                                flag10 = n6 >= 0 && n6 < levelMap3.wid && n7 - 1 >= 0 && n7 - 1 < levelMap3.hei && levelMap3.collisions[n6 + (n7 - 1) * levelMap3.wid] & 512 != 0;
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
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
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid6: Int;
                                wid6 = levelMap4.wid;
                                var n14: Int;
                                n14 = n6 + n7 * levelMap4.wid;
                                if (n14 >= levelMap4.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast levelMap4.fastSpots;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap4.fastSpots[n14];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag11 = true; } else { flag11 = false; }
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
                                if (n8 >= 0 && n8 < levelMap5.wid && n9 >= 0 && n9 < levelMap5.hei) {
                                    var flag20: Bool;
                                    if (n8 >= 0 && n8 < levelMap5.wid && n9 >= 0 && n9 < levelMap5.hei) {
                                        var wid7: Int;
                                        wid7 = levelMap5.wid;
                                        flag20 = levelMap5.collisions[n8 + n9 * levelMap5.wid] & 1 != 0;
                                    } else {
                                        flag20 = true;
                                    }
                                    if (flag20) {
                                        var wid8: Int;
                                        wid8 = levelMap5.wid;
                                        if (levelMap5.collisions[n8 + n9 * levelMap5.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner11._level == null) {
                                                    levelMap6 = null;
                                                } else {
                                                    levelMap6 = owner11._level.map;
                                                }
                                                if (n8 >= 0 && n8 < levelMap6.wid && n9 >= 0 && n9 < levelMap6.hei) {
                                                    collisions2 = cast levelMap6.collisions;
                                                    wid17 = levelMap6.wid;
                                                    n15 = n8 + n9 * wid17;
                                                    collision2 = collisions2[n15];
                                                    if (collision2 & 8 != 0) {
                                                        if (levelMap6.hasColl(n8, n9 + 1)) {
                                                            flag12 = n8 >= 0 && n8 < levelMap6.wid && n9 - 1 >= 0 && n9 - 1 < levelMap6.hei && levelMap6.collisions[n8 + (n9 - 1) * levelMap6.wid] & 512 != 0;
                                                        } else {
                                                            flag12 = true;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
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
                                        if (n8 >= 0 && n8 < levelMap6.wid && n9 >= 0 && n9 < levelMap6.hei) {
                                            collisions2 = cast levelMap6.collisions;
                                            wid17 = levelMap6.wid;
                                            n15 = n8 + n9 * wid17;
                                            collision2 = collisions2[n15];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap6.hasColl(n8, n9 + 1)) {
                                                    flag12 = n8 >= 0 && n8 < levelMap6.wid && n9 - 1 >= 0 && n9 - 1 < levelMap6.hei && levelMap6.collisions[n8 + (n9 - 1) * levelMap6.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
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
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    wid9 = levelMap7.wid;
                                    var n16: Int;
                                    n16 = n8 + n9 * levelMap7.wid;
                                    if (n16 >= levelMap7.fastSpots.length) {
                                        flag21 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast levelMap7.fastSpots;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap7.fastSpots[n16];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag21 = true; } else { flag21 = false; }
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
                                var n17: Int;
                                n17 = n9 - n7;
                                var n18: Int;
                                n18 = n8 - n6;
                                var n19: Int;
                                n19 = (n17 < 0 ? -n17 : n17);
                                var n20: Int;
                                n20 = (n18 < 0 ? -n18 : n18);
                                var flag22: Bool;
                                flag22 = n19 > n20;
                                if (flag22) {
                                    n10 = n7;
                                    n11 = n6;
                                    n12 = n9;
                                    n3 = n8;
                                }
                                if (n12 < n10) {
                                    var n21: Int;
                                    n21 = n10;
                                    n10 = n12;
                                    n12 = n21;
                                    var n22: Int;
                                    n22 = n11;
                                    n11 = n3;
                                    n3 = n22;
                                }
                                var n23: Int;
                                n23 = n12 - n10;
                                var n24: Int;
                                n24 = n3 - n11;
                                var n25: Int;
                                var n26: Int = (n24 < 0 ? -n24 : n24);
                                n25 = Math.floor(n26);
                                var n27: Int;
                                n27 = Math.floor(n23 / 2.0);
                                var n2: Int;
                                n2 = n11;
                                var n28: Int;
                                n28 = (n11 < n3 ? 1 : -1);
                                var flag23: Bool;
                                flag23 = true;
                                if (flag22) {
                                    var n5: Int;
                                    n5 = n12 + 1;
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
                                                var wid3: Int;
                                                wid3 = levelMap8.wid;
                                                flag24 = levelMap8.collisions[n2 + i * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag24 = true;
                                            }
                                            if (flag24) {
                                                var wid10: Int;
                                                wid10 = levelMap8.wid;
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
                                                            if (collision3 & 8 != 0) {
                                                                if (levelMap9.hasColl(n2, i + 1)) {
                                                                    flag16 = n2 >= 0 && n2 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n2 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                                } else {
                                                                    flag16 = true;
                                                                }
                                                            } else {
                                                                flag16 = false;
                                                            }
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
                                                    if (collision3 & 8 != 0) {
                                                        if (levelMap9.hasColl(n2, i + 1)) {
                                                            flag16 = n2 >= 0 && n2 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n2 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                        } else {
                                                            flag16 = true;
                                                        }
                                                    } else {
                                                        flag16 = false;
                                                    }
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
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            wid11 = levelMap10.wid;
                                            var n30: Int;
                                            n30 = n2 + i * levelMap10.wid;
                                            if (n30 >= levelMap10.fastSpots.length) {
                                                flag18 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast levelMap10.fastSpots;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap10.fastSpots[n30];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag18 = true; } else { flag18 = false; }
                                            }
                                        } else {
                                            flag18 = true;
                                        }
                                        if (!flag18) {
                                            flag23 = false;
                                            break;
                                        }
                                        var n31: Int;
                                        n31 = n27 - n25;
                                        n27 = n31;
                                        if (n31 < 0) {
                                            n2 += n28;
                                            n27 += n23;
                                        }
                                    }
                                } else {
                                    var n32: Int;
                                    n32 = n12 + 1;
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
                                                var wid12: Int;
                                                wid12 = levelMap11.wid;
                                                flag26 = levelMap11.collisions[i2 + n2 * levelMap11.wid] & 1 != 0;
                                            } else {
                                                flag26 = true;
                                            }
                                            if (flag26) {
                                                var wid13: Int;
                                                wid13 = levelMap11.wid;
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
                                                            if (collision4 & 8 != 0) {
                                                                if (levelMap12.hasColl(i2, n2 + 1)) {
                                                                    flag25 = i2 >= 0 && i2 < levelMap12.wid && n2 - 1 >= 0 && n2 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n2 - 1) * levelMap12.wid] & 512 != 0;
                                                                } else {
                                                                    flag25 = true;
                                                                }
                                                            } else {
                                                                flag25 = false;
                                                            }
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
                                                    if (collision4 & 8 != 0) {
                                                        if (levelMap12.hasColl(i2, n2 + 1)) {
                                                            flag25 = i2 >= 0 && i2 < levelMap12.wid && n2 - 1 >= 0 && n2 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n2 - 1) * levelMap12.wid] & 512 != 0;
                                                        } else {
                                                            flag25 = true;
                                                        }
                                                    } else {
                                                        flag25 = false;
                                                    }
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
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            wid14 = levelMap13.wid;
                                            var n34: Int;
                                            n34 = i2 + n2 * levelMap13.wid;
                                            if (n34 >= levelMap13.fastSpots.length) {
                                                flag27 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast levelMap13.fastSpots;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap13.fastSpots[n34];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag27 = true; } else { flag27 = false; }
                                            }
                                        } else {
                                            flag27 = true;
                                        }
                                        if (!flag27) {
                                            flag23 = false;
                                            break;
                                        }
                                        var n35: Int;
                                        n35 = n27 - n25;
                                        n27 = n35;
                                        if (n35 < 0) {
                                            n2 += n28;
                                            n27 += n23;
                                        }
                                    }
                                }
                                flag15 = flag23;
                            }
                        } else {
                            var n36: Int;
                            n36 = n6;
                            var n37: Int;
                            n37 = n7;
                            var n38: Int;
                            n38 = n8;
                            var n39: Int;
                            n39 = n9;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner11.isPositionEmptyWithoutOneWay : owner11.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay(n6, n7) && isPositionEmptyWithoutOneWay(n8, n9)) {
                                var n40: Int;
                                n40 = n9 - n7;
                                var n41: Int;
                                n41 = n8 - n6;
                                var n42: Int;
                                n42 = (n40 < 0 ? -n40 : n40);
                                var n43: Int;
                                n43 = (n41 < 0 ? -n41 : n41);
                                var flag28: Bool;
                                flag28 = n42 > n43;
                                if (flag28) {
                                    n36 = n7;
                                    n37 = n6;
                                    n38 = n9;
                                    n39 = n8;
                                }
                                if (n38 < n36) {
                                    var n44: Int;
                                    n44 = n36;
                                    n36 = n38;
                                    n38 = n44;
                                    var n45: Int;
                                    n45 = n37;
                                    n37 = n39;
                                    n39 = n45;
                                }
                                var n46: Int;
                                n46 = n38 - n36;
                                var n47: Int;
                                n47 = n39 - n37;
                                var n48: Int;
                                var n49: Int = (n47 < 0 ? -n47 : n47);
                                n48 = Math.floor(n49);
                                var n50: Int;
                                n50 = Math.floor(n46 / 2.0);
                                var n51: Int;
                                n51 = n37;
                                var n52: Int;
                                n52 = (n37 < n39 ? 1 : -1);
                                var flag29: Bool;
                                flag29 = true;
                                if (flag28) {
                                    var n53: Int;
                                    n53 = n38 + 1;
                                    for (i3 in n36...n53) {
                                        var flag30: Bool;
                                        flag30 = isPositionEmptyWithoutOneWay(n51, i3);
                                        if (!flag30) {
                                            flag29 = false;
                                            break;
                                        }
                                        var n54: Int;
                                        n54 = n50 - n48;
                                        n50 = n54;
                                        if (n54 < 0) {
                                            n51 += n52;
                                            n50 += n46;
                                        }
                                    }
                                } else {
                                    var n55: Int;
                                    n55 = n38 + 1;
                                    for (i4 in n36...n55) {
                                        var flag31: Bool;
                                        flag31 = isPositionEmptyWithoutOneWay(i4, n51);
                                        if (!flag31) {
                                            flag29 = false;
                                            break;
                                        }
                                        var n56: Int;
                                        n56 = n50 - n48;
                                        n50 = n56;
                                        if (n56 < 0) {
                                            n51 += n52;
                                            n50 += n46;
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
                        var level2: pr.Level;
                        level2 = e1._level;
                        var map2: LevelMap;
                        map2 = e1._level.map;
                        var e1Cx19: Int;
                        e1Cx19 = e1.cx;
                        var e1Cy19: Int;
                        e1Cy19 = e1.cy;
                        var flag32: Bool;
                        if (e1Cx19 >= 0 && e1Cx19 < map2.wid && e1Cy19 >= 0 && e1Cy19 < map2.hei) {
                            var wid15: Int;
                            wid15 = map2.wid;
                            flag32 = map2.collisions[e1Cx19 + e1Cy19 * map2.wid] & 1 != 0;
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
                this.hitFromWeapon(e1);
            }
        }
        if (!this.owner.cd._hasSetF(1289748480, 0.03 * this.owner.cd.baseFps, false)) {
            this.owner._level.fx.burningHand(this.get_shootX(), this.get_shootY(), this.owner.dir);
            var dist: Int = 0;
            while (true) {
                var dist2: Float;
                dist2 = dist;
                var area2: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
                var widPx12: Float;
                widPx12 = area2.widPx;
                var flag33: Bool;
                if (dist2 < area2.widPx / 24.0) {
                    var owner12: en.Hero;
                    owner12 = this.owner;
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var owner13: en.Hero;
                    owner13 = this.owner;
                    var ownerCx: Int;
                    ownerCx = this.owner.cx;
                    var owner14: en.Hero;
                    owner14 = this.owner;
                    var n57: Int;
                    n57 = ownerCx + this.owner.dir * dist;
                    var owner15: en.Hero;
                    owner15 = this.owner;
                    var n58: Int;
                    n58 = this.owner.cy - 1;
                    var flag34: Bool;
                    if (n57 >= 0 && n57 < map3.wid && n58 >= 0 && n58 < map3.hei) {
                        var wid16: Int;
                        wid16 = map3.wid;
                        flag34 = map3.collisions[n57 + n58 * map3.wid] & 1 != 0;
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
        var value62: Float = (0.2 + Math.random() * 0.04999999999999999) * ownerCd4.baseFps;
        var flag35: Bool;
        if (ownerCd5.fastCheck.exists(1291845632)) {
            flag35 = true;
        } else {
            ownerCd5._setF(1291845632, value62, false);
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
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam95):
                    enumParam = enumParam95;
                case Active(enumParam96):
                    enumParam = enumParam96;
                case Talisman(enumParam97):
                    enumParam = enumParam97;
                case BagItem(enumParam98):
                    enumParam = enumParam98;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam99):
                    enumParam = enumParam99;
                case PreciousLoot(enumParam100):
                    enumParam = enumParam100;
                case Meta(enumParam101):
                    enumParam = enumParam101;
                case Perk(enumParam102):
                    enumParam = enumParam102;
                case Skin(enumParam103):
                    enumParam = enumParam103;
                case Head(enumParam104):
                    enumParam = enumParam104;
                case Aspect(enumParam105):
                    enumParam = enumParam105;
                case BossRushStatueUnlock(enumParam106):
                    enumParam = enumParam106;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.dmgType = DamageType.Fire;
        a.setTag(2, e.affects[94].length > 0);
        tool.atk.AttackUtils.hit(a, e);
        var flag: Bool;
        if (a.isSuccess()) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n: Int = 1287651328 | (e.__uid & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var value: Float = cast(super.get_curSkillInf().props.limit, Float) * ownerCd2.baseFps;
            var flag2: Bool;
            if (ownerCd.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                ownerCd._setF(n, value, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e, this);
            e.setAffectS(88, cast(inf.props.duration, Float), dotDmg, null);
        }
    }
}
