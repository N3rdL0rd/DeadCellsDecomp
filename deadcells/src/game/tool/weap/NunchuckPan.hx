// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.Delayer;

class NunchuckPan extends tool.Weapon {
    public var oneCrit: Bool;
    public var areaBis: Array<tool.Area>;
    public var areaBisMulthit: Array<tool.Area>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.areaBisMulthit = ([] : Array<tool.Area>);
        this.areaBis = ([] : Array<tool.Area>);
        this.oneCrit = false;
        super(o, i);
        var a1: tool.Area = new tool.Area(84.0, cast 48);
        a1.setRelativePos(this.owner, -36.0, 0.0);
        this.areaBis = [a1];
        var am1: tool.Area = new tool.Area(108.0, 55.199999999999996);
        am1.setRelativePos(this.owner, -18.0, -36.0);
        var am2: tool.Area = new tool.Area(72.0, 84.0);
        am2.setRelativePos(this.owner, -36.0, -12.0);
        var am3: tool.Area = new tool.Area(72.0, 84.0);
        am3.setRelativePos(this.owner, 48.0, -12.0);
        var am4: tool.Area = new tool.Area(48.0, null);
        am4.setRelativePos(this.owner, 48.0, -12.0);
        this.areaBisMulthit = [am1, am2, am3, am4];
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        super.dynOnAttackAnim(s, cinf);
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
        } else {
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.8);
        }
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        this.oneCrit = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var f: ((Entity, Int, Null<Int>, ?Bool) -> Void) = this.checkAreahit;
            var e: Entity = e.next();
            if (super.get_cycle() == 7) {
                var n2: Int = cast(super.get_curSkillInf().props.count, Int) + 1;
                for (i in 1...n2) {
                    var delayer2: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    var str: String = "nunchuck_atk" + i;
                    delayer2.addF(str, () -> f(e, previousCycle, 3, true), i * cast(super.get_curSkillInf().props.tick, Float));
                }
            } else if (super.get_cycle() == 8) {
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk1", () -> f(e, previousCycle, 0), 2.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk2", () -> f(e, previousCycle, 1), 6.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk3", () -> f(e, previousCycle, 2), 11.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk4", () -> f(e, previousCycle, 0), 15.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk5", () -> f(e, previousCycle, 1), 18.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk6", () -> f(e, previousCycle, 2), 21.0);
                }
                {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_atk7", () -> f(e, previousCycle, 0), 25.0);
                }
            } else {
                if (super.get_curSkillInf().props.tick != null && cast(super.get_curSkillInf().props.tick, Float) > 0.0) {
                    var delayer: Delayer = this.owner._level.delayer;
                    var previousCycle: Int = super.get_cycle();
                    delayer.addF("nunchuck_delayedhit", () -> f(e, previousCycle, null), cast(super.get_curSkillInf().props.tick, Float));
                }
            }
            if (super.canHit(e, null)) {
                this.hitFromWeapon(e);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public function checkAreahit(e: Entity, previousCycle: Int, multipleHitAreaIdx: Null<Int>, kickGrenades: Bool = false): Void {
        if (this.destroyed || this.owner == null || this.owner.destroyed || this.owner.isUnconscious() || pr.Game.ME.hasCinematic()) {
            return;
        }
        var area: tool.Area = null;
        if (multipleHitAreaIdx == null) {
            if (previousCycle == 1) {
                area = this.areaBis[0];
            }
        } else {
            area = this.areaBisMulthit[cast(multipleHitAreaIdx, Int)];
        }
        if (area == null) {
            return;
        }
        if (kickGrenades) {
            this.owner.tryToKickGrenades(area, this.item, 1.4 + Math.random() * 0.6000000000000001, this.owner.getRelevantTierFor(this.item), null, null);
        }
            var areaHits: Bool;
        if (e.life <= 0 || e.destroyed) {
            areaHits = false;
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
                    var flag: Bool;
                    if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value2: Float;
                        if (area.relativeTo == null) {
                            value2 = area.x;
                        } else {
                            var areaRelativeTo2: Entity = area.relativeTo;
                            value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag = false;
                    }
                    var flag2: Bool;
                    if (flag) {
                        var value3: Float;
                        if (area.relativeTo == null) {
                            value3 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo3: Entity = area.relativeTo;
                                value3 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo4: Entity = area.relativeTo;
                                value3 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                            }
                        }
                        flag2 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        var value4: Float;
                        if (area.relativeTo == null) {
                            value4 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo5: Entity = area.relativeTo;
                                value4 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo6: Entity = area.relativeTo;
                                value4 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        areaHits = false;
                    }
                } else {
                    var value5: Float;
                    if (area.relativeTo == null) {
                        value5 = area.x;
                    } else {
                        var areaRelativeTo7: Entity = area.relativeTo;
                        value5 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag3: Bool;
                    if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var areaRelativeTo8: Entity = area.relativeTo;
                            value6 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag3 = value6 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                    } else {
                        flag3 = false;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var value7: Float;
                        if (area.relativeTo == null) {
                            value7 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo9: Entity = area.relativeTo;
                                value7 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo10: Entity = area.relativeTo;
                                value7 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                            }
                        }
                        flag4 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
                        var value8: Float;
                        if (area.relativeTo == null) {
                            value8 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo11: Entity = area.relativeTo;
                                value8 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo12: Entity = area.relativeTo;
                                value8 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                            }
                        }
                        areaHits = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                    } else {
                        areaHits = false;
                    }
                }
            } else {
                if (area.isCircle) {
                    var value9: Float;
                    if (area.relativeTo == null) {
                        value9 = area.x;
                    } else {
                        var areaRelativeTo13: Entity = area.relativeTo;
                        value9 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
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
                    areaHits = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var value13: Float;
                    if (area.relativeTo == null) {
                        value13 = area.x;
                    } else {
                        var areaRelativeTo16: Entity = area.relativeTo;
                        value13 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag5: Bool;
                    if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                        var value14: Float;
                        if (area.relativeTo == null) {
                            value14 = area.x;
                        } else {
                            var areaRelativeTo17: Entity = area.relativeTo;
                            value14 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag5 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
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
                                var areaRelativeTo18: Entity = area.relativeTo;
                                value15 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo19: Entity = area.relativeTo;
                                value15 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                            }
                        }
                        flag6 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        flag6 = false;
                    }
                    if (flag6) {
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
                        areaHits = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        areaHits = false;
                    }
                }
            }
        }
        super.setCycleLossCD();
        if (ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(area, null);
        }
            var flag7: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            flag7 = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag7 = false;
        }
            var flag8: Bool;
        if (flag7 && areaHits && e.canBeHit()) {
            var levelMap: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!(levelMap.hasColl(eCx, eCy))) {
                flag8 = this.owner.sightCheck(e);
            } else {
                flag8 = true;
            }
        } else {
            flag8 = false;
        }
        if (flag8) {
            this.hitFromWeapon(e, previousCycle);
        }
    }

    public override function dispose(): Void {
        this.removeDelayedhit();
        super.dispose();
    }

    public override function interrupt(): Void {
        super.interrupt();
        this.removeDelayedhit();
    }

    public function removeDelayedhit(): Void {
        if (this.owner != null && this.owner._level != null && this.owner._level.delayer != null && this.owner._level.delayer.delays != null) {
            for (i in 0...8) {
                if (this.owner._level.delayer.hasId("nunchuck_atk" + i)) {
                    this.owner._level.delayer.cancelById("nunchuck_atk" + i);
                }
            }
            if (this.owner._level.delayer.hasId("nunchuck_delayedhit")) {
                this.owner._level.delayer.cancelById("nunchuck_delayedhit");
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, Std.is(e, en.Mob) && !this.owner.isBehind(e) && (cast e : en.Mob).canBeBackStabbed());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            if (super.get_cycle() == 7 || super.get_cycle() == 8) {
                e.setAffectS(8, 0.1);
            } else if (super.isLastCycle()) {
                var item: tool.InventItem;
                item = this.item;
                e.setAffectS(105, 0.66, Const.scaleHeroValueToTier(item.getItemData().props.power2, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), null);
                e.bump(cast(super.get_curSkillInf().props.bump2, Float) * this.owner.dir, -0.37, null);
            }
        }
        this.oneCrit = this.oneCrit || atk.hasTag(2);
        if (_cycle != -1) {
            super.set_cycle(_cycle + 1);
        }
    }
}
