// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;

class QuickFists extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnFxFrame(s, cinf);
        var p: HSprite = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                p.x += 16.0;
            case 1:
                p.x += 19.0;
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var cinfAnimId: String = cinf.animId;
            var a: AnimManager;
            if (cinfAnimId == null) {
                a = this.owner.spr.get_anim().play(cinf.animId, null, null);
            } else {
                a = switch (cinfAnimId) {
                    case "atkPunchA": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 7, null);
                    case "atkPunchB": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 5, null);
                    default: this.owner.spr.get_anim().play(cinf.animId, null, null);
                }
            }
            var stopOnLastFrame: AnimManager = a.stopOnLastFrame();
            if (!stopOnLastFrame.destroyed && stopOnLastFrame.stack.length > 0) {
                var stack: AnimInstance;
                stack = stopOnLastFrame.stack[stopOnLastFrame.stack.length - 1];
                stack.speed = (cinf.animSpd != null ? cast(cinf.animSpd, Float) : 1.0);
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var e: tool.Team.TeamIterator;
        if (super.get_cycle() <= 1) {
            var cinf = super.get_curSkillInf();
            var cachedCurSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.5;
        var x: Float = e.x + ((10 + Std.random(4) * (Std.random(2) * 2 - 1)) : Float);
        e.x = x;
        var eY: Float = e.y;
        var n: Int = 4 + Std.random(3);
        e.y = eY - n;
        return;
    }, 0.03);
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.25;
        var x: Float = e.x + ((5 + Std.random(4) * (Std.random(2) * 2 - 1)) : Float);
        e.x = x;
        var eY: Float = e.y;
        var n: Int = 4 + Std.random(3);
        e.y = eY + n;
        return;
    }, 0.06);
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        if (super.get_curSkillInf().props.bump != null) {
            var owner3: en.Hero = this.owner;
            var value: Float = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * (super.isLastCycle() ? 0.8 : 1.0);
            if (owner3.life > 0 && !owner3.destroyed) {
                var n2: Int;
                n2 = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner3.dx + owner3.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner3.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = owner3.cx + owner3.xr;
                    var left: Int;
                    if (n2 == -1) {
                        left = owner3.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner3.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner3 : Entity).bump(value, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var e: tool.Team.TeamIterator;
        var owner4: en.Hero = this.owner;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit && e.getLifeRatio() <= cast(this.itemInf.props.prct, Float));
        tool.atk.AttackUtils.hit(atk, e);
        if (this.item.hasAffix("OmaeWaMou") && atk.isSuccess() && e.life <= 0) {
            this.explode(e);
        }
        if (atk.isSuccess() && super.isLastCycle() && super.get_curSkillInf().props.bump != null) {
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
        }
    }

    public function explode(e: Entity): Void {
        var affInf: Rows.AffixRow = Data.affix.byId.get("OmaeWaMou");
        var range: Null<Float> = affInf.props.radius;
        this.owner._level.fx.minorDeflagration((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(range, Float) * 24.0, 16777215, 0.5);
        this.owner._level.viewport.shakeS(0.6, 0.6, 0.2);
        this.owner._level.fx.dispShockWave((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1.0, null, null);
        var entitiesToHit: Array<Entity> = ([] : Array<Entity>);
        var typeof: Type.ValueType;
        var rtLimit2: Float;
        var canHitEntity: ((Entity) -> Bool) = (this_) -> {
        var value: Float;
        var value2: Float;
        var hasColl: Bool;
        var levelMap: LevelMap;
        var sightCheck: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var flag: Bool;
        var levelMap4: LevelMap;
        var typeof: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag2: Bool;
        var levelMap7: LevelMap;
        var flag3: Bool;
        var n3: Int;
        var flag4: Bool;
        var levelMap8: LevelMap;
        var flag5: Bool;
        var levelMap9: LevelMap;
        var flag6: Bool;
        var levelMap10: LevelMap;
        var flag7: Bool;
        var n5: Int;
        var levelMap11: LevelMap;
        var flag8: Bool;
        var levelMap12: LevelMap;
        var flag9: Bool;
        var levelMap13: LevelMap;
        var flag10: Bool;
        var n7: Int;
        var owner2: en.Hero = this.owner;
        if (this_ == null) {
            value = 99999.0;
        } else {
            if (this_ == null) {
                value2 = 99999.0;
            } else {
                var value3: Float = owner2.cx + owner2.xr - (this_.cx + this_.xr);
                var value4: Float = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (this_.cy + this_.yr - 0.020833333333333332 * this_.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var closeEnough: Bool = value <= cast(range, Float);
        var canHit: Bool = this_.canBeHitBy(this.owner);
        var owner3: en.Hero = this.owner;
        var rtLimit:Null<Int> = null;
        var rtOwner:Entity = owner3;
        if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
            if (owner3._level == null) {
                levelMap = null;
            } else {
                levelMap = owner3._level.map;
            }
            var this_Cx: Int = this_.cx;
            var this_Cy: Int = this_.cy;
            hasColl = levelMap.hasColl(this_Cx, this_Cy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            sightCheck = owner3.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || owner3.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
        } else {
            var n8: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
            var n9: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
            var n10: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
            var n11: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
            if (rtLimit != null) {
                var n12: Int = n8;
                var n13: Int = n9;
                var n2: Int = n10;
                var n4: Int = n11;
                if (owner3._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = owner3._level.map;
                }
                if (!(n8 >= 0 && n8 < levelMap2.wid && n9 >= 0 && n9 < levelMap2.hei) || levelMap2.hasColl(n8, n9) && levelMap2.collisions[n8 + n9 * levelMap2.wid] & 4 == 0) {
                    if (owner3._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = owner3._level.map;
                    }
                    if (n8 >= 0 && n8 < levelMap3.wid && n9 >= 0 && n9 < levelMap3.hei) {
                        if (levelMap3.collisions[n8 + n9 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n8, n9 + 1)) {
                                var rtIndex = n9 - 1;
                                flag = n8 >= 0 && n8 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n8 + (rtIndex) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag = true;
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
                if (!flag) {
                    if (owner3._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = owner3._level.map;
                    }
                    var rtLimit2: Int = cast(rtLimit, Int);
                    var n14: Int = n8 + n9 * levelMap4.wid;
                    if (n14 >= levelMap4.fastSpots.length) {
                        typeof = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap4.fastSpots[n14];
                        if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { typeof = true; } else { typeof = false; }
                    }
                } else {
                    typeof = true;
                }
                if (typeof) {
                    if (owner3._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = owner3._level.map;
                    }
                    if (!(n10 >= 0 && n10 < levelMap5.wid && n11 >= 0 && n11 < levelMap5.hei) || levelMap5.hasColl(n10, n11) && levelMap5.collisions[n10 + n11 * levelMap5.wid] & 4 == 0) {
                        if (owner3._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = owner3._level.map;
                        }
                        if (n10 >= 0 && n10 < levelMap6.wid && n11 >= 0 && n11 < levelMap6.hei) {
                            if (levelMap6.collisions[n10 + n11 * levelMap6.wid] & 8 != 0) {
                                if (levelMap6.hasColl(n10, n11 + 1)) {
                                    var rtIndex = n11 - 1;
                                    flag2 = n10 >= 0 && n10 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n10 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag2 = true;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    if (!flag2) {
                        if (owner3._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = owner3._level.map;
                        }
                        var rtLimit3: Int = cast(rtLimit, Int);
                        var n15: Int = n10 + n11 * levelMap7.wid;
                        if (n15 >= levelMap7.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot2: SpotFlags = levelMap7.fastSpots[n15];
                            if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    flag4 = !flag3;
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    sightCheck = false;
                } else {
                    var n16: Int = n11 - n9;
                    var n17: Int = n10 - n8;
                    var n18: Int = (n16 < 0 ? -n16 : n16);
                    var n19: Int = (n17 < 0 ? -n17 : n17);
                    var flag11: Bool = n18 > n19;
                    if (flag11) {
                        n12 = n9;
                        n13 = n8;
                        n2 = n11;
                        n4 = n10;
                    }
                    if (n2 < n12) {
                        var n20: Int = n12;
                        n12 = n2;
                        n2 = n20;
                        var n21: Int = n13;
                        n13 = n4;
                        n4 = n21;
                    }
                    var n22: Int = n2 - n12;
                    var n23: Int = n4 - n13;
                    var n24: Int = (n23 < 0 ? -n23 : n23);
                    var n25: Int = Math.floor(n24);
                    var n26: Int = Math.floor(n22 / 2.0);
                    var n6: Int = n13;
                    var n27: Int = (n13 < n4 ? 1 : -1);
                    var flag12: Bool = true;
                    if (flag11) {
                        for (i in n12...n2 + 1) {
                            if (rtOwner._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = rtOwner._level.map;
                            }
                            if (!(n6 >= 0 && n6 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n6 >= 0 && n6 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n6 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n6 + i * levelMap8.wid] & 4 == 0) {
                                if (rtOwner._level == null) {
                                    levelMap9 = null;
                                } else {
                                    levelMap9 = rtOwner._level.map;
                                }
                                if (n6 >= 0 && n6 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                    if (levelMap9.collisions[n6 + i * levelMap9.wid] & 8 != 0) {
                                        if (levelMap9.hasColl(n6, i + 1)) {
                                            var rtIndex = i - 1;
                                            flag6 = n6 >= 0 && n6 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n6 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = true;
                            }
                            if (!flag6) {
                                if (rtOwner._level == null) {
                                    levelMap10 = null;
                                } else {
                                    levelMap10 = rtOwner._level.map;
                                }
                                var rtLimit4: Int = cast(rtLimit, Int);
                                var wid4: Int = levelMap10.wid;
                                var n28: Int = n6 + i * levelMap10.wid;
                                if (n28 >= levelMap10.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot3: SpotFlags = levelMap10.fastSpots[n28];
                                    if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            if (!flag7) {
                                flag12 = false;
                                break;
                            }
                            var n29: Int = n26 - n25;
                            n26 = n29;
                            if (n29 < 0) {
                                n6 += n27;
                                n26 += n22;
                            }
                        }
                    } else {
                        for (i2 in n12...n2 + 1) {
                            if (rtOwner._level == null) {
                                levelMap11 = null;
                            } else {
                                levelMap11 = rtOwner._level.map;
                            }
                            if (!(i2 >= 0 && i2 < levelMap11.wid && n6 >= 0 && n6 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n6 >= 0 && n6 < levelMap11.hei ? levelMap11.collisions[i2 + n6 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n6 * levelMap11.wid] & 4 == 0) {
                                if (rtOwner._level == null) {
                                    levelMap12 = null;
                                } else {
                                    levelMap12 = rtOwner._level.map;
                                }
                                if (i2 >= 0 && i2 < levelMap12.wid && n6 >= 0 && n6 < levelMap12.hei) {
                                    if (levelMap12.collisions[i2 + n6 * levelMap12.wid] & 8 != 0) {
                                        if (levelMap12.hasColl(i2, n6 + 1)) {
                                            var rtIndex = n6 - 1;
                                            flag9 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                        } else {
                                            flag9 = true;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = true;
                            }
                            if (!flag9) {
                                if (rtOwner._level == null) {
                                    levelMap13 = null;
                                } else {
                                    levelMap13 = rtOwner._level.map;
                                }
                                var rtLimit5: Int = cast(rtLimit, Int);
                                var wid7: Int = levelMap13.wid;
                                var n30: Int = i2 + n6 * levelMap13.wid;
                                if (n30 >= levelMap13.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot4: SpotFlags = levelMap13.fastSpots[n30];
                                    if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            if (!flag10) {
                                flag12 = false;
                                break;
                            }
                            var n31: Int = n26 - n25;
                            n26 = n31;
                            if (n31 < 0) {
                                n6 += n27;
                                n26 += n22;
                            }
                        }
                    }
                    sightCheck = flag12;
                }
            } else {
                var n32: Int = n8;
                var n33: Int = n9;
                var n34: Int = n10;
                var n35: Int = n11;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = owner3.isPositionEmptyWithoutOneWay;
                if (!(isPositionEmptyWithoutOneWay(n8, n9) && isPositionEmptyWithoutOneWay(n10, n11))) {
                    sightCheck = false;
                } else {
                    var n36: Int = n11 - n9;
                    var n37: Int = n10 - n8;
                    var n38: Int = (n36 < 0 ? -n36 : n36);
                    var n39: Int = (n37 < 0 ? -n37 : n37);
                    var flag13: Bool = n38 > n39;
                    if (flag13) {
                        n32 = n9;
                        n33 = n8;
                        n34 = n11;
                        n35 = n10;
                    }
                    if (n34 < n32) {
                        var n40: Int = n32;
                        n32 = n34;
                        n34 = n40;
                        var n41: Int = n33;
                        n33 = n35;
                        n35 = n41;
                    }
                    var n42: Int = n34 - n32;
                    var n43: Int = n35 - n33;
                    var n44: Int = (n43 < 0 ? -n43 : n43);
                    var n45: Int = Math.floor(n44);
                    var n46: Int = Math.floor(n42 / 2.0);
                    var n47: Int = n33;
                    var n48: Int = (n33 < n35 ? 1 : -1);
                    var flag14: Bool = true;
                    if (flag13) {
                        for (i3 in n32...n34 + 1) {
                            if (!isPositionEmptyWithoutOneWay(n47, i3)) {
                                flag14 = false;
                                break;
                            }
                            var n49: Int = n46 - n45;
                            n46 = n49;
                            if (n49 < 0) {
                                n47 += n48;
                                n46 += n42;
                            }
                        }
                    } else {
                        for (i4 in n32...n34 + 1) {
                            if (!isPositionEmptyWithoutOneWay(i4, n47)) {
                                flag14 = false;
                                break;
                            }
                            var n50: Int = n46 - n45;
                            n46 = n50;
                            if (n50 < 0) {
                                n47 += n48;
                                n46 += n42;
                            }
                        }
                    }
                    sightCheck = flag14;
                }
            }
        }
        return (closeEnough && canHit ? sightCheck : false);
    };
        var owner4: en.Hero = this.owner;
        var opponent: tool.Team.TeamIterator;
        if (owner4._team == null) {
            opponent = null;
        } else {
            var team: tool.Team = owner4._team;
            opponent = team.opponentsIterator.reset(team);
        }
        while (opponent.hasNext()) {
            var opponent1: Entity = opponent.next();
            if (canHitEntity(opponent1)) {
                entitiesToHit.push(opponent1);
            }
        }
        var n13: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var flag15: Bool;
        if (null != null) {
            flag15 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag15 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n13 != null) {
                    flag15 = infosFlagsProps.gameplayFlags & 1 << cast(n13, Int) != 0;
                } else {
                    if (null != null) {
                        flag15 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag15 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag15) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (canHitEntity(entity)) {
                    entitiesToHit.push(entity);
                }
            }
        }
        for (target in entitiesToHit) {
            var propsPower: Dynamic = affInf.props.power;
            var rand: libs.Rand;
            rand = null;
            var flag16: Bool;
            flag16 = false;
            var dmg: Float;
            if (propsPower == null) {
                dmg = 0.0;
            } else {
                typeof = Type.typeof(propsPower);
                switch (typeof) {
                    case TInt, TFloat:
                        dmg = cast(propsPower, Float);
                    case TBool:
                        dmg = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(flag2):
                        if (flag2 != hl.types.ArrayBase) {
                            if (flag2 != String) {
                                dmg = 0.0;
                            } else {
                                var propsPower2: String = (propsPower == null ? null : Std.string(propsPower));
                                dmg = cast(Std.parseInt("0x" + propsPower2.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPower3: Array<Float> = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag16 || Cdb.NO_RANDOM) {
                                    dmg = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value5: Float;
                                    if (rand == null) {
                                        value5 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value5 = 0.9 + rand.rand() * 0.20000000000000007;
                                    }
                                    var value6: Float = propsPower4 * value5;
                                    var value7: Float = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
                                    dmg = value7;
                                }
                            } else {
                                if (flag16) {
                                    dmg = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float;
                                        propsPower6 = propsPower3[1];
                                        dmg = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        rtLimit2 = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = rtLimit2;
                                        dmg = propsPower7 + ((Std.int(rtLimit2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        }
                    default:
                        dmg = 0.0;
                }
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
            atk.addTag(14);
            atk.addTag(2);
            tool.atk.AttackUtils.hit(atk, target);
        }
    }
}
