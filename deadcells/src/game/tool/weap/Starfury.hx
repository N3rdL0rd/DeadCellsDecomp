// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;

class Starfury extends tool.Cooldown.Weapon {
    public var hitEntities: Array<Entity>;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitEntities = ([] : Array<Entity>);
        super(o, i);
        this.owner.heroSignals.backpackWeaponHitSignal.add(this.onHitFromBackpack, null, null, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.15 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float;
                ownerCellX = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        this.hitEntities = ([] : Array<Entity>);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (anyHit) {
            this.shootStars(2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.hitEntities.push(e);
        }
    }

    public function onHitFromBackpack(weapon: tool.Cooldown.Weapon, target: Entity): Void {
        this.shootStars(2);
    }

    public function shootStars(count: Int): Void {
        var chosenEntities: Array<Entity> = this.pickEnemies(count);
        if (chosenEntities == null || chosenEntities.length == 0) {
            return;
        }
        for (e in chosenEntities) {
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.addTag(2);
            var n: Int;
            n = 1;
            if (this.item.hasAffix("DoubleBullets")) {
                n++;
                var atkBaseDmg: Dynamic;
                atkBaseDmg = atk.baseDmg;
                var atkBaseDmg2: Float;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (atkBaseDmg == null) {
                    atkBaseDmg2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(atkBaseDmg);
                    switch (typeof) {
                        case TInt, TFloat:
                            atkBaseDmg2 = cast(atkBaseDmg, Float);
                        case TBool:
                            atkBaseDmg2 = (cast(atkBaseDmg, Bool) == true ? 1.0 : 0.0);
                        case TClass(var23):
                            if (var23 != hl.types.ArrayBase) {
                                if (var23 != String) {
                                    atkBaseDmg2 = 0.0;
                                } else {
                                    var atkBaseDmg3: String;
                                    if (atkBaseDmg == null) {
                                        atkBaseDmg3 = null;
                                    } else {
                                        atkBaseDmg3 = Std.string(atkBaseDmg);
                                    }
                                    atkBaseDmg2 = cast(Std.parseInt("0x" + atkBaseDmg3.substr(1, 999)), Int);
                                }
                            } else {
                                var atkBaseDmg4: Array<Float>;
                                atkBaseDmg4 = atkBaseDmg;
                                if (atkBaseDmg4.length == 1) {
                                    if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                        var atkBaseDmg5: Float;
                                        atkBaseDmg5 = atkBaseDmg4[0];
                                        var value: Float;
                                        if (rangeRng == null) {
                                            value = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float;
                                            seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = seed;
                                            value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value2: Float;
                                        value2 = atkBaseDmg5 * value;
                                        var value3: Float;
                                        if (Type.typeof(atkBaseDmg4[0]) == Type.ValueType.TInt) {
                                            value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                        } else {
                                            value3 = value2;
                                        }
                                        atkBaseDmg2 = value3;
                                    } else {
                                        atkBaseDmg2 = atkBaseDmg4[0];
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        atkBaseDmg2 = (atkBaseDmg4[0] + atkBaseDmg4[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var atkBaseDmg6: Float;
                                            atkBaseDmg6 = atkBaseDmg4[0];
                                            var rangeUpper: Float = atkBaseDmg4[1];
                                            atkBaseDmg2 = atkBaseDmg6 + Math.random() * (rangeUpper - atkBaseDmg6);
                                        } else {
                                            var atkBaseDmg7: Float;
                                            atkBaseDmg7 = atkBaseDmg4[0];
                                            var seed2: Float;
                                            seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = seed2;
                                            atkBaseDmg2 = atkBaseDmg7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (atkBaseDmg4[1] - atkBaseDmg7);
                                        }
                                    }
                                }
                            }
                        default:
                            atkBaseDmg2 = 0.0;
                    }
                }
                atk.overrideBaseDamage(atkBaseDmg2 * 0.6);
            }
            var i: Int;
            i = 0;
            while (i < n) {
                i++;
                var owner2: en.Hero;
                owner2 = this.owner;
                var propsSpeed: Null<Float>;
                propsSpeed = this.itemInf.props.speed;
                var itemInfProps: Rows.ItemRowProps;
                itemInfProps = this.itemInf.props;
                var distance: Null<Float>;
                distance = itemInfProps.distance;
                var b: en.bu.ShootingStar;
                b = new en.bu.ShootingStar(owner2, atk, e, propsSpeed, itemInfProps.distance);
                b.init();
                b.shootFromWeapon(this);
                var itemInfProps2: Rows.ItemRowProps;
                itemInfProps2 = this.itemInf.props;
                var offsetX2: Null<Float>;
                var offsetX: Float;
                offsetX2 = itemInfProps2.offsetX;
                offsetX = cast(itemInfProps2.offsetX, Float) * 24.0;
                var rand: Float;
                rand = Math.random() * (offsetX - -offsetX);
                var rndOffsetX: Float;
                rndOffsetX = -offsetX + rand;
                var itemInfProps3: Rows.ItemRowProps;
                itemInfProps3 = this.itemInf.props;
                var offsetY2: Null<Float>;
                var offsetY: Float;
                offsetY2 = itemInfProps3.offsetY;
                offsetY = cast(itemInfProps3.offsetY, Float) * 24.0;
                var rand2: Float;
                rand2 = Math.random() * (offsetY - -offsetY);
                var rndOffsetY: Float;
                rndOffsetY = -offsetY + rand2;
                var itemInfProps4: Rows.ItemRowProps;
                itemInfProps4 = this.itemInf.props;
                var height: Null<Float>;
                height = itemInfProps4.height;
                var hei: Float;
                hei = cast(itemInfProps4.height, Float) * 24.0;
                var owner4: en.Hero;
                owner4 = this.owner;
                var cx2: Int;
                cx2 = owner4.cx;
                var cx3: Float;
                cx3 = owner4.cx;
                var xr2: Float;
                xr2 = owner4.xr;
                var x: Float;
                x = (cx3 + owner4.xr) * 24.0 + rndOffsetX;
                var owner3: en.Hero;
                owner3 = this.owner;
                var cy2: Int;
                cy2 = owner3.cy;
                var cy3: Float;
                cy3 = owner3.cy;
                var yr2: Float;
                yr2 = owner3.yr;
                var y: Float;
                y = (cy3 + owner3.yr) * 24.0 - hei - rndOffsetY;
                b.initOrigin(x, y);
            }
        }
    }

    public function pickEnemies(count: Int): Array<Entity> {
        var omitted: Null<Int> = null;
        var self = this;
        var chosenEnemies: Array<Entity> = ([] : Array<Entity>);
        var possibleEntities: Array<Entity> = ([] : Array<Entity>);
        for (e in (cast this.owner._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
            var flag: Bool;
            if (e.life > 0 && e.canBeDetected() && e._targetable) {
                var owner2: en.Hero = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx2: Float = owner2.cx;
                        var value3: Float = cx2 + owner2.xr;
                        var eCx2: Float = e.cx;
                        var value4: Float = value3 - (eCx2 + e.xr);
                        var cy3: Float = owner2.cy;
                        var value5: Float = cy3 + owner2.yr;
                        var value6: Float = value5 - 0.020833333333333332 * owner2.hei;
                        var eCy2: Float = e.cy;
                        var value7: Float = eCy2 + e.yr;
                        var value8: Float = value7 - 0.020833333333333332 * e.hei;
                        distSq = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist > cast(this.itemInf.props.range, Float);
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                var owner3: en.Hero = this.owner;
                var flag3: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag3 = false;
                } else {
                    var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var eCx3: Int = e.cx;
                    var eCy3: Int = e.cy;
                    if (eCx3 >= 0 && eCx3 < levelMap.wid && eCy3 >= 0 && eCy3 < levelMap.hei) {
                        flag3 = levelMap.collisions[eCx3 + eCy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                }
                var flag4: Bool;
                if (flag3) {
                    var leftECx: Int = e.cx - 1;
                    flag4 = owner3.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || owner3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx5: Float = owner3.cx;
                    var cx: Int = Std.int((cx5 + owner3.xr) * 24.0 / 24.0);
                    var cy5: Float = owner3.cy;
                    var value9: Float = (cy5 + owner3.yr) * 24.0;
                    var n3: Int = Std.int((value9 - owner3.hei * 0.5) / 24.0);
                    var eCx6: Float = e.cx;
                    var cx2: Int = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                    var eCy6: Float = e.cy;
                    var value10: Float = (eCy6 + e.yr) * 24.0;
                    var n5: Int = Std.int((value10 - e.hei * 0.5) / 24.0);
                    if (omitted != null) {
                        var n6: Int = cx;
                        var n7: Int = n3;
                        var n8: Int = cx2;
                        var n9: Int = n5;
                        var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var levelMap3: LevelMap;
                        var flag5: Bool;
                        if (!(cx >= 0 && cx < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || (cx >= 0 && cx < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei ? levelMap2.collisions[cx + n3 * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[cx + n3 * levelMap2.wid] & 4 == 0) {
                            if (owner3._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner3._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[cx + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, n3 + 1)) {
                                        var rtIndex = n3 - 1;
                                        flag5 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var n10: Int = cast(null, Int);
                            var cellIdx: Int = cx + n3 * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var levelMap6: LevelMap;
                            var flag8: Bool;
                            if (!(cx2 >= 0 && cx2 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || (cx2 >= 0 && cx2 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei ? levelMap5.collisions[cx2 + n5 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[cx2 + n5 * levelMap5.wid] & 4 == 0) {
                                if (owner3._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = owner3._level.map;
                                }
                                if (cx2 >= 0 && cx2 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[cx2 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(cx2, n5 + 1)) {
                                            var rtIndex = n5 - 1;
                                            flag8 = cx2 >= 0 && cx2 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[cx2 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag8 = true;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = true;
                            }
                            var flag9: Bool;
                            if (!flag8) {
                                var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                var n12: Int = cast(null, Int);
                                var cellIdx: Int = cx2 + n5 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            flag7 = !flag9;
                        } else {
                            flag7 = true;
                        }
                        if (flag7) {
                            flag4 = false;
                        } else {
                            var diff: Int = n5 - n3;
                            var dx: Int = cx2 - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDx: Int = (dx < 0 ? -dx : dx);
                            var flag10: Bool = absDiff > absDx;
                            if (flag10) {
                                n6 = n3;
                                n7 = cx;
                                n8 = n5;
                                n9 = cx2;
                            }
                            if (n8 < n6) {
                                var n18: Int = n6;
                                n6 = n8;
                                n8 = n18;
                                var n19: Int = n7;
                                n7 = n9;
                                n9 = n19;
                            }
                            var diff2: Int = n8 - n6;
                            var diff3: Int = n9 - n7;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            var absDiff3: Int = Math.floor(absDiff2);
                            var n24: Int = Math.floor(diff2 / 2.0);
                            var n25: Int = n7;
                            var n26: Int = (n7 < n9 ? 1 : -1);
                            var flag11: Bool = true;
                            if (flag10) {
                                for (i2 in n6...n8 + 1) {
                                    var levelMap8: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                    var levelMap9: LevelMap;
                                    var flag12: Bool;
                                    if (!(n25 >= 0 && n25 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i2 >= 0 && i2 < levelMap8.hei ? levelMap8.collisions[n25 + i2 * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i2 * levelMap8.wid] & 4 == 0) {
                                        if (owner3._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = owner3._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i2 >= 0 && i2 < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i2 * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i2 + 1)) {
                                                    var rtIndex = i2 - 1;
                                                    flag12 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                        var levelMap10: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                        var n27: Int = cast(null, Int);
                                        var cellIdx: Int = n25 + i2 * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    if (!flag13) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int = n24 - absDiff3;
                                    n24 = diff;
                                    if (diff < 0) {
                                        n25 += n26;
                                        n24 += diff2;
                                    }
                                }
                            } else {
                                for (i3 in n6...n8 + 1) {
                                    var levelMap11: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                    var levelMap12: LevelMap;
                                    var flag14: Bool;
                                    if (!(i3 >= 0 && i3 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i3 >= 0 && i3 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i3 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i3 + n25 * levelMap11.wid] & 4 == 0) {
                                        if (owner3._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = owner3._level.map;
                                        }
                                        if (i3 >= 0 && i3 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i3 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i3, n25 + 1)) {
                                                    var rtIndex = n25 - 1;
                                                    flag14 = i3 >= 0 && i3 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i3 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag14 = true;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    var flag15: Bool;
                                    if (!flag14) {
                                        var levelMap13: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                        var n30: Int = cast(null, Int);
                                        var cellIdx: Int = i3 + n25 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int = n24 - absDiff3;
                                    n24 = diff;
                                    if (diff < 0) {
                                        n25 += n26;
                                        n24 += diff2;
                                    }
                                }
                            }
                            flag4 = flag11;
                        }
                    } else {
                        var n33: Int = cx;
                        var n34: Int = n3;
                        var n35: Int = cx2;
                        var n36: Int = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = owner3.isPositionEmptyWithoutOneWay;
                        if (!(isPositionEmptyWithoutOneWay(cx, n3) && isPositionEmptyWithoutOneWay(cx2, n5))) {
                            flag4 = false;
                        } else {
                            var diff: Int = n5 - n3;
                            var dx: Int = cx2 - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDx: Int = (dx < 0 ? -dx : dx);
                            var flag16: Bool = absDiff > absDx;
                            if (flag16) {
                                n33 = n3;
                                n34 = cx;
                                n35 = n5;
                                n36 = cx2;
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
                            var flag17: Bool = true;
                            if (flag16) {
                                for (i4 in n33...n35 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(n48, i4)) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int = n47 - absDiff3;
                                    n47 = diff;
                                    if (diff < 0) {
                                        n48 += n49;
                                        n47 += diff2;
                                    }
                                }
                            } else {
                                for (i5 in n33...n35 + 1) {
                                    if (!isPositionEmptyWithoutOneWay(i5, n48)) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int = n47 - absDiff3;
                                    n47 = diff;
                                    if (diff < 0) {
                                        n48 += n49;
                                        n47 += diff2;
                                    }
                                }
                            }
                            flag4 = flag17;
                        }
                    }
                }
                flag2 = !flag4;
            } else {
                flag2 = true;
            }
            if (!flag2 && e._team != this.owner._team && e._targetable && e.canBeHit()) {
                possibleEntities.push(e);
            }
        }
        var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper<Entity>((cast possibleEntities : Array<Entity>));
        dh.score(function(element1) {
            var owner4: en.Hero = self.owner;
            var dist: Float;
            if (element1 == null) {
                dist = 99999.0;
            } else {
                var cx7: Float = owner4.cx;
                var value12: Float = (cx7 + owner4.xr) * 24.0;
                var cy7: Float = owner4.cy;
                var value13: Float = (cy7 + owner4.yr) * 24.0;
                var value14: Float = value13 - owner4.hei * 0.5;
                var cx9: Float = element1.cx;
                var value15: Float = (cx9 + element1.xr) * 24.0;
                var cy9: Float = element1.cy;
                var value16: Float = (cy9 + element1.yr) * 24.0;
                var value17: Float = element1.hei * 0.5;
                dist = Math.sqrt((value12 - value15) * (value12 - value15) + (value14 - (value16 - value17)) * (value14 - (value16 - value17)));
            }
            return -dist;
        });
        for (i6 in 0...dh.elementsCount) {
            if (!dh.all[i6].out) {
                var all: tool.DecisionHelper.DecisionElement<Entity> = dh.all[i6];
                var score: Float = all.score;
                var all2: tool.DecisionHelper.DecisionElement<Entity> = dh.all[i6];
                var item: Entity = all2.item;
                var n52: Int = -1;
                var n53: Int = -1;
                for (hitEntity in self.hitEntities) {
                    n53++;
                    if (hitEntity == item) {
                        n52 = n53;
                        break;
                    }
                }
                all.score = score + (n52 >= 0 ? -1000.0 : 0.0);
            }
        }
        var i: Int = 0;
        while (i < count) {
            i++;
            var chosen: Entity = dh.getBest();
            chosenEnemies.push(chosen);
            dh.score(function(element2) return element2 == chosen ? -2000.0 : 0.0);
        }
        return chosenEnemies;
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.backpackWeaponHitSignal.remove(this.onHitFromBackpack);
    }
}
