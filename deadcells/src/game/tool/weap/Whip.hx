// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;

class Whip extends tool.Weapon {
    public var r: Float;
    public var perfectArea: tool.Area;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2:en.Hero = this.owner;
        var ownerX:Float = (owner2.cx + owner2.xr) * 24.0;
        var ownerDir:Float = this.owner.dir;
        var area:tool.Area = this.areas != null ? this.areas[super.get_cycle()] : null;
        var hitX:Float = ownerX + ownerDir * area.widPx;
        var owner3:en.Hero = this.owner;
        var hitY:Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
        if (!this.hasBelmontSkin()) {
            this.owner._level.fx.whipHit(hitX, hitY, cast(super.get_curSkillInf().glowColor, Int));
        }
        this.r = 24.0 * cast(super.get_curSkillInf().props.range, Float);
        this.perfectArea = new tool.Area(this.r, null);
        this.perfectArea.setRelativePos(this.owner, (this.areas != null ? this.areas[super.get_cycle()] : null).widPx, 0.0);
        var anyHit:Bool = false;
        var owner5:en.Hero = this.owner;
        var e:tool.Team.TeamIterator = owner5._team == null ? null : owner5._team.opponentsIterator.reset(owner5._team);
        while (e.hasNext()) {
            var e:Entity = e.next();
            if (super.canHit(e, null) || this.canHitWith(e, this.perfectArea)) {
                this.hitFromWeapon(e);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public function hasBelmontSkin(): Bool {
        if (!this.owner.hasSkin(null, "RichterROB") && !this.owner.hasSkin(null, "Simon")) {
            return this.owner.hasSkin(null, "Trevor");
        }
        return true;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        this.r = 24.0 * cast(super.get_curSkillInf().props.range, Float);
        this.perfectArea = new tool.Area(this.r, null);
        this.perfectArea.setRelativePos(this.owner, (this.areas != null ? this.areas[super.get_cycle()] : null).widPx, 0.0);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(7);
        var pa: tool.Area = this.perfectArea;
        var flag: Bool;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (pa.isCircle) {
                    var value: Float;
                    if (pa.relativeTo == null) {
                        value = pa.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = pa.relativeTo;
                        value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var flag2: Bool;
                    if (value >= (e.cx + e.xr) * 24.0 - e.radius - pa.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value2: Float;
                        if (pa.relativeTo == null) {
                            value2 = pa.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = pa.relativeTo;
                            value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                        }
                        flag2 = value2 < (e.cx + e.xr) * 24.0 + e.radius + pa.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag2 = false;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        var value3: Float;
                        if (pa.relativeTo == null) {
                            value3 = pa.y;
                        } else {
                            if (pa.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = pa.relativeTo;
                                value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = pa.relativeTo;
                                value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + pa.y;
                            }
                        }
                        flag3 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - pa.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        var value4: Float;
                        if (pa.relativeTo == null) {
                            value4 = pa.y;
                        } else {
                            if (pa.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = pa.relativeTo;
                                value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = pa.relativeTo;
                                value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + pa.y;
                            }
                        }
                        flag = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + pa.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag = false;
                    }
                } else {
                    var value5: Float;
                    if (pa.relativeTo == null) {
                        value5 = pa.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = pa.relativeTo;
                        value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var flag4: Bool;
                    if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - pa.widPx * 0.5) {
                        var value6: Float;
                        if (pa.relativeTo == null) {
                            value6 = pa.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = pa.relativeTo;
                            value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                        }
                        flag4 = value6 < (e.cx + e.xr) * 24.0 + e.radius + pa.widPx * 0.5;
                    } else {
                        flag4 = false;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var value7: Float;
                        if (pa.relativeTo == null) {
                            value7 = pa.y;
                        } else {
                            if (pa.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = pa.relativeTo;
                                value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = pa.relativeTo;
                                value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + pa.y;
                            }
                        }
                        flag5 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - pa.heiPx * 0.5;
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        var value8: Float;
                        if (pa.relativeTo == null) {
                            value8 = pa.y;
                        } else {
                            if (pa.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = pa.relativeTo;
                                value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = pa.relativeTo;
                                value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + pa.y;
                            }
                        }
                        flag = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + pa.heiPx * 0.5;
                    } else {
                        flag = false;
                    }
                }
            } else {
                if (pa.isCircle) {
                    var value9: Float;
                    if (pa.relativeTo == null) {
                        value9 = pa.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = pa.relativeTo;
                        value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var value10: Float;
                    if (pa.relativeTo == null) {
                        value10 = pa.y;
                    } else {
                        if (pa.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = pa.relativeTo;
                            value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = pa.relativeTo;
                            value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + pa.y;
                        }
                    }
                    var eX: Float;
                    eX = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float;
                    eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    flag = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (pa.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (pa.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var value13: Float;
                    if (pa.relativeTo == null) {
                        value13 = pa.x;
                    } else {
                        var relativeTo17: Entity;
                        relativeTo17 = pa.relativeTo;
                        value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var flag6: Bool;
                    if ((e.cx + e.xr) * 24.0 >= value13 - pa.widPx * 0.5 - e.radius * 0.75) {
                        var value14: Float;
                        if (pa.relativeTo == null) {
                            value14 = pa.x;
                        } else {
                            var relativeTo18: Entity;
                            relativeTo18 = pa.relativeTo;
                            value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                        }
                        flag6 = (e.cx + e.xr) * 24.0 < value14 + pa.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag6 = false;
                    }
                    var flag7: Bool;
                    if (flag6) {
                        var value15: Float;
                        if (pa.relativeTo == null) {
                            value15 = pa.y;
                        } else {
                            if (pa.relativeTo.affects[0].length > 0) {
                                var relativeTo19: Entity;
                                relativeTo19 = pa.relativeTo;
                                value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo20: Entity;
                                relativeTo20 = pa.relativeTo;
                                value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + pa.y;
                            }
                        }
                        flag7 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - pa.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        flag7 = false;
                    }
                    if (flag7) {
                        var value16: Float;
                        if (pa.relativeTo == null) {
                            value16 = pa.y;
                        } else {
                            if (pa.relativeTo.affects[0].length > 0) {
                                var relativeTo21: Entity;
                                relativeTo21 = pa.relativeTo;
                                value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = pa.relativeTo;
                                value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + pa.y;
                            }
                        }
                        flag = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + pa.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag = false;
                    }
                }
            }
        } else {
            flag = false;
        }
        atk.setTag(2, flag);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var value17: Float = atk.dirSourceToTarget() * 0.1 * e.getDiminishingFactor(54, 3, 6, null);
            e.bump(value17, 0.0, null);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        var animId: String = cinf.animId;
        if (this.hasBelmontSkin()) {
            animId = cinf.props.altAnim;
        }
        if (animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(animId, null, null).stopOnLastFrame();
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                cinfAnimSpd2 = 1.0;
            }
            var speed: Float = cinfAnimSpd2 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = speed;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        var customId: String = null;
        if (this.hasBelmontSkin()) {
            customId = cinf.props.hitFx;
        }
        if (cinf.fxId != null || customId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), customId, null, null);
        }
    }

    public function canHitWith(e: Entity, area: tool.Area): Bool {
        var flag: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            flag = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && area != null) {
            if (e.life <= 0 || e.destroyed) {
                flag2 = false;
            } else {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var areaRelativeTo: Entity;
                            areaRelativeTo = area.relativeTo;
                            value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag3: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag3 = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    value4 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    value4 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                }
                            }
                            flag4 = value4 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo5: Entity;
                                    areaRelativeTo5 = area.relativeTo;
                                    value5 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    value5 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value5 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var areaRelativeTo7: Entity;
                            areaRelativeTo7 = area.relativeTo;
                            value6 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value6 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.x;
                            } else {
                                var areaRelativeTo8: Entity;
                                areaRelativeTo8 = area.relativeTo;
                                value7 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag5 = value7 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    value8 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    value8 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            flag6 = value8 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value9: Float;
                            if (area.relativeTo == null) {
                                value9 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    value9 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    value9 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value9 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value3: Float;
                        if (area.relativeTo == null) {
                            value3 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            value3 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var eX: Float;
                        eX = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float;
                        eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag2 = (value3 - eX) * (value3 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var areaRelativeTo16: Entity;
                            areaRelativeTo16 = area.relativeTo;
                            value13 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag8: Bool;
                        if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var areaRelativeTo17: Entity;
                                areaRelativeTo17 = area.relativeTo;
                                value14 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag8 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        var flag9: Bool;
                        if (flag8) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    value15 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo19: Entity;
                                    areaRelativeTo19 = area.relativeTo;
                                    value15 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                }
                            }
                            flag9 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    value16 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo21: Entity;
                                    areaRelativeTo21 = area.relativeTo;
                                    value16 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            }
        } else {
            flag2 = false;
        }
        if (flag2 && e.canBeHit()) {
            var levelMap: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!levelMap.hasColl(eCx, eCy)) {
        var owner3: Entity;
        var flag10: Bool;
        var n2: Null<Int>;
        var owner: Entity;
        var hasColl: Bool;
            owner3 = this.owner;
            flag10 = false;
            n2 = null;
            owner = owner3;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                hasColl = levelMap.hasColl(eCx2, eCy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var ownerCx: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
        var ownerCenterCy: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n2 != null) {
            var n7: Int = ownerCx;
            var n8: Int = ownerCenterCy;
            var n9: Int = eCx;
            var n10: Int = eCenterCy;
            var levelMap3: LevelMap = (owner3._level == null ? null : owner3._level.map);
            var levelMap2: LevelMap;
            var flag7: Bool;
            if (!(ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) || levelMap3.hasColl(ownerCx, ownerCenterCy) && levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 4 == 0) {
                if (flag10) {
                    levelMap2 = (owner3._level == null ? null : owner3._level.map);
                    var rtIndex = ownerCenterCy - 1;
                    flag7 = ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei && (levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 8 != 0 && (!(levelMap2.hasColl(ownerCx, ownerCenterCy + 1)) || ownerCx >= 0 && ownerCx < levelMap2.wid && rtIndex >= 0 && rtIndex < levelMap2.hei && levelMap2.collisions[ownerCx + (rtIndex) * levelMap2.wid] & 512 != 0));
                } else {
                    flag7 = false;
                }
            } else {
                flag7 = true;
            }
            var flag11: Bool;
            if (!flag7) {
                var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var n11: Int;
                n11 = cast(n2, Int);
                var cellIdx: Int;
                cellIdx = ownerCx + ownerCenterCy * levelMap4.wid;
                if (cellIdx >= levelMap4.fastSpots.length) {
                    flag11 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[cellIdx];
                    if (fastSpot != null && (n11 > 31 ? fastSpot.high : fastSpot.low) & 1 << n11 != 0) { flag11 = true; } else { flag11 = false; }
                }
            } else {
                flag11 = true;
            }
            var flag12: Bool;
            if (flag11) {
                var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var levelMap6: LevelMap;
                var flag13: Bool;
                if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                    if (flag10) {
                        levelMap6 = (owner3._level == null ? null : owner3._level.map);
                        var rtIndex = eCenterCy - 1;
                        flag13 = eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei && (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0 && (!(levelMap6.hasColl(eCx, eCenterCy + 1)) || eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0));
                    } else {
                        flag13 = false;
                    }
                } else {
                    flag13 = true;
                }
                var flag14: Bool;
                if (!flag13) {
                    var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var n13: Int;
                    n13 = cast(n2, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap7.wid;
                    if (cellIdx >= levelMap7.fastSpots.length) {
                        flag14 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag14 = true; } else { flag14 = false; }
                    }
                } else {
                    flag14 = true;
                }
                flag12 = !flag14;
            } else {
                flag12 = true;
            }
            if (flag12) {
                return false;
            }
            var diff: Int = eCenterCy - ownerCenterCy;
            var diff2: Int = eCx - ownerCx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag15: Bool = absDiff > absDiff2;
            if (flag15) {
                n7 = ownerCenterCy;
                n8 = ownerCx;
                n9 = eCenterCy;
                n10 = eCx;
            }
            if (n9 < n7) {
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
                var n20: Int;
                n20 = n8;
                n8 = n10;
                n10 = n20;
            }
            var diff3: Int = n9 - n7;
            var diff4: Int = n10 - n8;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n25: Int = Math.floor(diff3 / 2.0);
            var n: Int = n8;
            var n26: Int = (n8 < n10 ? 1 : -1);
            var result: Bool = true;
            if (flag15) {
                for (i in n7...n9 + 1) {
                    var levelMap8: LevelMap = (owner._level == null ? null : owner._level.map);
                    var levelMap9: LevelMap;
                    var flag16: Bool;
                    if (!(n >= 0 && n < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n >= 0 && n < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n + i * levelMap8.wid] & 4 == 0) {
                        if (flag10) {
                            levelMap9 = (owner._level == null ? null : owner._level.map);
                            var rtIndex = i - 1;
                            flag16 = n >= 0 && n < levelMap9.wid && i >= 0 && i < levelMap9.hei && (levelMap9.collisions[n + i * levelMap9.wid] & 8 != 0 && (!(levelMap9.hasColl(n, i + 1)) || n >= 0 && n < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n + (rtIndex) * levelMap9.wid] & 512 != 0));
                        } else {
                            flag16 = false;
                        }
                    } else {
                        flag16 = true;
                    }
                    var flag17: Bool;
                    if (!flag16) {
                        var levelMap10: LevelMap = (owner._level == null ? null : owner._level.map);
                        var n27: Int;
                        n27 = cast(n2, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n + i * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            flag17 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag17 = true; } else { flag17 = false; }
                        }
                    } else {
                        flag17 = true;
                    }
                    if (!flag17) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n25 - absDiff4;
                    n25 = diff;
                    if (diff < 0) {
                        n += n26;
                        n25 += diff3;
                    }
                }
            } else {
                for (i2 in n7...n9 + 1) {
                    var levelMap11: LevelMap = (owner._level == null ? null : owner._level.map);
                    var levelMap12: LevelMap;
                    var flag18: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n >= 0 && n < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n >= 0 && n < levelMap11.hei ? levelMap11.collisions[i2 + n * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n * levelMap11.wid] & 4 == 0) {
                        if (flag10) {
                            levelMap12 = (owner._level == null ? null : owner._level.map);
                            var rtIndex = n - 1;
                            flag18 = i2 >= 0 && i2 < levelMap12.wid && n >= 0 && n < levelMap12.hei && (levelMap12.collisions[i2 + n * levelMap12.wid] & 8 != 0 && (!(levelMap12.hasColl(i2, n + 1)) || i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0));
                        } else {
                            flag18 = false;
                        }
                    } else {
                        flag18 = true;
                    }
                    var flag19: Bool;
                    if (!flag18) {
                        var levelMap13: LevelMap = (owner._level == null ? null : owner._level.map);
                        var n30: Int;
                        n30 = cast(n2, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n * levelMap13.wid;
                        if (cellIdx >= levelMap13.fastSpots.length) {
                            flag19 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag19 = true; } else { flag19 = false; }
                        }
                    } else {
                        flag19 = true;
                    }
                    if (!flag19) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n25 - absDiff4;
                    n25 = diff;
                    if (diff < 0) {
                        n += n26;
                        n25 += diff3;
                    }
                }
            }
            return result;
        }
        var n33: Int = ownerCx;
        var n34: Int = ownerCenterCy;
        var n35: Int = eCx;
        var n36: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag10 ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - ownerCenterCy;
            diff = eCx - ownerCx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag20: Bool = absDiff4 > absDiff;
        if (flag20) {
            n33 = ownerCenterCy;
            n34 = ownerCx;
            n35 = eCenterCy;
            n36 = eCx;
        }
        if (n35 < n33) {
            var n41: Int = n33;
            n33 = n35;
            n35 = n41;
            var n42: Int = n34;
            n34 = n36;
            n36 = n42;
        }
        var diff2: Int = n35 - n33;
        var diff3: Int = n36 - n34;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n47: Int = Math.floor(diff2 / 2.0);
        var n48: Int = n34;
        var n49: Int = (n34 < n36 ? 1 : -1);
        var result2: Bool = true;
        if (flag20) {
            for (i3 in n33...n35 + 1) {
                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n47 - absDiff3;
                n47 = diff;
                if (diff < 0) {
                    n48 += n49;
                    n47 += diff2;
                }
            }
        } else {
            for (i4 in n33...n35 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n47 - absDiff3;
                n47 = diff;
                if (diff < 0) {
                    n48 += n49;
                    n47 += diff2;
                }
            }
        }
        return result2;
            }
            return true;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }
}
