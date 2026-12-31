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
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (this.canHit(e2, null)) {
                this.hitFromWeapon(e2);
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
        ownerCd.setF("pureNailCooldown", super.get_curSkillInf().lockCtrlAfter * ownerCd2.baseFps, false);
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
                var enumIndex: Int;
                enumIndex = Type.enumIndex(this.currentNailAttackType);
                switch (enumIndex) {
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
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            if (owner._level != null) {
                var levelMap: LevelMap = (owner._level == null ? null : owner._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                    var cx2: Int = owner.cx;
                    var belowOwnerCy: Int = owner.cy + 1;
                    if (levelMap2.hasColl(cx2, belowOwnerCy) && owner.yr >= (owner._level == null ? null : owner._level.map).getGroundYr(owner.cx, owner.cy, owner.xr, owner.yr) && owner.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!owner.ignoreSlopes && Math.abs(owner.dy) < 0.1) {
                            var levelMap3: LevelMap;
                            if (owner._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner._level.map;
                            }
                            var cx: Int = owner.cx;
                            var cy: Int = owner.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.jumpStreakCount = 0;
        }
    }

    public function checkLevelTrapsHit(): Void {
        var omitted: Null<Int> = null;
        var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
        for (e in (cast this.owner._level.entitiesByClass.get(41441) : Array<en.LevelTrap>)) {
            var throughOneWays: Bool;
            throughOneWays = cast(super.get_curSkillInf().props.limit, Float) > 0.0;
            var flag: Bool;
            if (!this.destroyed) {
                var owner2: en.Hero;
                owner2 = this.owner;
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
                            var areaRelativeTo2: Entity;
                            areaRelativeTo2 = area.relativeTo;
                            value = ((areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0) + area.x * area.relativeTo.dir;
                        }
                        var flag3: Bool;
                        if (value >= (((e.cx + e.xr) * 24.0) - e.radius) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var areaRelativeTo3: Entity;
                                areaRelativeTo3 = area.relativeTo;
                                value2 = ((areaRelativeTo3.cx + areaRelativeTo3.xr) * 24.0) + area.x * area.relativeTo.dir;
                            }
                            flag3 = value2 < (((e.cx + e.xr) * 24.0) + e.radius) + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    value3 = ((areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo8: Entity;
                                    areaRelativeTo8 = area.relativeTo;
                                    value3 = ((areaRelativeTo8.cy + areaRelativeTo8.yr) * 24.0) - areaRelativeTo8.hei * 0.5 + area.y;
                                }
                            }
                            flag4 = value3 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    value4 = ((areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    value4 = ((areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0) - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value4 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            value5 = ((areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0) + area.x * area.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value5 >= (((e.cx + e.xr) * 24.0) - e.radius) - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                value6 = ((areaRelativeTo15.cx + areaRelativeTo15.xr) * 24.0) + area.x * area.relativeTo.dir;
                            }
                            flag5 = value6 < (((e.cx + e.xr) * 24.0) + e.radius) + area.widPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    value7 = ((areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    value7 = ((areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0) - areaRelativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            flag6 = value7 >= ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) - e.hei * 0.5) - area.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo22: Entity;
                                    areaRelativeTo22 = area.relativeTo;
                                    value8 = ((areaRelativeTo22.cy + areaRelativeTo22.yr) * 24.0) - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo24: Entity;
                                    areaRelativeTo24 = area.relativeTo;
                                    value8 = ((areaRelativeTo24.cy + areaRelativeTo24.yr) * 24.0) - areaRelativeTo24.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value8 < ((((e.cy + e.yr) * 24.0) - e.hei * 0.5) + e.hei * 0.5) + area.heiPx * 0.5;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var areaRelativeTo25: Entity;
                            areaRelativeTo25 = area.relativeTo;
                            value9 = (areaRelativeTo25.cx + areaRelativeTo25.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo28: Entity;
                                areaRelativeTo28 = area.relativeTo;
                                value10 = (areaRelativeTo28.cy + areaRelativeTo28.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo30: Entity;
                                areaRelativeTo30 = area.relativeTo;
                                value10 = (areaRelativeTo30.cy + areaRelativeTo30.yr) * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                            }
                        }
                        var eX: Float;
                        eX = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float;
                        eCenterY = ((e.cy + e.yr) * 24.0) - e.hei * 0.5;
                        flag2 = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= ((area.widPx / 24.0 * 24.0 * 0.5) + e.radius) * ((area.widPx / 24.0) * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var areaRelativeTo31: Entity;
                            areaRelativeTo31 = area.relativeTo;
                            value13 = (areaRelativeTo31.cx + areaRelativeTo31.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if (((e.cx + e.xr) * 24.0) >= (value13 - area.widPx * 0.5) - e.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var areaRelativeTo33: Entity;
                                areaRelativeTo33 = area.relativeTo;
                                value14 = (areaRelativeTo33.cx + areaRelativeTo33.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag7 = (e.cx + e.xr) * 24.0 < (value14 + area.widPx * 0.5) + e.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        var flag9: Bool;
                        if (flag7) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo36: Entity;
                                    areaRelativeTo36 = area.relativeTo;
                                    value15 = (areaRelativeTo36.cy + areaRelativeTo36.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo38: Entity;
                                    areaRelativeTo38 = area.relativeTo;
                                    value15 = (areaRelativeTo38.cy + areaRelativeTo38.yr) * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                }
                            }
                            var eY: Float;
                            eY = (e.cy + e.yr) * 24.0;
                            var value17: Float;
                            value17 = eY - e.hei * 0.5;
                            var value18: Float;
                            value18 = value15 - area.heiPx * 0.5;
                            flag9 = value17 >= value18 - e.radius * 0.75;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            var value19: Float;
                            if (area.relativeTo == null) {
                                value19 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo40: Entity;
                                    areaRelativeTo40 = area.relativeTo;
                                    var cy27: Float;
                                    cy27 = areaRelativeTo40.cy;
                                    var value20: Float;
                                    value20 = cy27 + areaRelativeTo40.yr;
                                    value19 = value20 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo42: Entity;
                                    areaRelativeTo42 = area.relativeTo;
                                    var cy29: Float;
                                    cy29 = areaRelativeTo42.cy;
                                    var value21: Float;
                                    value21 = cy29 + areaRelativeTo42.yr;
                                    value19 = value21 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                }
                            }
                            var eCy14: Float;
                            eCy14 = e.cy;
                            var value22: Float;
                            value22 = (eCy14 + e.yr) * 24.0;
                            var value23: Float;
                            value23 = value22 - e.hei * 0.5;
                            var value24: Float;
                            value24 = value19 + area.heiPx * 0.5;
                            flag2 = value23 < value24 + e.radius * 0.75;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            }
            } else {
                flag2 = false;
            }
            var levelTrapsHit: Bool;
            if (flag2) {
                var levelMap: LevelMap;
                levelMap = this.owner._level.map;
                var eCx15: Int;
                eCx15 = e.cx;
                var eCy15: Int;
                eCy15 = e.cy;
                var flag10: Bool;
                if (eCx15 >= 0 && eCx15 < levelMap.wid && eCy15 >= 0 && eCy15 < levelMap.hei) {
                    flag10 = levelMap.collisions[eCx15 + eCy15 * levelMap.wid] & 1 != 0;
                } else {
                    flag10 = true;
                }
                if (!flag10) {
                    var owner4: Entity;
                    owner4 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e, en.inter.Door);
                    var flag11: Bool;
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        flag11 = false;
                    } else {
                        var levelMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var eCx16: Int;
                        eCx16 = e.cx;
                        var eCy16: Int;
                        eCy16 = e.cy;
                        if (eCx16 >= 0 && eCx16 < levelMap.wid && eCy16 >= 0 && eCy16 < levelMap.hei) {
                            flag11 = levelMap.collisions[eCx16 + eCy16 * levelMap.wid] & 1 != 0;
                        } else {
                            flag11 = true;
                        }
                    }
                    if (flag11) {
                        levelTrapsHit = owner4.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || owner4.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx17: Float;
                        cx17 = owner4.cx;
                        var cx: Int;
                        cx = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                        var cy31: Float;
                        cy31 = owner4.cy;
                        var value25: Float;
                        value25 = (cy31 + owner4.yr) * 24.0;
                        var cy: Int;
                        cy = Std.int((value25 - owner4.hei * 0.5) / 24.0);
                        var eCx19: Float;
                        eCx19 = e.cx;
                        var cx2: Int;
                        cx2 = Std.int((eCx19 + e.xr) * 24.0 / 24.0);
                        var eCy19: Float;
                        eCy19 = e.cy;
                        var value26: Float;
                        value26 = (eCy19 + e.yr) * 24.0;
                        var cy2: Int;
                        cy2 = Std.int((value26 - e.hei * 0.5) / 24.0);
                        if (omitted != null) {
                            var n9: Int;
                            n9 = cx;
                            var n10: Int;
                            n10 = cy;
                            var n: Int;
                            n = cx2;
                            var n2: Int;
                            n2 = cy2;
                            var levelMap2: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var flag8: Bool;
                            flag8 = (cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei) && (!(levelMap2.hasColl(cx, cy) && levelMap2.collisions[cx + cy * levelMap2.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); cx >= 0 && cx < probeMap.wid && cy >= 0 && cy < probeMap.hei && (probeMap.collisions[cx + cy * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(cx, cy + 1)) || ({ var probeY: Int = cy - 1; cx >= 0 && cx < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[cx + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var flag12: Bool;
                            if (!flag8) {
                                var levelMap3: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var n11: Int;
                                n11 = cast(null, Int);
                                var cellIdx: Int;
                                cellIdx = cx + cy * levelMap3.wid;
                                if (cellIdx >= levelMap3.fastSpots.length) {
                                    flag12 = false;
                                } else {
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap3.fastSpots[cellIdx];
                                    if (fastSpot != null && (n11 > 31 ? fastSpot.high : fastSpot.low) & 1 << n11 != 0) { flag12 = true; } else { flag12 = false; }
                                }
                            } else {
                                flag12 = true;
                            }
                            var flag13: Bool;
                            if (flag12) {
                                var levelMap4: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var flag14: Bool;
                                flag14 = (cx2 >= 0 && cx2 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei) && (!(levelMap4.hasColl(cx2, cy2) && levelMap4.collisions[cx2 + cy2 * levelMap4.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); cx2 >= 0 && cx2 < probeMap.wid && cy2 >= 0 && cy2 < probeMap.hei && (probeMap.collisions[cx2 + cy2 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(cx2, cy2 + 1)) || ({ var probeY: Int = cy2 - 1; cx2 >= 0 && cx2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[cx2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                var flag15: Bool;
                                if (!flag14) {
                                    var levelMap5: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var n13: Int;
                                    n13 = cast(null, Int);
                                    var cellIdx: Int;
                                    cellIdx = cx2 + cy2 * levelMap5.wid;
                                    if (cellIdx >= levelMap5.fastSpots.length) {
                                        flag15 = false;
                                    } else {
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap5.fastSpots[cellIdx];
                                        if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag15 = true; } else { flag15 = false; }
                                    }
                                } else {
                                    flag15 = true;
                                }
                                flag13 = !flag15;
                            } else {
                                flag13 = true;
                            }
                            if (flag13) {
                                levelTrapsHit = false;
                            } else {
                                var dy: Int;
                                dy = cy2 - cy;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDy: Int;
                                absDy = (dy < 0 ? -dy : dy);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var steep: Bool;
                                steep = absDy > absDx;
                                if (steep) {
                                    n9 = cy;
                                    n10 = cx;
                                    n = cy2;
                                    n2 = cx2;
                                }
                                if (n < n9) {
                                    var n19: Int;
                                    n19 = n9;
                                    n9 = n;
                                    n = n19;
                                    var n20: Int;
                                    n20 = n10;
                                    n10 = n2;
                                    n2 = n20;
                                }
                                var diff: Int;
                                diff = n - n9;
                                var diff2: Int;
                                diff2 = n2 - n10;
                                var absDiff2: Int;
                                var absDiff: Int = (diff2 < 0 ? -diff2 : diff2);
                                absDiff2 = Math.floor(absDiff);
                                var n25: Int;
                                n25 = Math.floor(diff / 2.0);
                                var n3: Int;
                                n3 = n10;
                                var n4: Int;
                                n4 = (n10 < n2 ? 1 : -1);
                                var levelTrapsHit2: Bool;
                                levelTrapsHit2 = true;
                                if (steep) {
                                    for (i in n9...n + 1) {
                                        var levelMap6: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var flag18: Bool;
                                        flag18 = (n3 >= 0 && n3 < levelMap6.wid && i >= 0 && i < levelMap6.hei) && (!(levelMap6.hasColl(n3, i) && levelMap6.collisions[n3 + i * levelMap6.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); n3 >= 0 && n3 < probeMap.wid && i >= 0 && i < probeMap.hei && (probeMap.collisions[n3 + i * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n3, i + 1)) || ({ var probeY: Int = i - 1; n3 >= 0 && n3 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n3 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                        var flag19: Bool;
                                        if (!flag18) {
                                            var levelMap7: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                            var n26: Int;
                                            n26 = cast(null, Int);
                                            var cellIdx: Int;
                                            cellIdx = n3 + i * levelMap7.wid;
                                            if (cellIdx >= levelMap7.fastSpots.length) {
                                                flag19 = false;
                                            } else {
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap7.fastSpots[cellIdx];
                                                if (fastSpot3 != null && (n26 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n26 != 0) { flag19 = true; } else { flag19 = false; }
                                            }
                                        } else {
                                            flag19 = true;
                                        }
                                        if (!flag19) {
                                            levelTrapsHit2 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n25 - absDiff2;
                                        n25 = diff2;
                                        if (diff2 < 0) {
                                            n3 += n4;
                                            n25 += diff;
                                        }
                                    }
                                } else {
                                    for (i2 in n9...n + 1) {
                                        var levelMap8: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var flag20: Bool;
                                        flag20 = (i2 >= 0 && i2 < levelMap8.wid && n3 >= 0 && n3 < levelMap8.hei) && (!(levelMap8.hasColl(i2, n3) && levelMap8.collisions[i2 + n3 * levelMap8.wid] & 4 == 0)) || (throughOneWays && ({ var probeMap: LevelMap = (owner4._level == null ? null : owner4._level.map); i2 >= 0 && i2 < probeMap.wid && n3 >= 0 && n3 < probeMap.hei && (probeMap.collisions[i2 + n3 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(i2, n3 + 1)) || ({ var probeY: Int = n3 - 1; i2 >= 0 && i2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[i2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                        var flag21: Bool;
                                        if (!flag20) {
                                            var levelMap9: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                            var n29: Int;
                                            n29 = cast(null, Int);
                                            var cellIdx: Int;
                                            cellIdx = i2 + n3 * levelMap9.wid;
                                            if (cellIdx >= levelMap9.fastSpots.length) {
                                                flag21 = false;
                                            } else {
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap9.fastSpots[cellIdx];
                                                if (fastSpot4 != null && (n29 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n29 != 0) { flag21 = true; } else { flag21 = false; }
                                            }
                                        } else {
                                            flag21 = true;
                                        }
                                        if (!flag21) {
                                            levelTrapsHit2 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n25 - absDiff2;
                                        n25 = diff2;
                                        if (diff2 < 0) {
                                            n3 += n4;
                                            n25 += diff;
                                        }
                                    }
                                }
                                levelTrapsHit = levelTrapsHit2;
                            }
                        } else {
                            var n32: Int;
                            n32 = cx;
                            var n33: Int;
                            n33 = cy;
                            var n34: Int;
                            n34 = cx2;
                            var n35: Int;
                            n35 = cy2;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (throughOneWays ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                            if (!(isPositionEmptyWithoutOneWay(cx, cy) && isPositionEmptyWithoutOneWay(cx2, cy2))) {
                                levelTrapsHit = false;
                            } else {
                                var dy: Int;
                                dy = cy2 - cy;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDy: Int;
                                absDy = (dy < 0 ? -dy : dy);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var steep: Bool;
                                steep = absDy > absDx;
                                if (steep) {
                                    n32 = cy;
                                    n33 = cx;
                                    n34 = cy2;
                                    n35 = cx2;
                                }
                                if (n34 < n32) {
                                    var n40: Int;
                                    n40 = n32;
                                    n32 = n34;
                                    n34 = n40;
                                    var n41: Int;
                                    n41 = n33;
                                    n33 = n35;
                                    n35 = n41;
                                }
                                var diff: Int;
                                diff = n34 - n32;
                                var diff2: Int;
                                diff2 = n35 - n33;
                                var absDiff2: Int;
                                var absDiff: Int = (diff2 < 0 ? -diff2 : diff2);
                                absDiff2 = Math.floor(absDiff);
                                var n46: Int;
                                n46 = Math.floor(diff / 2.0);
                                var n47: Int;
                                n47 = n33;
                                var n48: Int;
                                n48 = (n33 < n35 ? 1 : -1);
                                var levelTrapsHit2: Bool;
                                levelTrapsHit2 = true;
                                if (steep) {
                                    for (i3 in n32...n34 + 1) {
                                        var isPositionEmptyWithoutOneWay2: Bool;
                                        isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n47, i3);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            levelTrapsHit2 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n46 - absDiff2;
                                        n46 = diff2;
                                        if (diff2 < 0) {
                                            n47 += n48;
                                            n46 += diff;
                                        }
                                    }
                                } else {
                                    for (i4 in n32...n34 + 1) {
                                        var isPositionEmptyWithoutOneWay2: Bool;
                                        isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n47);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            levelTrapsHit2 = false;
                                            break;
                                        }
                                        var diff2: Int;
                                        diff2 = n46 - absDiff2;
                                        n46 = diff2;
                                        if (diff2 < 0) {
                                            n47 += n48;
                                            n46 += diff;
                                        }
                                    }
                                }
                                levelTrapsHit = levelTrapsHit2;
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
                    var hitObjectSounds: Array<hxd.res.Sound>;
                    hitObjectSounds = cast this.hitObjectSounds;
                    var sfx: hxd.res.Sound = hitObjectSounds[super.get_cycle()];
                    if (sfx != null) {
                        this.owner._level.lAudio.playEvent(sfx, null, null, null);
                    }
                }
                return;
            }
        }
    }

    public function checkFriendSkinUnlock(): Void {
        var jumpStreakCount: Float = this.jumpStreakCount;
        var value: Float = cast((cast Data.truelle.byId.get("PureNailSkinUnlock") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float);
        if (jumpStreakCount >= value && !this.owner._level.game.user.itemMeta.hasRevealedItem("HollowKnight") && !this.owner._level.game.hero.hasBlueprint("HollowKnight")) {
            this.owner._level.game.user.itemMeta.unlockItem("HollowKnight");
            this.owner._level.game.log.blueprint("HollowKnight", "Enigma", true, false);
            this.owner._level.viewport.shakeS(0.4, 0.4, 0.4);
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.dust((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 16777215);
            var value2: Null<Float> = 0.3;
            var value3: Null<Float> = cast 1;
            if (value3 == null) {
                value3 = 0.1;
            }
            if (value2 == null) {
                value2 = 0.35;
            }
            this.owner._level.fx.customMask(16777215, cast(value2, Float), 0.04, cast(value3, Float), cast(value3, Float) * 1.5, null);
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
                var owner: en.Hero = this.owner;
                var levelMap: LevelMap = (owner._level == null ? null : owner._level.map);
                var flag: Bool;
                if (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                    if (levelMap.hasCollEq(cx, cy, 225, 1)) {
                        var flag2: Bool;
                        if (cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                            if (levelMap.collisions[cx + cy * levelMap.wid] & 8 != 0) {
                                if (levelMap.hasColl(cx, cy + 1)) {
                                    var cy1: Int = cy - 1;
                                    flag2 = cx >= 0 && cx < levelMap.wid && cy1 >= 0 && cy1 < levelMap.hei && levelMap.collisions[cx + cy1 * levelMap.wid] & 512 != 0;
                                } else {
                                    flag2 = true;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                        flag = !flag2;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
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
            var area2: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
            area = area2;
        }
        var throughOneWays: Bool = cast(super.get_curSkillInf().props.limit, Float) > 0.0;
        var flag: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed && e.canBeHit()) {
            var owner2: en.Hero = this.owner;
            flag = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if ((flag && area != null) && (e.life > 0 && !e.destroyed)) {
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
                        flag4 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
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
                        flag2 = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag2 = false;
                    }
                } else {
                    var value5: Float;
                    if (area.relativeTo == null) {
                        value5 = area.x;
                    } else {
                        var areaRelativeTo7: Entity = area.relativeTo;
                        value5 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                    }
                    var flag5: Bool;
                    if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var areaRelativeTo8: Entity = area.relativeTo;
                            value6 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        flag5 = value6 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                    } else {
                        flag5 = false;
                    }
                    var flag6: Bool;
                    if (flag5) {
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
                        flag6 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                    } else {
                        flag6 = false;
                    }
                    if (flag6) {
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
                        flag2 = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                    } else {
                        flag2 = false;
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
                    flag2 = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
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
        } else {
            flag2 = false;
        }
        if (flag2) {
            var levelMap: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var hasColl: Bool = levelMap.hasColl(eCx, eCy);

        var hasColl2: Bool;
            if (!hasColl) {
            var owner3: en.Hero = this.owner;
            var throughOneWays2: Bool = throughOneWays;
            var n: Null<Int> = null;
            var owner: Entity = owner3;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var eCx2: Int = e.cx;
                var eCy2: Int = e.cy;
                hasColl2 = levelMap.hasColl(eCx2, eCy2);
            } else {
                hasColl2 = false;
            }
        if (hasColl2) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var ownerCx: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
        var ownerCenterCy: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n7: Int = ownerCx;
            var n2: Int = ownerCenterCy;
            var n8: Int = eCx;
            var n9: Int = eCenterCy;
            var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
            var levelMap3: LevelMap;
            var flag7: Bool;
            if (ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) {
                if (levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                    if (throughOneWays) {
                        if (owner3._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = owner3._level.map;
                        }
                        if ((ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) && (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0)) {
                            var rtIndex = ownerCenterCy - 1;
                            flag7 = !(levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) || ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                        } else {
                            flag7 = false;
                        }
                    } else {
                        flag7 = false;
                    }
                } else {
                    flag7 = true;
                }
            } else {
                if (throughOneWays) {
                    if (owner3._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = owner3._level.map;
                    }
                    if ((ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) && (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0)) {
                        if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                            var rtIndex = ownerCenterCy - 1;
                            flag7 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                        } else {
                            flag7 = true;
                        }
                    } else {
                        flag7 = false;
                    }
                } else {
                    flag7 = false;
                }
            }
            var flag10: Bool;
            if (!flag7) {
                var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var n10: Int = cast(n, Int);
                var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
                if (cellIdx >= levelMap4.fastSpots.length) {
                    flag10 = false;
                } else {
                    var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag10 = true; } else { flag10 = false; }
                }
            } else {
                flag10 = true;
            }
            var flag11: Bool;
            if (flag10) {
                var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var levelMap6: LevelMap;
                var flag12: Bool;
                if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                    if (throughOneWays) {
                        if (owner3._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = owner3._level.map;
                        }
                        if ((eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) && (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0)) {
                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                var rtIndex = eCenterCy - 1;
                                flag12 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                    flag12 = true;
                }
                var flag13: Bool;
                if (!flag12) {
                    var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var n12: Int = cast(n, Int);
                    var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                    if (cellIdx >= levelMap7.fastSpots.length) {
                        flag13 = false;
                    } else {
                        var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag13 = true; } else { flag13 = false; }
                    }
                } else {
                    flag13 = true;
                }
                flag11 = !flag13;
            } else {
                flag11 = true;
            }
            if (flag11) {
                return false;
            }
            var diff: Int = eCenterCy - ownerCenterCy;
            var diff2: Int = eCx - ownerCx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag14: Bool = absDiff > absDiff2;
            if (flag14) {
                n7 = ownerCenterCy;
                n2 = ownerCx;
                n8 = eCenterCy;
                n9 = eCx;
            }
            if (n8 < n7) {
                var n18: Int = n7;
                n7 = n8;
                n8 = n18;
                var n19: Int = n2;
                n2 = n9;
                n9 = n19;
            }
            var diff3: Int = n8 - n7;
            var diff4: Int = n9 - n2;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n24: Int = Math.floor(diff3 / 2.0);
            var n25: Int = n2;
            var n26: Int = (n2 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag14) {
                for (i in n7...n8 + 1) {
                    var levelMap8: LevelMap = (owner._level == null ? null : owner._level.map);
                    var levelMap9: LevelMap;
                    var list: Array<Int>;
                    var n27: Int;
                    var n28: Int;
                    var flag15: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (throughOneWays2) {
                            if (owner._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = owner._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                var collision: Int = levelMap9.collisions[n25 + i * levelMap9.wid];
                                if (collision & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag15 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag15 = true;
                                    }
                                } else {
                                    flag15 = false;
                                }
                            } else {
                                flag15 = false;
                            }
                        } else {
                            flag15 = false;
                        }
                    } else {
                        flag15 = true;
                    }
                    var flag16: Bool;
                    if (!flag15) {
                        var levelMap10: LevelMap = (owner._level == null ? null : owner._level.map);
                        var n29: Int = cast(n, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            flag16 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag16 = true; } else { flag16 = false; }
                        }
                    } else {
                        flag16 = true;
                    }
                    if (!flag16) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            } else {
                for (i2 in n7...n8 + 1) {
                    var levelMap11: LevelMap = (owner._level == null ? null : owner._level.map);
                    var levelMap12: LevelMap;
                    var list2: Array<Int>;
                    var n32: Int;
                    var n33: Int;
                    var collision2: Int;
                    var flag17: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (throughOneWays2) {
                            if (owner._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = owner._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                collision2 = levelMap12.collisions[i2 + n25 * levelMap12.wid];
                                if (collision2 & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag17 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                    } else {
                                        flag17 = true;
                                    }
                                } else {
                                    flag17 = false;
                                }
                            } else {
                                flag17 = false;
                            }
                        } else {
                            flag17 = false;
                        }
                    } else {
                        flag17 = true;
                    }
                    var flag18: Bool;
                    if (!flag17) {
                        var levelMap13: LevelMap = (owner._level == null ? null : owner._level.map);
                        var n34: Int;
                        n34 = cast(n, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap13.wid;
                        if (cellIdx >= levelMap13.fastSpots.length) {
                            flag18 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n34 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n34 != 0) { flag18 = true; } else { flag18 = false; }
                        }
                    } else {
                        flag18 = true;
                    }
                    if (!flag18) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            }
            return result;
        }
        var n37: Int = ownerCx;
        var n38: Int = ownerCenterCy;
        var n39: Int = eCx;
        var n40: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (throughOneWays ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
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
        var flag19: Bool = absDiff4 > absDiff;
        if (flag19) {
            n37 = ownerCenterCy;
            n38 = ownerCx;
            n39 = eCenterCy;
            n40 = eCx;
        }
        if (n39 < n37) {
            var n45: Int = n37;
            n37 = n39;
            n39 = n45;
            var n46: Int = n38;
            n38 = n40;
            n40 = n46;
        }
        var diff2: Int = n39 - n37;
        var diff3: Int = n40 - n38;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n51: Int = Math.floor(diff2 / 2.0);
        var n52: Int = n38;
        var n53: Int = (n38 < n40 ? 1 : -1);
        var result2: Bool = true;
        if (flag19) {
            for (i3 in n37...n39 + 1) {
                var isPositionEmptyWithoutOneWay2: Bool;
                isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n52, i3);
                if (!isPositionEmptyWithoutOneWay2) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n51 - absDiff3;
                n51 = diff;
                if (diff < 0) {
                    n52 += n53;
                    n51 += diff2;
                }
            }
        } else {
            for (i4 in n37...n39 + 1) {
                var isPositionEmptyWithoutOneWay2: Bool;
                isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n52);
                if (!isPositionEmptyWithoutOneWay2) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n51 - absDiff3;
                n51 = diff;
                if (diff < 0) {
                    n52 += n53;
                    n51 += diff2;
                }
            }
        }
        return result2;
            }
            return true;
        }
        return false;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        var animId: String = null;
        var enumIndex: Int = Type.enumIndex(this.currentNailAttackType);
        var flag: Bool;
        var walkOnGround: Bool;
        var flag2: Bool;
        switch (enumIndex) {
            case 0:
                var owner2: en.Hero = this.owner;
                if (owner2._level != null) {
                    var levelMap: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    if (levelMap != null) {
                        var levelMap2: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var cx2: Int = owner2.cx;
                        var belowOwnerCy: Int = owner2.cy + 1;
                        if (levelMap2.hasColl(cx2, belowOwnerCy) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                            flag = true;
                        } else if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            var levelMap3: LevelMap;
                            if (owner2._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner2._level.map;
                            }
                            var cx: Int = owner2.cx;
                            var cy: Int = owner2.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    var ownerDx: Float = this.owner.dx;
                    walkOnGround = (ownerDx < 0.0 ? -ownerDx : ownerDx) <= this.owner.runSpd * 0.25;
                } else {
                    walkOnGround = false;
                }
                animId = '${cinf.animId}_${(walkOnGround ? "stand" : "run")}';
            case 1:
                var str: String = "" + cinf.animId + "_";
                var owner3: en.Hero = this.owner;
                if (owner3._level != null) {
                    var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    if (levelMap4 != null) {
                        var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var cx3: Int = owner3.cx;
                        var belowOwnerCy: Int = owner3.cy + 1;
                        if (levelMap5.hasColl(cx3, belowOwnerCy) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                            flag2 = true;
                        } else if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            var levelMap6: LevelMap;
                            if (owner3._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = owner3._level.map;
                            }
                            var cx4: Int = owner3.cx;
                            var cy2: Int = owner3.cy;
                            flag2 = cx4 >= 0 && cx4 < levelMap6.wid && cy2 >= 0 && cy2 < levelMap6.hei && levelMap6.collisions[cx4 + cy2 * levelMap6.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                animId = str + (flag2 ? "ground" : "air");
            case 2:
                animId = cinf.animId;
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

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            var fxId: String = null;
            var enumIndex: Int = Type.enumIndex(this.currentNailAttackType);
            var owner2: en.Hero;
            var flag: Bool;
            var walkOnGround: Bool;
            var str: String;
            var owner3: en.Hero;
            var flag2: Bool;
            switch (enumIndex) {
                case 0:
                    owner2 = this.owner;
                    if (owner2._level != null) {
                        var levelMap: LevelMap;
                        if (owner2._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = owner2._level.map;
                        }
                        if (levelMap != null) {
                            var levelMap2: LevelMap;
                            if (owner2._level == null) {
                                levelMap2 = null;
                            } else {
                                levelMap2 = owner2._level.map;
                            }
                            var cx2: Int;
                            cx2 = owner2.cx;
                            var belowOwnerCy: Int;
                            belowOwnerCy = owner2.cy + 1;
                            var levelMap3: LevelMap;
                            var cx: Int;
                            var cy: Int;
                            if (levelMap2.hasColl(cx2, belowOwnerCy) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                                flag = true;
                            } else if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = owner2._level.map;
                                }
                                cx = owner2.cx;
                                cy = owner2.cy;
                                flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                            } else {
                                flag = false;
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var ownerDx: Float;
                        ownerDx = this.owner.dx;
                        walkOnGround = (ownerDx < 0.0 ? -ownerDx : ownerDx) <= this.owner.runSpd * 0.25;
                    } else {
                        walkOnGround = false;
                    }
                    fxId = '${cinf.fxId}_${(walkOnGround ? "stand" : "run")}';
                case 1:
                    str = "" + cinf.fxId + "_";
                    owner3 = this.owner;
                    if (owner3._level != null) {
                        var levelMap4: LevelMap;
                        if (owner3._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = owner3._level.map;
                        }
                        if (levelMap4 != null) {
                            var levelMap5: LevelMap;
                            if (owner3._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = owner3._level.map;
                            }
                            var cx3: Int;
                            cx3 = owner3.cx;
                            var belowOwnerCy: Int;
                            belowOwnerCy = owner3.cy + 1;
                            var levelMap6: LevelMap;
                            var cx4: Int;
                            var cy2: Int;
                            if (levelMap5.hasColl(cx3, belowOwnerCy) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                                flag2 = true;
                            } else if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = owner3._level.map;
                                }
                                cx4 = owner3.cx;
                                cy2 = owner3.cy;
                                flag2 = cx4 >= 0 && cx4 < levelMap6.wid && cy2 >= 0 && cy2 < levelMap6.hei && levelMap6.collisions[cx4 + cy2 * levelMap6.wid] & 512 != 0;
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                    fxId = str + (flag2 ? "ground" : "air");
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
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(null);
        var rtAxis11_204 = 11;
        var rtAxis13_204 = 13;
        var leftDeadZone: Null<Float> = ownerController.leftDeadZone;
        var result: Float;
        if (ownerController.manualLock || ownerController.parent.isLocked || (ownerController.parent.exclusiveId != null && ownerController.parent.exclusiveId != ownerController.id) || Sys.time() < ownerController.parent.suspendTimer) {
            result = 0.0;
        } else {
            var parent3: tool.Controller = ownerController.parent;
            var primary: Int = parent3.get_bindings().primary[rtAxis11_204];
            var isDown: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                isDown = false;
            } else {
                isDown = hxd.Key.isDown(primary);
            }
            var isDown2: Bool;
            if (!isDown) {
                var secondary: Int;
                secondary = parent3.get_bindings().secondary[rtAxis11_204];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(secondary);
                }
            } else {
                isDown2 = true;
            }
            var isDown3: Bool;
            if (!isDown2) {
                var third: Int;
                third = parent3.get_bindings().third[rtAxis11_204];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                    isDown3 = false;
                } else {
                    isDown3 = hxd.Key.isDown(third);
                }
            } else {
                isDown3 = true;
            }
            if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis11_204]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis11_204])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis11_204])) {
                result = -1.0 * n;
            } else {
                var parent2: tool.Controller;
                parent2 = ownerController.parent;
                var primary2: Int;
                primary2 = parent2.get_bindings().primary[rtAxis13_204];
                var isDown4: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0) {
                    isDown4 = false;
                } else {
                    isDown4 = hxd.Key.isDown(primary2);
                }
                var isDown5: Bool;
                if (!isDown4) {
                    var secondary2: Int;
                    secondary2 = parent2.get_bindings().secondary[rtAxis13_204];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                        isDown5 = false;
                    } else {
                        isDown5 = hxd.Key.isDown(secondary2);
                    }
                } else {
                    isDown5 = true;
                }
                var isDown6: Bool;
                if (!isDown5) {
                    var third2: Int;
                    third2 = parent2.get_bindings().third[rtAxis13_204];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0) {
                        isDown6 = false;
                    } else {
                        isDown6 = hxd.Key.isDown(third2);
                    }
                } else {
                    isDown6 = true;
                }
                if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis13_204]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis13_204])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis13_204])) {
                    result = 1.0 * n;
                } else {
                    if (ownerController.parent.gc == null) {
                        result = 0.0;
                    } else {
                        var value: Float;
                        value = 0.0;
                        for (movementStick in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = ownerController.parent.gc;
                            var value2: Float;
                            if (leftDeadZone == null) {
                                value2 = -1.0;
                            } else {
                                var leftDeadZone3: Float;
                                leftDeadZone3 = cast(leftDeadZone, Float);
                                value2 = (leftDeadZone3 < 0.0 ? 0.0 : (leftDeadZone3 > 1.0 ? 1.0 : leftDeadZone3));
                            }
                            var value3: Float;
                            if (parentGc.device != null) {
                                var mapping: Int;
                                mapping = GamePad.MAPPING[movementStick];
                                var value4: Float = (mapping > -1 && mapping < parentGc.device.values.length ? parentGc.device.values[mapping] : 0.0);
                                var deadZone: Float = (value2 < 0.0 ? parentGc.deadZone : value2);
                                value3 = (-deadZone < value4 && value4 < deadZone ? 0.0 : value4);
                            } else {
                                value3 = 0.0;
                            }
                            value += value3;
                        }
                        result = value * n;
                    }
                }
            }
        }
        return result;
    }

    public function dirInputValueVertical(): Float {
        var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(true);
        var rtAxis12_202 = 12;
        var rtAxis10_202 = 10;
        var leftDeadZone: Null<Float> = ownerController.leftDeadZone;
        var result: Float;
        if (ownerController.manualLock || ownerController.parent.isLocked || (ownerController.parent.exclusiveId != null && ownerController.parent.exclusiveId != ownerController.id) || Sys.time() < ownerController.parent.suspendTimer) {
            result = 0.0;
        } else {
            var parent3: tool.Controller = ownerController.parent;
            var primary: Int = parent3.get_bindings().primary[rtAxis12_202];
            var isDown: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                isDown = false;
            } else {
                isDown = hxd.Key.isDown(primary);
            }
            var isDown2: Bool;
            if (!isDown) {
                var secondary: Int;
                secondary = parent3.get_bindings().secondary[rtAxis12_202];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(secondary);
                }
            } else {
                isDown2 = true;
            }
            var isDown3: Bool;
            if (!isDown2) {
                var third: Int;
                third = parent3.get_bindings().third[rtAxis12_202];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                    isDown3 = false;
                } else {
                    isDown3 = hxd.Key.isDown(third);
                }
            } else {
                isDown3 = true;
            }
            if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis12_202]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis12_202])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis12_202])) {
                result = -1.0 * n;
            } else {
                var parent2: tool.Controller;
                parent2 = ownerController.parent;
                var primary2: Int;
                primary2 = parent2.get_bindings().primary[rtAxis10_202];
                var isDown4: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0) {
                    isDown4 = false;
                } else {
                    isDown4 = hxd.Key.isDown(primary2);
                }
                var isDown5: Bool;
                if (!isDown4) {
                    var secondary2: Int;
                    secondary2 = parent2.get_bindings().secondary[rtAxis10_202];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                        isDown5 = false;
                    } else {
                        isDown5 = hxd.Key.isDown(secondary2);
                    }
                } else {
                    isDown5 = true;
                }
                var isDown6: Bool;
                if (!isDown5) {
                    var third2: Int;
                    third2 = parent2.get_bindings().third[rtAxis10_202];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0) {
                        isDown6 = false;
                    } else {
                        isDown6 = hxd.Key.isDown(third2);
                    }
                } else {
                    isDown6 = true;
                }
                if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis10_202]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis10_202])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis10_202])) {
                    result = 1.0 * n;
                } else {
                    if (ownerController.parent.gc == null) {
                        result = 0.0;
                    } else {
                        var value: Float;
                        value = 0.0;
                        for (movementStick in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = ownerController.parent.gc;
                            var value2: Float;
                            if (leftDeadZone == null) {
                                value2 = -1.0;
                            } else {
                                var leftDeadZone3: Float;
                                leftDeadZone3 = cast(leftDeadZone, Float);
                                value2 = (leftDeadZone3 < 0.0 ? 0.0 : (leftDeadZone3 > 1.0 ? 1.0 : leftDeadZone3));
                            }
                            var value3: Float;
                            if (parentGc.device != null) {
                                var mapping: Int;
                                mapping = GamePad.MAPPING[movementStick];
                                var value4: Float = (mapping > -1 && mapping < parentGc.device.values.length ? parentGc.device.values[mapping] : 0.0);
                                var deadZone: Float = (value2 < 0.0 ? parentGc.deadZone : value2);
                                value3 = (-deadZone < value4 && value4 < deadZone ? 0.0 : value4);
                            } else {
                                value3 = 0.0;
                            }
                            value += value3;
                        }
                        result = value * n;
                    }
                }
            }
        }
        return result;
    }

    public override function onBeforeCurSkillPrepare(): Void { var horInputValue: Float = this.dirInputValueHorizontal();
var verInputValue: Float = this.dirInputValueVertical();
var isHorizontalInput: Bool = (verInputValue < 0.0 ? -verInputValue : verInputValue) < cast(this.itemInf.props.ang, Float);
var attackType: tool.weap.PureNailAttackType = tool.weap.PureNailAttackType.PureNailHorizontal;
if (!isHorizontalInput) {
    if (verInputValue > 0.0) {
        attackType = tool.weap.PureNailAttackType.PureNailUp;
    } else {
        var flag: Bool = false;
        var owner: en.Hero = this.owner;
        if (owner._level != null) {
            var levelMap: LevelMap = (owner._level == null ? null : owner._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                var cx2: Int = owner.cx;
                var belowOwnerCy: Int = owner.cy + 1;
                if (levelMap2.hasColl(cx2, belowOwnerCy) && owner.yr >= (owner._level == null ? null : owner._level.map).getGroundYr(owner.cx, owner.cy, owner.xr, owner.yr) && owner.dy == 0.0) {
                    flag = true;
                } else if (!owner.ignoreSlopes && Math.abs(owner.dy) < 0.1) {
                    var levelMap3: LevelMap = (owner._level == null ? null : owner._level.map);
                    var cx: Int = owner.cx;
                    var cy: Int = owner.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            attackType = tool.weap.PureNailAttackType.PureNailDown;
        }
    }
}
var enumIndex: Int = Type.enumIndex(attackType);
switch (enumIndex) {
    case 0:
        enumIndex = (super.get_cycle() <= 1 && super.get_cycle() != 0 ? 1 : 0);
    case 1:
        enumIndex = 2;
    case 2:
        enumIndex = 3;
}
super.set_cycle(enumIndex);
this.currentNailAttackType = attackType; }

    public override function airControlOwner(): Void {
        var ok: Bool = this.wInfos.airControlAlways;
        if (ok) {
            this.owner.airControl();
        }
    }

    public override function isReady(): Bool {
        if (super.isReady()) {
            return !this.owner.cd.has("pureNailCooldown");
        }
        return false;
    }
}
