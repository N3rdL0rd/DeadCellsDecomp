// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
class PureNail extends tool.Cooldown.Weapon {
    public var currentNailAttackType: tool.weap.PureNailAttackType;
    public var anyRecoilHit: Bool;
    public var hitObjectSounds: Array<hxd.res.Sound>;
    public var jumpStreakCount: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.jumpStreakCount = 0;
        super(o, i);
        this.hitObjectSounds = ([] : Array<hxd.res.Sound>);
        var strikeChain = this.wInfos.strikeChain;
        var j = 0;
        while (j < strikeChain.length) {
            var cinf = strikeChain[j++];
            this.hitObjectSounds.push(hxd.Res.load(cinf.props.hitFx).toSound());
        }
        for (s in this.skills) {
            s.dynOnCharging = function(_arg): Void { this.owner.cancelSkillControlLock(); };
            s.lockControlsAfterUseS = 0.0;
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var anyHit: Bool = false;
        this.anyRecoilHit = false;
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var32: tool.Team = owner2._team;
            e = var32.opponentsIterator.reset(var32);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (this.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (!this.anyRecoilHit) {
            this.checkLevelTrapsHit();
        }
        if (!this.anyRecoilHit) {
            this.checkLevelCollisionsHit();
        }
        if (this.anyRecoilHit) {
            switch (Type.enumIndex(this.currentNailAttackType)) {
                case 0:
                    this.owner.bump(-this.owner.dir * cast(super.get_curSkillInf().props.threshold, Float), 0.0, null);
                case 1:
                    if (this.owner.dy < 0.0) {
                        this.owner.dy *= 0.01;
                    }
                    if (this.owner.bdy < 0.0) {
                        this.owner.bdy *= 0.01;
                    }
                    this.owner.bump(0.0, cast(super.get_curSkillInf().props.threshold, Float), null);
                case 2:
                    this.owner.dy = 0.0;
                    this.owner.bdy = 0.0;
                    this.owner.bump(0.0, -cast(super.get_curSkillInf().props.threshold, Float), null);
            }
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd._setF(1421869056, super.get_curSkillInf().lockCtrlAfter * ownerCd2.baseFps, false);
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        var propsFullCharge: Float = cast(super.get_curSkillInf().props.fullCharge, Float);
        if (propsFullCharge > 0.0) {
            atk.addTag(7);
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.hitResult != HitResult.Miss) {
            this.anyRecoilHit = true;
            if (this.currentNailAttackType != null) {
                var var24: Int;
                var24 = Type.enumIndex(this.currentNailAttackType);
                switch (var24) {
                    case 0:
                        e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
                    case 1:
                        e.bump(0.0, -cast(super.get_curSkillInf().props.bump, Float), null);
                    case 2:
                        this.jumpStreakCount++;
                        this.checkFriendSkinUnlock();
                        e.bump(0.0, cast(super.get_curSkillInf().props.bump, Float), null);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var20: Bool;
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            if (owner2._level != null) {
                var var4: LevelMap = (owner2._level == null ? null : owner2._level.map);
                if (var4 != null) {
                    var var27: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var cx2: Int = owner2.cx;
                    var var29: Int = owner2.cy + 1;
                    if (var27.hasColl(cx2, var29) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            var var52: LevelMap;
                            if (owner2._level == null) {
                                var52 = null;
                            } else {
                                var52 = owner2._level.map;
                            }
                            var var54: Int = owner2.cx;
                            var var55: Int = owner2.cy;
                            var20 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            this.jumpStreakCount = 0;
        }
    }

    public function checkLevelTrapsHit(): Void {
        var omitted: Null<Int> = null;
        var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 41441) : Array<en.LevelTrap>)) {
            var throughOneWays: Bool;
            throughOneWays = cast(super.get_curSkillInf().props.limit, Float) > 0.0;
            var var95: Bool;
            if (!this.destroyed) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var95 = owner2.life > 0 && !owner2.destroyed;
            } else {
                var95 = false;
            }
            var var99: Bool;
            if (var95 && area != null) {
                if (e.life <= 0 || e.destroyed) {
                    var99 = false;
                } else {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        var var102: Float;
                        if (area.relativeTo == null) {
                            var102 = area.x;
                        } else {
                            var areaRelativeTo2: Entity;
                            areaRelativeTo2 = area.relativeTo;
                            var102 = ((areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0) + area.x * area.relativeTo.dir;
                        }
                        var var28: Bool;
                        if (var102 >= (((e.cx + e.xr) * 24.0) - e.radius) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var130: Float;
                            if (area.relativeTo == null) {
                                var130 = area.x;
                            } else {
                                var areaRelativeTo3: Entity;
                                areaRelativeTo3 = area.relativeTo;
                                var130 = ((areaRelativeTo3.cx + areaRelativeTo3.xr) * 24.0) + area.x * area.relativeTo.dir;
                            }
                            var28 = var130 < (((e.cx + e.xr) * 24.0) + e.radius) + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var28 = false;
                        }
                        var var30: Bool;
                        if (var28) {
                            var var161: Float;
                            if (area.relativeTo == null) {
                                var161 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    var161 = ((areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo8: Entity;
                                    areaRelativeTo8 = area.relativeTo;
                                    var161 = ((areaRelativeTo8.cy + areaRelativeTo8.yr) * 24.0) - areaRelativeTo8.hei * 0.5 + area.y;
                                }
                            }
                            var30 = var161 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var30 = false;
                        }
                        if (var30) {
                            var var220: Float;
                            if (area.relativeTo == null) {
                                var220 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    var220 = ((areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    var220 = ((areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0) - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            var99 = var220 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var99 = false;
                        }
                    } else {
                        var var282: Float;
                        if (area.relativeTo == null) {
                            var282 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            var282 = ((areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0) + area.x * area.relativeTo.dir;
                        }
                        var var333: Bool;
                        if (var282 >= (((e.cx + e.xr) * 24.0) - e.radius) - area.widPx * 0.5) {
                            var var308: Float;
                            if (area.relativeTo == null) {
                                var308 = area.x;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                var308 = ((areaRelativeTo15.cx + areaRelativeTo15.xr) * 24.0) + area.x * area.relativeTo.dir;
                            }
                            var333 = var308 < (((e.cx + e.xr) * 24.0) + e.radius) + area.widPx * 0.5;
                        } else {
                            var333 = false;
                        }
                        var var388: Bool;
                        if (var333) {
                            var var335: Float;
                            if (area.relativeTo == null) {
                                var335 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    var335 = ((areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    var335 = ((areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0) - areaRelativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            var388 = var335 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - area.heiPx * 0.5;
                        } else {
                            var388 = false;
                        }
                        if (var388) {
                            var var390: Float;
                            if (area.relativeTo == null) {
                                var390 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo22: Entity;
                                    areaRelativeTo22 = area.relativeTo;
                                    var390 = ((areaRelativeTo22.cy + areaRelativeTo22.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo24: Entity;
                                    areaRelativeTo24 = area.relativeTo;
                                    var390 = ((areaRelativeTo24.cy + areaRelativeTo24.yr) * 24.0) - areaRelativeTo24.hei * 0.5 + area.y;
                                }
                            }
                            var99 = var390 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + area.heiPx * 0.5;
                        } else {
                            var99 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var var448: Float;
                        if (area.relativeTo == null) {
                            var448 = area.x;
                        } else {
                            var areaRelativeTo25: Entity;
                            areaRelativeTo25 = area.relativeTo;
                            var448 = (areaRelativeTo25.cx + areaRelativeTo25.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var464: Float;
                        if (area.relativeTo == null) {
                            var464 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo28: Entity;
                                areaRelativeTo28 = area.relativeTo;
                                var464 = (areaRelativeTo28.cy + areaRelativeTo28.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo30: Entity;
                                areaRelativeTo30 = area.relativeTo;
                                var464 = (areaRelativeTo30.cy + areaRelativeTo30.yr) * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                            }
                        }
                        var var506: Float;
                        var506 = (e.cx + e.xr) * 24.0;
                        var var516: Float;
                        var516 = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                        var99 = (var448 - var506) * (var448 - var506) + (var464 - var516) * (var464 - var516) <= ((area.widPx / 24.0 * 24.0 * 0.5) + e.radius) * ((area.widPx / 24.0) * 24.0 * 0.5 + e.radius);
                    } else {
                        var var544: Float;
                        if (area.relativeTo == null) {
                            var544 = area.x;
                        } else {
                            var areaRelativeTo31: Entity;
                            areaRelativeTo31 = area.relativeTo;
                            var544 = (areaRelativeTo31.cx + areaRelativeTo31.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var602: Bool;
                        if (((e.cx + e.xr) * 24.0) >= (var544 - area.widPx * 0.5) - e.radius * 0.75) {
                            var var574: Float;
                            if (area.relativeTo == null) {
                                var574 = area.x;
                            } else {
                                var areaRelativeTo33: Entity;
                                areaRelativeTo33 = area.relativeTo;
                                var574 = (areaRelativeTo33.cx + areaRelativeTo33.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var602 = (e.cx + e.xr) * 24.0 < (var574 + area.widPx * 0.5) + e.radius * 0.75;
                        } else {
                            var602 = false;
                        }
                        var var660: Bool;
                        if (var602) {
                            var var605: Float;
                            if (area.relativeTo == null) {
                                var605 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo36: Entity;
                                    areaRelativeTo36 = area.relativeTo;
                                    var605 = (areaRelativeTo36.cy + areaRelativeTo36.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo38: Entity;
                                    areaRelativeTo38 = area.relativeTo;
                                    var605 = (areaRelativeTo38.cy + areaRelativeTo38.yr) * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                }
                            }
                            var var647: Float;
                            var647 = (e.cy + e.yr) * 24.0;
                            var var651: Float;
                            var651 = var647 - e.hei * 0.5;
                            var var655: Float;
                            var655 = var605 - area.heiPx * 0.5;
                            var660 = var651 >= var655 - e.radius * 0.75;
                        } else {
                            var660 = false;
                        }
                        if (var660) {
                            var var663: Float;
                            if (area.relativeTo == null) {
                                var663 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo40: Entity;
                                    areaRelativeTo40 = area.relativeTo;
                                    var cy27: Float;
                                    cy27 = areaRelativeTo40.cy;
                                    var var677: Float;
                                    var677 = cy27 + areaRelativeTo40.yr;
                                    var663 = var677 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo42: Entity;
                                    areaRelativeTo42 = area.relativeTo;
                                    var cy29: Float;
                                    cy29 = areaRelativeTo42.cy;
                                    var var691: Float;
                                    var691 = cy29 + areaRelativeTo42.yr;
                                    var663 = var691 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                }
                            }
                            var eCy14: Float;
                            eCy14 = e.cy;
                            var var705: Float;
                            var705 = (eCy14 + e.yr) * 24.0;
                            var var709: Float;
                            var709 = var705 - e.hei * 0.5;
                            var var713: Float;
                            var713 = var663 + area.heiPx * 0.5;
                            var99 = var709 < var713 + e.radius * 0.75;
                        } else {
                            var99 = false;
                        }
                    }
                }
            }
            } else {
                var99 = false;
            }
            var levelTrapsHit: Bool;
            if (var99) {
                var map2: LevelMap;
                map2 = this.owner._level.map;
                var eCx15: Int;
                eCx15 = e.cx;
                var eCy15: Int;
                eCy15 = e.cy;
                var var736: Bool;
                if (eCx15 >= 0 && eCx15 < map2.wid && eCy15 >= 0 && eCy15 < map2.hei) {
                    var736 = map2.collisions[eCx15 + eCy15 * map2.wid] & 1 != 0;
                } else {
                    var736 = true;
                }
                if (!var736) {
                    var owner4: Entity;
                    owner4 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e, en.inter.Door);
                    var var760: Bool;
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var760 = false;
                    } else {
                        var var36: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var eCx16: Int;
                        eCx16 = e.cx;
                        var eCy16: Int;
                        eCy16 = e.cy;
                        if (eCx16 >= 0 && eCx16 < var36.wid && eCy16 >= 0 && eCy16 < var36.hei) {
                            var760 = var36.collisions[eCx16 + eCy16 * var36.wid] & 1 != 0;
                        } else {
                            var760 = true;
                        }
                    }
                    if (var760) {
                        levelTrapsHit = owner4.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || owner4.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx17: Float;
                        cx17 = owner4.cx;
                        var var781: Int;
                        var781 = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                        var cy31: Float;
                        cy31 = owner4.cy;
                        var var787: Float;
                        var787 = (cy31 + owner4.yr) * 24.0;
                        var var794: Int;
                        var794 = Std.int((var787 - owner4.hei * 0.5) / 24.0);
                        var eCx19: Float;
                        eCx19 = e.cx;
                        var var803: Int;
                        var803 = Std.int((eCx19 + e.xr) * 24.0 / 24.0);
                        var eCy19: Float;
                        eCy19 = e.cy;
                        var var809: Float;
                        var809 = (eCy19 + e.yr) * 24.0;
                        var var816: Int;
                        var816 = Std.int((var809 - e.hei * 0.5) / 24.0);
                        if (omitted != null) {
                            var var817: Int;
                            var817 = var781;
                            var var49: Int;
                            var49 = var794;
                            var var50: Int;
                            var50 = var803;
                            var var51: Int;
                            var51 = var816;
                            var var819: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var var57: Bool;
                            var57 = (var781 >= 0 && var781 < var819.wid && var794 >= 0 && var794 < var819.hei) && (!(var819.hasColl(var781, var794) && var819.collisions[var781 + var794 * var819.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var781 >= 0 && var781 < probeMap.wid && var794 >= 0 && var794 < probeMap.hei && (probeMap.collisions[var781 + var794 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var781, var794 + 1)) || ({ var probeY: Int = var794 - 1; var781 >= 0 && var781 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var781 + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var var59: Bool;
                            if (!var57) {
                                var var905: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var var907: Int;
                                var907 = cast(null, Int);
                                var var910: Int;
                                var910 = var781 + var794 * var905.wid;
                                if (var910 >= var905.fastSpots.length) {
                                    var59 = false;
                                } else {
                                    var var60: SpotFlags;
                                    var60 = var905.fastSpots[var910];
                                    if (var60 != null && (var907 > 31 ? var60.high : var60.low) & 1 << var907 != 0) { var59 = true; } else { var59 = false; }
                                }
                            } else {
                                var59 = true;
                            }
                            var var1034: Bool;
                            if (var59) {
                                var var924: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var var61: Bool;
                                var61 = (var803 >= 0 && var803 < var924.wid && var816 >= 0 && var816 < var924.hei) && (!(var924.hasColl(var803, var816) && var924.collisions[var803 + var816 * var924.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var803 >= 0 && var803 < probeMap.wid && var816 >= 0 && var816 < probeMap.hei && (probeMap.collisions[var803 + var816 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var803, var816 + 1)) || ({ var probeY: Int = var816 - 1; var803 >= 0 && var803 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var803 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                var var62: Bool;
                                if (!var61) {
                                    var var1015: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var var1017: Int;
                                    var1017 = cast(null, Int);
                                    var var1020: Int;
                                    var1020 = var803 + var816 * var1015.wid;
                                    if (var1020 >= var1015.fastSpots.length) {
                                        var62 = false;
                                    } else {
                                        var var1025: SpotFlags;
                                        var1025 = var1015.fastSpots[var1020];
                                        if (var1025 != null && (var1017 > 31 ? var1025.high : var1025.low) & 1 << var1017 != 0) { var62 = true; } else { var62 = false; }
                                    }
                                } else {
                                    var62 = true;
                                }
                                var1034 = !var62;
                            } else {
                                var1034 = true;
                            }
                            if (var1034) {
                                levelTrapsHit = false;
                            } else {
                                var var1037: Int;
                                var1037 = var816 - var794;
                                var var1038: Int;
                                var1038 = var803 - var781;
                                var var1040: Int;
                                var1040 = (var1037 < 0 ? -var1037 : var1037);
                                var var1042: Int;
                                var1042 = (var1038 < 0 ? -var1038 : var1038);
                                var var1043: Bool;
                                var1043 = var1040 > var1042;
                                if (var1043) {
                                    var817 = var794;
                                    var49 = var781;
                                    var50 = var816;
                                    var51 = var803;
                                }
                                if (var50 < var817) {
                                    var var1044: Int;
                                    var1044 = var817;
                                    var817 = var50;
                                    var50 = var1044;
                                    var var1045: Int;
                                    var1045 = var49;
                                    var49 = var51;
                                    var51 = var1045;
                                }
                                var var1046: Int;
                                var1046 = var50 - var817;
                                var var1047: Int;
                                var1047 = var51 - var49;
                                var var1049: Int;
                                var var1049T: Int = (var1047 < 0 ? -var1047 : var1047);
                                var1049 = Math.floor(var1049T);
                                var var1053: Int;
                                var1053 = Math.floor(var1046 / 2.0);
                                var var66: Int;
                                var66 = var49;
                                var var67: Int;
                                var67 = (var49 < var51 ? 1 : -1);
                                var var1054: Bool;
                                var1054 = true;
                                if (var1043) {
                                    for (var1055 in var817...var50 + 1) {
                                        var var1057: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var var75: Bool;
                                        var75 = (var66 >= 0 && var66 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) && (!(var1057.hasColl(var66, var1055) && var1057.collisions[var66 + var1055 * var1057.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var66 >= 0 && var66 < probeMap.wid && var1055 >= 0 && var1055 < probeMap.hei && (probeMap.collisions[var66 + var1055 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var66, var1055 + 1)) || ({ var probeY: Int = var1055 - 1; var66 >= 0 && var66 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var66 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                        var var77: Bool;
                                        if (!var75) {
                                            var var1144: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                            var var1146: Int;
                                            var1146 = cast(null, Int);
                                            var var1149: Int;
                                            var1149 = var66 + var1055 * var1144.wid;
                                            if (var1149 >= var1144.fastSpots.length) {
                                                var77 = false;
                                            } else {
                                                var var1154: SpotFlags;
                                                var1154 = var1144.fastSpots[var1149];
                                                if (var1154 != null && (var1146 > 31 ? var1154.high : var1154.low) & 1 << var1146 != 0) { var77 = true; } else { var77 = false; }
                                            }
                                        } else {
                                            var77 = true;
                                        }
                                        if (!var77) {
                                            var1054 = false;
                                            break;
                                        }
                                        var var1164: Int;
                                        var1164 = var1053 - var1049;
                                        var1053 = var1164;
                                        if (var1164 < 0) {
                                            var66 += var67;
                                            var1053 += var1046;
                                        }
                                    }
                                } else {
                                    for (var1171 in var817...var50 + 1) {
                                        var var1173: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var var1264: Bool;
                                        var1264 = (var1171 >= 0 && var1171 < var1173.wid && var66 >= 0 && var66 < var1173.hei) && (!(var1173.hasColl(var1171, var66) && var1173.collisions[var1171 + var66 * var1173.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); var1171 >= 0 && var1171 < probeMap.wid && var66 >= 0 && var66 < probeMap.hei && (probeMap.collisions[var1171 + var66 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(var1171, var66 + 1)) || ({ var probeY: Int = var66 - 1; var1171 >= 0 && var1171 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[var1171 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                        var var1274: Bool;
                                        if (!var1264) {
                                            var var1266: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                            var var1268: Int;
                                            var1268 = cast(null, Int);
                                            var var1271: Int;
                                            var1271 = var1171 + var66 * var1266.wid;
                                            if (var1271 >= var1266.fastSpots.length) {
                                                var1274 = false;
                                            } else {
                                                var var1277: SpotFlags;
                                                var1277 = var1266.fastSpots[var1271];
                                                if (var1277 != null && (var1268 > 31 ? var1277.high : var1277.low) & 1 << var1268 != 0) { var1274 = true; } else { var1274 = false; }
                                            }
                                        } else {
                                            var1274 = true;
                                        }
                                        if (!var1274) {
                                            var1054 = false;
                                            break;
                                        }
                                        var var1287: Int;
                                        var1287 = var1053 - var1049;
                                        var1053 = var1287;
                                        if (var1287 < 0) {
                                            var66 += var67;
                                            var1053 += var1046;
                                        }
                                    }
                                }
                                levelTrapsHit = var1054;
                            }
                        } else {
                            var var1291: Int;
                            var1291 = var781;
                            var var1292: Int;
                            var1292 = var794;
                            var var1293: Int;
                            var1293 = var803;
                            var var1294: Int;
                            var1294 = var816;
                            var var78: ((Int, Int) -> Bool) = (throughOneWays ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                            if (!(var78(var781, var794) && var78(var803, var816))) {
                                levelTrapsHit = false;
                            } else {
                                var var1298: Int;
                                var1298 = var816 - var794;
                                var var1299: Int;
                                var1299 = var803 - var781;
                                var var1301: Int;
                                var1301 = (var1298 < 0 ? -var1298 : var1298);
                                var var1303: Int;
                                var1303 = (var1299 < 0 ? -var1299 : var1299);
                                var var1304: Bool;
                                var1304 = var1301 > var1303;
                                if (var1304) {
                                    var1291 = var794;
                                    var1292 = var781;
                                    var1293 = var816;
                                    var1294 = var803;
                                }
                                if (var1293 < var1291) {
                                    var var1305: Int;
                                    var1305 = var1291;
                                    var1291 = var1293;
                                    var1293 = var1305;
                                    var var1306: Int;
                                    var1306 = var1292;
                                    var1292 = var1294;
                                    var1294 = var1306;
                                }
                                var var1307: Int;
                                var1307 = var1293 - var1291;
                                var var1308: Int;
                                var1308 = var1294 - var1292;
                                var var1312: Int;
                                var var1312T: Int = (var1308 < 0 ? -var1308 : var1308);
                                var1312 = Math.floor(var1312T);
                                var var1316: Int;
                                var1316 = Math.floor(var1307 / 2.0);
                                var var1317: Int;
                                var1317 = var1292;
                                var var1318: Int;
                                var1318 = (var1292 < var1294 ? 1 : -1);
                                var var1319: Bool;
                                var1319 = true;
                                if (var1304) {
                                    for (var1323 in var1291...var1293 + 1) {
                                        var var1324: Bool;
                                        var1324 = var78(var1317, var1323);
                                        if (!var1324) {
                                            var1319 = false;
                                            break;
                                        }
                                        var var1326: Int;
                                        var1326 = var1316 - var1312;
                                        var1316 = var1326;
                                        if (var1326 < 0) {
                                            var1317 += var1318;
                                            var1316 += var1307;
                                        }
                                    }
                                } else {
                                    for (var1333 in var1291...var1293 + 1) {
                                        var var1334: Bool;
                                        var1334 = var78(var1333, var1317);
                                        if (!var1334) {
                                            var1319 = false;
                                            break;
                                        }
                                        var var1336: Int;
                                        var1336 = var1316 - var1312;
                                        var1316 = var1336;
                                        if (var1336 < 0) {
                                            var1317 += var1318;
                                            var1316 += var1307;
                                        }
                                    }
                                }
                                levelTrapsHit = var1319;
                            }
                        }
                    }
                } else {
                    levelTrapsHit = true;
                }
            } else {
                levelTrapsHit = false;
            }
            if (levelTrapsHit) {
                this.anyRecoilHit = true;
                this.jumpStreakCount++;
                this.checkFriendSkinUnlock();
                if (!this.disableSounds && !this.customSoundManagement) {
                    var hitObjectSounds2: Array<hxd.res.Sound>;
                    hitObjectSounds2 = cast this.hitObjectSounds;
                    var sfx: hxd.res.Sound = hitObjectSounds2[super.get_cycle()];
                    if (sfx != null) {
                        this.owner._level.lAudio.playEvent(sfx, null, null, null);
                    }
                }
                return;
            }
        }
    }

    public function checkFriendSkinUnlock(): Void {
        var jumpStreakCount2: Float = this.jumpStreakCount;
        var value02: Float = cast((cast Data.truelle.byId.get("PureNailSkinUnlock") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float);
        if (jumpStreakCount2 >= value02 && !this.owner._level.game.user.itemMeta.hasRevealedItem("HollowKnight") && !this.owner._level.game.hero.hasBlueprint("HollowKnight")) {
            this.owner._level.game.user.itemMeta.unlockItem("HollowKnight");
            this.owner._level.game.log.blueprint("HollowKnight", "Enigma", true, false);
            this.owner._level.viewport.shakeS(0.4, 0.4, 0.4);
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.dust((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 16777215);
            var var27: Null<Float> = 0.3;
            var var28: Null<Float> = cast 1;
            if (var28 == null) {
                var28 = 0.1;
            }
            if (var27 == null) {
                var27 = 0.35;
            }
            this.owner._level.fx.customMask(16777215, cast(var27, Float), 0.04, cast(var28, Float), cast(var28, Float) * 1.5, null);
        }
    }

    public function checkLevelCollisionsHit(): Void {
        var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
        var checkForCollision: Bool = switch (this.currentNailAttackType) {
            case PureNailAttackType.PureNailHorizontal: true;
            case PureNailAttackType.PureNailUp: true;
            case PureNailAttackType.PureNailDown: false;
        };
        if (!checkForCollision) {
            return;
        }
        var horStartC: Int;
        switch (Type.enumIndex(this.currentNailAttackType)) {
            case 0: horStartC = this.owner.cx + this.owner.dir;
            case 1: horStartC = this.owner.cx + (this.owner.xr < 0.7 ? -1 : 0);
            default: horStartC = 0;
        }
        var horEndC: Int;
        switch (Type.enumIndex(this.currentNailAttackType)) {
            case 0:
                var widCells: Float = area.widPx / 24.0;
                horEndC = this.owner.cx + Std.int((widCells > 0.0 ? widCells + 0.5 : (widCells < 0.0 ? widCells - 0.5 : 0.0))) * this.owner.dir;
            case 1:
                horEndC = this.owner.cx + (this.owner.xr > 0.3 ? 1 : 0);
            default:
                horEndC = 0;
        }
        var verStartC: Int;
        switch (Type.enumIndex(this.currentNailAttackType)) {
            case 0:
                verStartC = this.owner.cy - 1 - (this.owner.yr < 0.9 ? 1 : 0);
            case 1:
                var heiCells: Float = area.heiPx / 24.0;
                verStartC = this.owner.cy - 1 - Std.int((heiCells > 0.0 ? heiCells + 0.5 : (heiCells < 0.0 ? heiCells - 0.5 : 0.0)));
            default:
                verStartC = 0;
        }
        var verEndC: Int;
        switch (Type.enumIndex(this.currentNailAttackType)) {
            case 0: verEndC = this.owner.cy;
            case 1: verEndC = this.owner.cy - 2;
            default: verEndC = 0;
        }
        if (horEndC < horStartC) {
            var t: Int = horStartC;
            horStartC = horEndC;
            horEndC = t;
        }
        for (cx in horStartC...horEndC + 1) {
            for (cy in verStartC...verEndC + 1) {
                var owner2: en.Hero = this.owner;
                var var24: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var var183: Bool;
                if (cx >= 0 && cx < var24.wid && cy >= 0 && cy < var24.hei) {
                    if (var24.hasCollEq(cx, cy, 225, 1)) {
                        var var32: Bool;
                        if (cx >= 0 && cx < var24.wid && cy >= 0 && cy < var24.hei) {
                            if (var24.collisions[cx + cy * var24.wid] & 8 != 0) {
                                if (var24.hasColl(cx, cy + 1)) {
                                    var cy1: Int = cy - 1;
                                    var32 = cx >= 0 && cx < var24.wid && cy1 >= 0 && cy1 < var24.hei && var24.collisions[cx + cy1 * var24.wid] & 512 != 0;
                                } else {
                                    var32 = true;
                                }
                            } else {
                                var32 = false;
                            }
                        } else {
                            var32 = false;
                        }
                        var183 = !var32;
                    } else {
                        var183 = false;
                    }
                } else {
                    var183 = false;
                }
                if (var183) {
                    this.anyRecoilHit = true;
                    if (!this.disableSounds && !this.customSoundManagement) {
                        var sfx: hxd.res.Sound = this.hitObjectSounds[super.get_cycle()];
                        if (sfx != null) {
                            this.owner._level.lAudio.playEvent(sfx, null, null, null);
                        }
                    }
                    return;
                }
            }
        }
    }

    public override function canHit(e: Entity, area: tool.Area): Bool {
        if (area == null) {
            var var3: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
            area = var3;
        }
        var throughOneWays: Bool = cast(super.get_curSkillInf().props.limit, Float) > 0.0;
        var var82: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed && e.canBeHit()) {
            var owner2: en.Hero = this.owner;
            var82 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var82 = false;
        }
        var var86: Bool;
        if ((var82 && area != null) && (e.life > 0 && !e.destroyed)) {
            if (e.useRectHitbox) {
                if (area.isCircle) {
                    var var89: Float;
                    if (area.relativeTo == null) {
                        var89 = area.x;
                    } else {
                        var areaRelativeTo: Entity = area.relativeTo;
                        var89 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var24: Bool;
                    if (var89 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var var117: Float;
                        if (area.relativeTo == null) {
                            var117 = area.x;
                        } else {
                            var areaRelativeTo2: Entity = area.relativeTo;
                            var117 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var24 = var117 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var24 = false;
                    }
                    var var26: Bool;
                    if (var24) {
                        var var148: Float;
                        if (area.relativeTo == null) {
                            var148 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo3: Entity = area.relativeTo;
                                var148 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo4: Entity = area.relativeTo;
                                var148 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                            }
                        }
                        var26 = var148 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var26 = false;
                    }
                    if (var26) {
                        var var208: Float;
                        if (area.relativeTo == null) {
                            var208 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo5: Entity = area.relativeTo;
                                var208 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo6: Entity = area.relativeTo;
                                var208 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                            }
                        }
                        var86 = var208 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var86 = false;
                    }
                } else {
                    var var270: Float;
                    if (area.relativeTo == null) {
                        var270 = area.x;
                    } else {
                        var areaRelativeTo7: Entity = area.relativeTo;
                        var270 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var321: Bool;
                    if (var270 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                        var var296: Float;
                        if (area.relativeTo == null) {
                            var296 = area.x;
                        } else {
                            var areaRelativeTo8: Entity = area.relativeTo;
                            var296 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var321 = var296 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                    } else {
                        var321 = false;
                    }
                    var var376: Bool;
                    if (var321) {
                        var var323: Float;
                        if (area.relativeTo == null) {
                            var323 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo9: Entity = area.relativeTo;
                                var323 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo10: Entity = area.relativeTo;
                                var323 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                            }
                        }
                        var376 = var323 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                    } else {
                        var376 = false;
                    }
                    if (var376) {
                        var var378: Float;
                        if (area.relativeTo == null) {
                            var378 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo11: Entity = area.relativeTo;
                                var378 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo12: Entity = area.relativeTo;
                                var378 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                            }
                        }
                        var86 = var378 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                    } else {
                        var86 = false;
                    }
                }
            } else {
                if (area.isCircle) {
                    var var436: Float;
                    if (area.relativeTo == null) {
                        var436 = area.x;
                    } else {
                        var areaRelativeTo13: Entity = area.relativeTo;
                        var436 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var452: Float;
                    if (area.relativeTo == null) {
                        var452 = area.y;
                    } else {
                        if (area.relativeTo.affects[0].length > 0) {
                            var areaRelativeTo14: Entity = area.relativeTo;
                            var452 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                        } else {
                            var areaRelativeTo15: Entity = area.relativeTo;
                            var452 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                        }
                    }
                    var var494: Float = (e.cx + e.xr) * 24.0;
                    var var504: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var86 = (var436 - var494) * (var436 - var494) + (var452 - var504) * (var452 - var504) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var var532: Float;
                    if (area.relativeTo == null) {
                        var532 = area.x;
                    } else {
                        var areaRelativeTo16: Entity = area.relativeTo;
                        var532 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var var590: Bool;
                    if ((e.cx + e.xr) * 24.0 >= var532 - area.widPx * 0.5 - e.radius * 0.75) {
                        var var562: Float;
                        if (area.relativeTo == null) {
                            var562 = area.x;
                        } else {
                            var areaRelativeTo17: Entity = area.relativeTo;
                            var562 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var590 = (e.cx + e.xr) * 24.0 < var562 + area.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        var590 = false;
                    }
                    var var648: Bool;
                    if (var590) {
                        var var593: Float;
                        if (area.relativeTo == null) {
                            var593 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo18: Entity = area.relativeTo;
                                var593 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo19: Entity = area.relativeTo;
                                var593 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                            }
                        }
                        var648 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var593 - area.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        var648 = false;
                    }
                    if (var648) {
                        var var651: Float;
                        if (area.relativeTo == null) {
                            var651 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo20: Entity = area.relativeTo;
                                var651 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo21: Entity = area.relativeTo;
                                var651 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                            }
                        }
                        var86 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var651 + area.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        var86 = false;
                    }
                }
            }
        } else {
            var86 = false;
        }
        if (var86) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var var723: Bool = map2.hasColl(eCx, eCy);

        var var747: Bool;
            if (!var723) {
            var owner3: en.Hero = this.owner;
            var var725: Bool = throughOneWays;
            var var37: Null<Int> = null;
            var var726: Entity = owner3;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var33: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var eCx2: Int = e.cx;
                var eCy2: Int = e.cy;
                var747 = var33.hasColl(eCx2, eCy2);
            } else {
                var747 = false;
            }
        if (var747) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var var769: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
        var var782: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
        var var791: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var804: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var37 != null) {
            var var805: Int = var769;
            var var45: Int = var782;
            var var46: Int = var791;
            var var47: Int = var804;
            var var807: LevelMap = (owner3._level == null ? null : owner3._level.map);
            var var41: LevelMap;
            var var53: Bool;
            if (var769 >= 0 && var769 < var807.wid && var782 >= 0 && var782 < var807.hei) {
                if (var807.hasColl(var769, var782) && var807.collisions[var769 + var782 * var807.wid] & 4 == 0) {
                    if (throughOneWays) {
                        if (owner3._level == null) {
                            var41 = null;
                        } else {
                            var41 = owner3._level.map;
                        }
                        if ((var769 >= 0 && var769 < var41.wid && var782 >= 0 && var782 < var41.hei) && (var41.collisions[var769 + var782 * var41.wid] & 8 != 0)) {
                            var rtIndex = var782 - 1;
                            var53 = !(var41.hasColl(var769, var782 + 1)) || var769 >= 0 && var769 < var41.wid && rtIndex >= 0 && rtIndex < var41.hei && var41.collisions[var769 + (rtIndex) * var41.wid] & 512 != 0;
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = false;
                    }
                } else {
                    var53 = true;
                }
            } else {
                if (throughOneWays) {
                    if (owner3._level == null) {
                        var41 = null;
                    } else {
                        var41 = owner3._level.map;
                    }
                    if ((var769 >= 0 && var769 < var41.wid && var782 >= 0 && var782 < var41.hei) && (var41.collisions[var769 + var782 * var41.wid] & 8 != 0)) {
                        if (var41.hasColl(var769, var782 + 1)) {
                            var rtIndex = var782 - 1;
                            var53 = var769 >= 0 && var769 < var41.wid && rtIndex >= 0 && rtIndex < var41.hei && var41.collisions[var769 + (rtIndex) * var41.wid] & 512 != 0;
                        } else {
                            var53 = true;
                        }
                    } else {
                        var53 = false;
                    }
                } else {
                    var53 = false;
                }
            }
            var var55: Bool;
            if (!var53) {
                var var893: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var var895: Int = cast(var37, Int);
                var var898: Int = var769 + var782 * var893.wid;
                if (var898 >= var893.fastSpots.length) {
                    var55 = false;
                } else {
                    var var56: SpotFlags = var893.fastSpots[var898];
                    if (var56 != null && (var895 > 31 ? var56.high : var56.low) & 1 << var895 != 0) { var55 = true; } else { var55 = false; }
                }
            } else {
                var55 = true;
            }
            var var1022: Bool;
            if (var55) {
                var var912: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var var51: LevelMap;
                var var57: Bool;
                if (!(var791 >= 0 && var791 < var912.wid && var804 >= 0 && var804 < var912.hei) || var912.hasColl(var791, var804) && var912.collisions[var791 + var804 * var912.wid] & 4 == 0) {
                    if (throughOneWays) {
                        if (owner3._level == null) {
                            var51 = null;
                        } else {
                            var51 = owner3._level.map;
                        }
                        if ((var791 >= 0 && var791 < var51.wid && var804 >= 0 && var804 < var51.hei) && (var51.collisions[var791 + var804 * var51.wid] & 8 != 0)) {
                            if (var51.hasColl(var791, var804 + 1)) {
                                var rtIndex = var804 - 1;
                                var57 = var791 >= 0 && var791 < var51.wid && rtIndex >= 0 && rtIndex < var51.hei && var51.collisions[var791 + (rtIndex) * var51.wid] & 512 != 0;
                            } else {
                                var57 = true;
                            }
                        } else {
                            var57 = false;
                        }
                    } else {
                        var57 = false;
                    }
                } else {
                    var57 = true;
                }
                var var58: Bool;
                if (!var57) {
                    var var1003: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var var1005: Int = cast(var37, Int);
                    var var1008: Int = var791 + var804 * var1003.wid;
                    if (var1008 >= var1003.fastSpots.length) {
                        var58 = false;
                    } else {
                        var var1013: SpotFlags = var1003.fastSpots[var1008];
                        if (var1013 != null && (var1005 > 31 ? var1013.high : var1013.low) & 1 << var1005 != 0) { var58 = true; } else { var58 = false; }
                    }
                } else {
                    var58 = true;
                }
                var1022 = !var58;
            } else {
                var1022 = true;
            }
            if (var1022) {
                return false;
            }
            var var1025: Int = var804 - var782;
            var var1026: Int = var791 - var769;
            var var1028: Int = (var1025 < 0 ? -var1025 : var1025);
            var var1030: Int = (var1026 < 0 ? -var1026 : var1026);
            var var1031: Bool = var1028 > var1030;
            if (var1031) {
                var805 = var782;
                var45 = var769;
                var46 = var804;
                var47 = var791;
            }
            if (var46 < var805) {
                var var1032: Int = var805;
                var805 = var46;
                var46 = var1032;
                var var1033: Int = var45;
                var45 = var47;
                var47 = var1033;
            }
            var var1034: Int = var46 - var805;
            var var1035: Int = var47 - var45;
            var var1037T: Int = (var1035 < 0 ? -var1035 : var1035);
            var var1037: Int = Math.floor(var1037T);
            var var1041: Int = Math.floor(var1034 / 2.0);
            var var62: Int = var45;
            var var63: Int = (var45 < var47 ? 1 : -1);
            var var1042: Bool = true;
            if (var1031) {
                for (var1043 in var805...var46 + 1) {
                    var var1045: LevelMap = (var726._level == null ? null : var726._level.map);
                    var var1078: LevelMap;
                    var var1084: Array<Int>;
                    var var1085: Int;
                    var var1087: Int;
                    var var71: Bool;
                    if (!(var62 >= 0 && var62 < var1045.wid && var1043 >= 0 && var1043 < var1045.hei) || (var62 >= 0 && var62 < var1045.wid && var1043 >= 0 && var1043 < var1045.hei ? var1045.collisions[var62 + var1043 * var1045.wid] & 1 != 0 : true) && var1045.collisions[var62 + var1043 * var1045.wid] & 4 == 0) {
                        if (var725) {
                            if (var726._level == null) {
                                var1078 = null;
                            } else {
                                var1078 = var726._level.map;
                            }
                            if (var62 >= 0 && var62 < var1078.wid && var1043 >= 0 && var1043 < var1078.hei) {
                                var var1089: Int = var1078.collisions[var62 + var1043 * var1078.wid];
                                if (var1089 & 8 != 0) {
                                    if (var1078.hasColl(var62, var1043 + 1)) {
                                        var rtIndex = var1043 - 1;
                                        var71 = var62 >= 0 && var62 < var1078.wid && rtIndex >= 0 && rtIndex < var1078.hei && var1078.collisions[var62 + (rtIndex) * var1078.wid] & 512 != 0;
                                    } else {
                                        var71 = true;
                                    }
                                } else {
                                    var71 = false;
                                }
                            } else {
                                var71 = false;
                            }
                        } else {
                            var71 = false;
                        }
                    } else {
                        var71 = true;
                    }
                    var var73: Bool;
                    if (!var71) {
                        var var1132: LevelMap = (var726._level == null ? null : var726._level.map);
                        var var1134: Int = cast(var37, Int);
                        var wid4: Int;
                        var var1137: Int;
                        var1137 = var62 + var1043 * var1132.wid;
                        if (var1137 >= var1132.fastSpots.length) {
                            var73 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            var var1142: SpotFlags;
                            var1142 = var1132.fastSpots[var1137];
                            if (var1142 != null && (var1134 > 31 ? var1142.high : var1142.low) & 1 << var1134 != 0) { var73 = true; } else { var73 = false; }
                        }
                    } else {
                        var73 = true;
                    }
                    if (!var73) {
                        var1042 = false;
                        break;
                    }
                    var var1152: Int;
                    var1152 = var1041 - var1037;
                    var1041 = var1152;
                    if (var1152 < 0) {
                        var62 += var63;
                        var1041 += var1034;
                    }
                }
            } else {
                for (var1159 in var805...var46 + 1) {
                    var var1161: LevelMap = (var726._level == null ? null : var726._level.map);
                    var var1197: LevelMap;
                    var var1203: Array<Int>;
                    var var1204: Int;
                    var var1206: Int;
                    var var1208: Int;
                    var var1252: Bool;
                    if (!(var1159 >= 0 && var1159 < var1161.wid && var62 >= 0 && var62 < var1161.hei) || (var1159 >= 0 && var1159 < var1161.wid && var62 >= 0 && var62 < var1161.hei ? var1161.collisions[var1159 + var62 * var1161.wid] & 1 != 0 : true) && var1161.collisions[var1159 + var62 * var1161.wid] & 4 == 0) {
                        if (var725) {
                            if (var726._level == null) {
                                var1197 = null;
                            } else {
                                var1197 = var726._level.map;
                            }
                            if (var1159 >= 0 && var1159 < var1197.wid && var62 >= 0 && var62 < var1197.hei) {
                                var1208 = var1197.collisions[var1159 + var62 * var1197.wid];
                                if (var1208 & 8 != 0) {
                                    if (var1197.hasColl(var1159, var62 + 1)) {
                                        var rtIndex = var62 - 1;
                                        var1252 = var1159 >= 0 && var1159 < var1197.wid && rtIndex >= 0 && rtIndex < var1197.hei && var1197.collisions[var1159 + (rtIndex) * var1197.wid] & 512 != 0;
                                    } else {
                                        var1252 = true;
                                    }
                                } else {
                                    var1252 = false;
                                }
                            } else {
                                var1252 = false;
                            }
                        } else {
                            var1252 = false;
                        }
                    } else {
                        var1252 = true;
                    }
                    var var1262: Bool;
                    if (!var1252) {
                        var var1254: LevelMap = (var726._level == null ? null : var726._level.map);
                        var var1256: Int;
                        var1256 = cast(var37, Int);
                        var wid7: Int;
                        var var1259: Int;
                        var1259 = var1159 + var62 * var1254.wid;
                        if (var1259 >= var1254.fastSpots.length) {
                            var1262 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            var var1265: SpotFlags;
                            var1265 = var1254.fastSpots[var1259];
                            if (var1265 != null && (var1256 > 31 ? var1265.high : var1265.low) & 1 << var1256 != 0) { var1262 = true; } else { var1262 = false; }
                        }
                    } else {
                        var1262 = true;
                    }
                    if (!var1262) {
                        var1042 = false;
                        break;
                    }
                    var var1275: Int;
                    var1275 = var1041 - var1037;
                    var1041 = var1275;
                    if (var1275 < 0) {
                        var62 += var63;
                        var1041 += var1034;
                    }
                }
            }
            return var1042;
        }
        var var1279: Int = var769;
        var var1280: Int = var782;
        var var1281: Int = var791;
        var var1282: Int = var804;
        var var74: ((Int, Int) -> Bool) = (throughOneWays ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
        var var1287: Int;
        var var1289: Int;
        if (!(var74(var769, var782) && var74(var791, var804))) {
            return false;
        } else {
            var var1286: Int = var804 - var782;
            var1287 = var791 - var769;
            var1289 = (var1286 < 0 ? -var1286 : var1286);
        }
        var var1291: Int = (var1287 < 0 ? -var1287 : var1287);
        var var1292: Bool = var1289 > var1291;
        if (var1292) {
            var1279 = var782;
            var1280 = var769;
            var1281 = var804;
            var1282 = var791;
        }
        if (var1281 < var1279) {
            var var1293: Int = var1279;
            var1279 = var1281;
            var1281 = var1293;
            var var1294: Int = var1280;
            var1280 = var1282;
            var1282 = var1294;
        }
        var var1295: Int = var1281 - var1279;
        var var1296: Int = var1282 - var1280;
        var var1300T: Int = (var1296 < 0 ? -var1296 : var1296);
        var var1300: Int = Math.floor(var1300T);
        var var1304: Int = Math.floor(var1295 / 2.0);
        var var1305: Int = var1280;
        var var1306: Int = (var1280 < var1282 ? 1 : -1);
        var var1307: Bool = true;
        if (var1292) {
            for (var1311 in var1279...var1281 + 1) {
                var var1312: Bool;
                var1312 = var74(var1305, var1311);
                if (!var1312) {
                    var1307 = false;
                    break;
                }
                var var1314: Int;
                var1314 = var1304 - var1300;
                var1304 = var1314;
                if (var1314 < 0) {
                    var1305 += var1306;
                    var1304 += var1295;
                }
            }
        } else {
            for (var1321 in var1279...var1281 + 1) {
                var var1322: Bool;
                var1322 = var74(var1321, var1305);
                if (!var1322) {
                    var1307 = false;
                    break;
                }
                var var1324: Int;
                var1324 = var1304 - var1300;
                var1304 = var1324;
                if (var1324 < 0) {
                    var1305 += var1306;
                    var1304 += var1295;
                }
            }
        }
        return var1307;
            }
            return true;
        }
        return false;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var animId: String = null;
        var var5: Int = Type.enumIndex(this.currentNailAttackType);
        var var25: Bool;
        var walkOnGround: Bool;
        var var174: Bool;
        switch (var5) {
            case 0:
                var owner2: en.Hero = this.owner;
                if (owner2._level != null) {
                    var var10: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    if (var10 != null) {
                        var var52: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var cx2: Int = owner2.cx;
                        var var55: Int = owner2.cy + 1;
                        if (var52.hasColl(cx2, var55) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                            var25 = true;
                        } else if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            var var77: LevelMap;
                            if (owner2._level == null) {
                                var77 = null;
                            } else {
                                var77 = owner2._level.map;
                            }
                            var var79: Int = owner2.cx;
                            var var80: Int = owner2.cy;
                            var25 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                        } else {
                            var25 = false;
                        }
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = false;
                }
                if (var25) {
                    var ownerDx: Float = this.owner.dx;
                    walkOnGround = (ownerDx < 0.0 ? -ownerDx : ownerDx) <= this.owner.runSpd * 0.25;
                } else {
                    walkOnGround = false;
                }
                animId = '${cinf.animId}_${(walkOnGround ? "stand" : "run")}';
            case 1:
                var var108: String = "" + cinf.animId + "_";
                var owner3: en.Hero = this.owner;
                if (owner3._level != null) {
                    var var112: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    if (var112 != null) {
                        var var115: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var cx3: Int = owner3.cx;
                        var var120: Int = owner3.cy + 1;
                        if (var115.hasColl(cx3, var120) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                            var174 = true;
                        } else if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            var var154: LevelMap;
                            if (owner3._level == null) {
                                var154 = null;
                            } else {
                                var154 = owner3._level.map;
                            }
                            var var156: Int = owner3.cx;
                            var var157: Int = owner3.cy;
                            var174 = var156 >= 0 && var156 < var154.wid && var157 >= 0 && var157 < var154.hei && var154.collisions[var156 + var157 * var154.wid] & 512 != 0;
                        } else {
                            var174 = false;
                        }
                    } else {
                        var174 = false;
                    }
                } else {
                    var174 = false;
                }
                animId = var108 + (var174 ? "ground" : "air");
            case 2:
                animId = cinf.animId;
        }
        if (animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(animId, null, null).stopOnLastFrame();
            var var181: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float = cast(cinf.animSpd, Float);
                var181 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var181 = 1.0;
            }
            var var184: Float = var181 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var184;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            var fxId: String = null;
            var var11: Int = Type.enumIndex(this.currentNailAttackType);
            var owner2: en.Hero;
            var var30: Bool;
            var walkOnGround: Bool;
            var var105: String;
            var owner3: en.Hero;
            var var171: Bool;
            switch (var11) {
                case 0:
                    owner2 = this.owner;
                    if (owner2._level != null) {
                        var var16: LevelMap;
                        if (owner2._level == null) {
                            var16 = null;
                        } else {
                            var16 = owner2._level.map;
                        }
                        if (var16 != null) {
                            var var48: LevelMap;
                            if (owner2._level == null) {
                                var48 = null;
                            } else {
                                var48 = owner2._level.map;
                            }
                            var cx2: Int;
                            cx2 = owner2.cx;
                            var var51: Int;
                            var51 = owner2.cy + 1;
                            var var74: LevelMap;
                            var var76: Int;
                            var var77: Int;
                            if (var48.hasColl(cx2, var51) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                                var30 = true;
                            } else if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    var74 = null;
                                } else {
                                    var74 = owner2._level.map;
                                }
                                var76 = owner2.cx;
                                var77 = owner2.cy;
                                var30 = var76 >= 0 && var76 < var74.wid && var77 >= 0 && var77 < var74.hei && var74.collisions[var76 + var77 * var74.wid] & 512 != 0;
                            } else {
                                var30 = false;
                            }
                        } else {
                            var30 = false;
                        }
                    } else {
                        var30 = false;
                    }
                    if (var30) {
                        var ownerDx: Float;
                        ownerDx = this.owner.dx;
                        walkOnGround = (ownerDx < 0.0 ? -ownerDx : ownerDx) <= this.owner.runSpd * 0.25;
                    } else {
                        walkOnGround = false;
                    }
                    fxId = '${cinf.fxId}_${(walkOnGround ? "stand" : "run")}';
                case 1:
                    var105 = "" + cinf.fxId + "_";
                    owner3 = this.owner;
                    if (owner3._level != null) {
                        var var109: LevelMap;
                        if (owner3._level == null) {
                            var109 = null;
                        } else {
                            var109 = owner3._level.map;
                        }
                        if (var109 != null) {
                            var var112: LevelMap;
                            if (owner3._level == null) {
                                var112 = null;
                            } else {
                                var112 = owner3._level.map;
                            }
                            var cx3: Int;
                            cx3 = owner3.cx;
                            var var117: Int;
                            var117 = owner3.cy + 1;
                            var var151: LevelMap;
                            var var153: Int;
                            var var154: Int;
                            if (var112.hasColl(cx3, var117) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                                var171 = true;
                            } else if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var151 = null;
                                } else {
                                    var151 = owner3._level.map;
                                }
                                var153 = owner3.cx;
                                var154 = owner3.cy;
                                var171 = var153 >= 0 && var153 < var151.wid && var154 >= 0 && var154 < var151.hei && var151.collisions[var153 + var154 * var151.wid] & 512 != 0;
                            } else {
                                var171 = false;
                            }
                        } else {
                            var171 = false;
                        }
                    } else {
                        var171 = false;
                    }
                    fxId = var105 + (var171 ? "ground" : "air");
                case 2:
                    fxId = cinf.fxId;
            }
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), fxId, null, null);
        }
    }

    public override function isPlayingAttackAnim(): Bool {
        return false;
    }

    public function dirInputValueHorizontal(): Float {
        var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
        var var3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(null);
        var rtAxis11_204 = 11;
        var rtAxis13_204 = 13;
        var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
        var var52: Float;
        if (ownerController.manualLock || ownerController.parent.isLocked || (ownerController.parent.exclusiveId != null && ownerController.parent.exclusiveId != ownerController.id) || Sys.time() < ownerController.parent.suspendTimer) {
            var52 = 0.0;
        } else {
            var parent3: tool.Controller = ownerController.parent;
            var var21: Int = parent3.get_bindings().primary[rtAxis11_204];
            var var60: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var21 < 0) {
                var60 = false;
            } else {
                var60 = hxd.Key.isDown(var21);
            }
            var var26: Bool;
            if (!var60) {
                var var64: Int;
                var64 = parent3.get_bindings().secondary[rtAxis11_204];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var64 < 0) {
                    var26 = false;
                } else {
                    var26 = hxd.Key.isDown(var64);
                }
            } else {
                var26 = true;
            }
            var var28: Bool;
            if (!var26) {
                var var76: Int;
                var76 = parent3.get_bindings().third[rtAxis11_204];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var76 < 0) {
                    var28 = false;
                } else {
                    var28 = hxd.Key.isDown(var76);
                }
            } else {
                var28 = true;
            }
            if (!(!var28 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis11_204]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis11_204])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis11_204])) {
                var52 = -1.0 * var3;
            } else {
                var parent2: tool.Controller;
                parent2 = ownerController.parent;
                var var115: Int;
                var115 = parent2.get_bindings().primary[rtAxis13_204];
                var var125: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var115 < 0) {
                    var125 = false;
                } else {
                    var125 = hxd.Key.isDown(var115);
                }
                var var31: Bool;
                if (!var125) {
                    var var129: Int;
                    var129 = parent2.get_bindings().secondary[rtAxis13_204];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var129 < 0) {
                        var31 = false;
                    } else {
                        var31 = hxd.Key.isDown(var129);
                    }
                } else {
                    var31 = true;
                }
                var var33: Bool;
                if (!var31) {
                    var var141: Int;
                    var141 = parent2.get_bindings().third[rtAxis13_204];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var141 < 0) {
                        var33 = false;
                    } else {
                        var33 = hxd.Key.isDown(var141);
                    }
                } else {
                    var33 = true;
                }
                if (!(!var33 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis13_204]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis13_204])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis13_204])) {
                    var52 = 1.0 * var3;
                } else {
                    if (ownerController.parent.gc == null) {
                        var52 = 0.0;
                    } else {
                        var var179: Float;
                        var179 = 0.0;
                        for (var183 in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = ownerController.parent.gc;
                            var var189: Float;
                            if (leftDeadZone2 == null) {
                                var189 = -1.0;
                            } else {
                                var var190: Float;
                                var190 = cast(leftDeadZone2, Float);
                                var189 = (var190 < 0.0 ? 0.0 : (var190 > 1.0 ? 1.0 : var190));
                            }
                            var var208: Float;
                            if (parentGc.device != null) {
                                var var193: Int;
                                var193 = GamePad.MAPPING[var183];
                                var var202: Float = (var193 > -1 && var193 < parentGc.device.values.length ? parentGc.device.values[var193] : 0.0);
                                var var207: Float = (var189 < 0.0 ? parentGc.deadZone : var189);
                                var208 = (-var207 < var202 && var202 < var207 ? 0.0 : var202);
                            } else {
                                var208 = 0.0;
                            }
                            var179 += var208;
                        }
                        var52 = var179 * var3;
                    }
                }
            }
        }
        return var52;
    }

    public function dirInputValueVertical(): Float {
        var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
        var var3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(true);
        var rtAxis12_202 = 12;
        var rtAxis10_202 = 10;
        var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
        var var53: Float;
        if (ownerController.manualLock || ownerController.parent.isLocked || (ownerController.parent.exclusiveId != null && ownerController.parent.exclusiveId != ownerController.id) || Sys.time() < ownerController.parent.suspendTimer) {
            var53 = 0.0;
        } else {
            var parent3: tool.Controller = ownerController.parent;
            var var21: Int = parent3.get_bindings().primary[rtAxis12_202];
            var var61: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var21 < 0) {
                var61 = false;
            } else {
                var61 = hxd.Key.isDown(var21);
            }
            var var26: Bool;
            if (!var61) {
                var var65: Int;
                var65 = parent3.get_bindings().secondary[rtAxis12_202];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var65 < 0) {
                    var26 = false;
                } else {
                    var26 = hxd.Key.isDown(var65);
                }
            } else {
                var26 = true;
            }
            var var28: Bool;
            if (!var26) {
                var var77: Int;
                var77 = parent3.get_bindings().third[rtAxis12_202];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var77 < 0) {
                    var28 = false;
                } else {
                    var28 = hxd.Key.isDown(var77);
                }
            } else {
                var28 = true;
            }
            if (!(!var28 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis12_202]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis12_202])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis12_202])) {
                var53 = -1.0 * var3;
            } else {
                var parent2: tool.Controller;
                parent2 = ownerController.parent;
                var var116: Int;
                var116 = parent2.get_bindings().primary[rtAxis10_202];
                var var126: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var116 < 0) {
                    var126 = false;
                } else {
                    var126 = hxd.Key.isDown(var116);
                }
                var var31: Bool;
                if (!var126) {
                    var var130: Int;
                    var130 = parent2.get_bindings().secondary[rtAxis10_202];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var130 < 0) {
                        var31 = false;
                    } else {
                        var31 = hxd.Key.isDown(var130);
                    }
                } else {
                    var31 = true;
                }
                var var33: Bool;
                if (!var31) {
                    var var142: Int;
                    var142 = parent2.get_bindings().third[rtAxis10_202];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var142 < 0) {
                        var33 = false;
                    } else {
                        var33 = hxd.Key.isDown(var142);
                    }
                } else {
                    var33 = true;
                }
                if (!(!var33 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis10_202]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis10_202])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis10_202])) {
                    var53 = 1.0 * var3;
                } else {
                    if (ownerController.parent.gc == null) {
                        var53 = 0.0;
                    } else {
                        var var180: Float;
                        var180 = 0.0;
                        for (var184 in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = ownerController.parent.gc;
                            var var190: Float;
                            if (leftDeadZone2 == null) {
                                var190 = -1.0;
                            } else {
                                var var191: Float;
                                var191 = cast(leftDeadZone2, Float);
                                var190 = (var191 < 0.0 ? 0.0 : (var191 > 1.0 ? 1.0 : var191));
                            }
                            var var209: Float;
                            if (parentGc.device != null) {
                                var var194: Int;
                                var194 = GamePad.MAPPING[var184];
                                var var203: Float = (var194 > -1 && var194 < parentGc.device.values.length ? parentGc.device.values[var194] : 0.0);
                                var var208: Float = (var190 < 0.0 ? parentGc.deadZone : var190);
                                var209 = (-var208 < var203 && var203 < var208 ? 0.0 : var203);
                            } else {
                                var209 = 0.0;
                            }
                            var180 += var209;
                        }
                        var53 = var180 * var3;
                    }
                }
            }
        }
        return var53;
    }

    public override function onBeforeCurSkillPrepare(): Void { var horInputValue: Float = this.dirInputValueHorizontal();
var verInputValue: Float = this.dirInputValueVertical();
var isHorizontalInput: Bool = (verInputValue < 0.0 ? -verInputValue : verInputValue) < cast(this.itemInf.props.ang, Float);
var attackType: tool.weap.PureNailAttackType = tool.weap.PureNailAttackType.PureNailHorizontal;
if (!isHorizontalInput) {
    if (verInputValue > 0.0) {
        attackType = tool.weap.PureNailAttackType.PureNailUp;
    } else {
        var var28: Bool = false;
        var owner2: en.Hero = this.owner;
        if (owner2._level != null) {
            var var15: LevelMap = (owner2._level == null ? null : owner2._level.map);
            if (var15 != null) {
                var var34: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var cx2: Int = owner2.cx;
                var var36: Int = owner2.cy + 1;
                if (var34.hasColl(cx2, var36) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                    var28 = true;
                } else if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                    var var60: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var var62: Int = owner2.cx;
                    var var63: Int = owner2.cy;
                    var28 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                } else {
                    var28 = false;
                }
            } else {
                var28 = false;
            }
        } else {
            var28 = false;
        }
        if (!var28) {
            attackType = tool.weap.PureNailAttackType.PureNailDown;
        }
    }
}
var var79: Int = Type.enumIndex(attackType);
switch (var79) {
    case 0:
        var79 = (super.get_cycle() <= 1 && super.get_cycle() != 0 ? 1 : 0);
    case 1:
        var79 = 2;
    case 2:
        var79 = 3;
}
super.set_cycle(var79);
this.currentNailAttackType = attackType; }

    public override function airControlOwner(): Void {
        var ok: Bool = this.wInfos.airControlAlways;
        if (ok) {
            this.owner.airControl();
        }
    }

    public override function isReady(): Bool {
        if (super.isReady()) {
            return !this.owner.cd.fastCheck.exists(1421869056);
        }
        return false;
    }
}
