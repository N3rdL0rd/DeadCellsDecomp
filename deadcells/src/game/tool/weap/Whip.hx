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
                        var relativeTo2: Entity = pa.relativeTo;
                        value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var flag2: Bool;
                    if (value >= (e.cx + e.xr) * 24.0 - e.radius - pa.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value2: Float;
                        if (pa.relativeTo == null) {
                            value2 = pa.x;
                        } else {
                            var relativeTo3: Entity = pa.relativeTo;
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
                                var relativeTo4: Entity = pa.relativeTo;
                                value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo5: Entity = pa.relativeTo;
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
                                var relativeTo6: Entity = pa.relativeTo;
                                value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo7: Entity = pa.relativeTo;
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
                        var relativeTo8: Entity = pa.relativeTo;
                        value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var flag4: Bool;
                    if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - pa.widPx * 0.5) {
                        var value6: Float;
                        if (pa.relativeTo == null) {
                            value6 = pa.x;
                        } else {
                            var relativeTo9: Entity = pa.relativeTo;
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
                                var relativeTo10: Entity = pa.relativeTo;
                                value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo11: Entity = pa.relativeTo;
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
                                var relativeTo12: Entity = pa.relativeTo;
                                value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo13: Entity = pa.relativeTo;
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
                        var relativeTo14: Entity = pa.relativeTo;
                        value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var value10: Float;
                    if (pa.relativeTo == null) {
                        value10 = pa.y;
                    } else {
                        if (pa.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity = pa.relativeTo;
                            value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                        } else {
                            var relativeTo16: Entity = pa.relativeTo;
                            value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + pa.y;
                        }
                    }
                    var eX: Float = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    flag = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (pa.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (pa.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var value13: Float;
                    if (pa.relativeTo == null) {
                        value13 = pa.x;
                    } else {
                        var relativeTo17: Entity = pa.relativeTo;
                        value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + pa.x * pa.relativeTo.dir;
                    }
                    var flag6: Bool;
                    if ((e.cx + e.xr) * 24.0 >= value13 - pa.widPx * 0.5 - e.radius * 0.75) {
                        var value14: Float;
                        if (pa.relativeTo == null) {
                            value14 = pa.x;
                        } else {
                            var relativeTo18: Entity = pa.relativeTo;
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
                                var relativeTo19: Entity = pa.relativeTo;
                                value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo20: Entity = pa.relativeTo;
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
                                var relativeTo21: Entity = pa.relativeTo;
                                value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - pa.relativeTo.hei * 0.5 + pa.y;
                            } else {
                                var relativeTo22: Entity = pa.relativeTo;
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
                var cinfAnimSpd: Float = cast(cinf.animSpd, Float);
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
                            var areaRelativeTo: Entity = area.relativeTo;
                            value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag3: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var areaRelativeTo2: Entity = area.relativeTo;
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
                                    var areaRelativeTo3: Entity = area.relativeTo;
                                    value4 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo4: Entity = area.relativeTo;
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
                                    var areaRelativeTo5: Entity = area.relativeTo;
                                    value5 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6: Entity = area.relativeTo;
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
                            var areaRelativeTo7: Entity = area.relativeTo;
                            value6 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value6 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.x;
                            } else {
                                var areaRelativeTo8: Entity = area.relativeTo;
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
                                    var areaRelativeTo9: Entity = area.relativeTo;
                                    value8 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity = area.relativeTo;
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
                                    var areaRelativeTo11: Entity = area.relativeTo;
                                    value9 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity = area.relativeTo;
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
                            var areaRelativeTo13: Entity = area.relativeTo;
                            value3 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity = area.relativeTo;
                                value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity = area.relativeTo;
                                value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var eX: Float = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag2 = (value3 - eX) * (value3 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var areaRelativeTo16: Entity = area.relativeTo;
                            value13 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag8: Bool;
                        if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var areaRelativeTo17: Entity = area.relativeTo;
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
                                    var areaRelativeTo18: Entity = area.relativeTo;
                                    value15 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo19: Entity = area.relativeTo;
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
                                    var areaRelativeTo20: Entity = area.relativeTo;
                                    value16 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo21: Entity = area.relativeTo;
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
        var n2: Null<Int>;
        var owner: Entity;
            owner3 = this.owner;
            var flag10: Bool = false;
            n2 = null;
            owner = owner3;
            return owner3.sightCheck(e, flag10);
            }
            return true;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }
}
