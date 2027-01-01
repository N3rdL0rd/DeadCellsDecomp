// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class FireTurret extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.FireTurret {
        var e: en.active.FireTurret = new en.active.FireTurret(h, cx, cy, i);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    @:s public var rangeCase: Int;
    @:s public var leftMax: Int;
    @:s public var rightMax: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
    }

    @:generated public static var __eclids: Array<Int> = [64149, 41031, 30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "turretFlame", 0.5, 0.5, null, null, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 27.0;
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int((cast Const.value0("ShootRange")) * 0.5);
        super.clearActiveCells();
        var nextRangeCase: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...nextRangeCase) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public override function getAttackTarget(): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var reset: tool.Team.TeamMobIterator;
        if (this._team == null) {
            reset = null;
        } else {
            var team: tool.Team = this._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null && reset.teamIdx < reset.team.opposingTeams.length && reset.team.opposingTeams[reset.teamIdx] != null && reset.memberIdx < reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
            var e: en.Mob;
            e = reset.next();
            var exists: Bool;
            exists = this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy));
            var flag: Bool;
            if (exists && e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                var flag2:Bool = false;
                var n:Null<Int> = null;
                var roundtripReceiver:Entity = this;
                var flag3: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei) {
                        flag3 = levelMap.collisions[eCx + eCy * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var leftECx: Int;
                    leftECx = e.cx - 1;
                    flag = super.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx2: Float;
                    cx2 = this.cx;
                    var n3: Int;
                    n3 = Std.int((cx2 + this.xr) * 24.0 / 24.0);
                    var cy4: Float;
                    cy4 = this.cy;
                    var value: Float;
                    value = (cy4 + this.yr) * 24.0;
                    var y: Int;
                    y = Std.int((value - this.hei * 0.5) / 24.0);
                    var eCx4: Float;
                    eCx4 = e.cx;
                    var n5: Int;
                    n5 = Std.int((eCx4 + e.xr) * 24.0 / 24.0);
                    var eCy4: Float;
                    eCy4 = e.cy;
                    var value2: Float;
                    value2 = (eCy4 + e.yr) * 24.0;
                    var y2: Int;
                    y2 = Std.int((value2 - e.hei * 0.5) / 24.0);
                    if (n != null) {
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = y;
                        var n9: Int;
                        n9 = n5;
                        var n10: Int;
                        n10 = y2;
                        var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (!(n3 >= 0 && n3 < levelMap2.wid && y >= 0 && y < levelMap2.hei) || (n3 >= 0 && n3 < levelMap2.wid && y >= 0 && y < levelMap2.hei ? levelMap2.collisions[n3 + y * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[n3 + y * levelMap2.wid] & 4 == 0) {
                            if (flag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (this : Entity)._level.map;
                                }
                                if (n3 >= 0 && n3 < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                                    if (levelMap3.collisions[n3 + y * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n3, y + 1)) {
                                            var roundtripIndex = y - 1;
                                            flag4 = n3 >= 0 && n3 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n3 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag4 = true;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (!flag4) {
                            var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n11: Int;
                            n11 = cast(n, Int);
                            var cellIdx: Int;
                            cellIdx = n3 + y * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (n11 > 31 ? fastSpot.high : fastSpot.low) & 1 << n11 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var levelMap6: LevelMap;
                            var flag7: Bool;
                            if (!(n5 >= 0 && n5 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) || (n5 >= 0 && n5 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei ? levelMap5.collisions[n5 + y2 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[n5 + y2 * levelMap5.wid] & 4 == 0) {
                                if (flag2) {
                                    if ((this : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (this : Entity)._level.map;
                                    }
                                    if (n5 >= 0 && n5 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                        if (levelMap6.collisions[n5 + y2 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n5, y2 + 1)) {
                                                var roundtripIndex = y2 - 1;
                                                flag7 = n5 >= 0 && n5 < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[n5 + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag7 = true;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = true;
                            }
                            var flag8: Bool;
                            if (!flag7) {
                                var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var n13: Int;
                                n13 = cast(n, Int);
                                var cellIdx: Int;
                                cellIdx = n5 + y2 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag8 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag8 = true; } else { flag8 = false; }
                                }
                            } else {
                                flag8 = true;
                            }
                            flag6 = !flag8;
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            flag = false;
                        } else {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n5 - n3;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag9: Bool;
                            flag9 = absDy > absDiff;
                            if (flag9) {
                                n7 = y;
                                n8 = n3;
                                n9 = y2;
                                n10 = n5;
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
                            var diff2: Int;
                            diff2 = n9 - n7;
                            var diff3: Int;
                            diff3 = n10 - n8;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n25: Int;
                            n25 = Math.floor(diff2 / 2.0);
                            var n26: Int;
                            n26 = n8;
                            var n27: Int;
                            n27 = (n8 < n10 ? 1 : -1);
                            var flag10: Bool;
                            flag10 = true;
                            if (flag9) {
                                for (i in n7...(n9 + 1)) {
                                    var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var levelMap9: LevelMap;
                                    var flag11: Bool;
                                    if (!(n26 >= 0 && n26 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n26 >= 0 && n26 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n26 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n26 + i * levelMap8.wid] & 4 == 0) {
                                        if (flag2) {
                                            if (roundtripReceiver._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = roundtripReceiver._level.map;
                                            }
                                            if (n26 >= 0 && n26 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n26 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n26, i + 1)) {
                                                        var roundtripIndex = i - 1;
                                                        flag11 = n26 >= 0 && n26 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n26 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag11 = true;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    var flag12: Bool;
                                    if (!flag11) {
                                        var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                        var n28: Int;
                                        n28 = cast(n, Int);
                                        var cellIdx: Int;
                                        cellIdx = n26 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag10 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n25 - absDiff3;
                                    n25 = diff;
                                    if (diff < 0) {
                                        n26 += n27;
                                        n25 += diff2;
                                    }
                                }
                            } else {
                                for (i2 in n7...(n9 + 1)) {
                                    var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var levelMap12: LevelMap;
                                    var flag13: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n26 >= 0 && n26 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n26 >= 0 && n26 < levelMap11.hei ? levelMap11.collisions[i2 + n26 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n26 * levelMap11.wid] & 4 == 0) {
                                        if (flag2) {
                                            if (roundtripReceiver._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = roundtripReceiver._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n26 >= 0 && n26 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n26 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n26 + 1)) {
                                                        var roundtripIndex = n26 - 1;
                                                        flag13 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag13 = true;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = true;
                                    }
                                    var flag14: Bool;
                                    if (!flag13) {
                                        var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                        var n31: Int;
                                        n31 = cast(n, Int);
                                        var cellIdx: Int;
                                        cellIdx = i2 + n26 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (n31 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n31 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag10 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n25 - absDiff3;
                                    n25 = diff;
                                    if (diff < 0) {
                                        n26 += n27;
                                        n25 += diff2;
                                    }
                                }
                            }
                            flag = flag10;
                        }
                    } else {
                        var n34: Int;
                        n34 = n3;
                        var n35: Int;
                        n35 = y;
                        var n36: Int;
                        n36 = n5;
                        var n37: Int;
                        n37 = y2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(n3, y) && isPositionEmptyWithoutOneWay(n5, y2))) {
                            flag = false;
                        } else {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n5 - n3;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag15: Bool;
                            flag15 = absDy > absDiff;
                            if (flag15) {
                                n34 = y;
                                n35 = n3;
                                n36 = y2;
                                n37 = n5;
                            }
                            if (n36 < n34) {
                                var n42: Int;
                                n42 = n34;
                                n34 = n36;
                                n36 = n42;
                                var n43: Int;
                                n43 = n35;
                                n35 = n37;
                                n37 = n43;
                            }
                            var diff2: Int;
                            diff2 = n36 - n34;
                            var diff3: Int;
                            diff3 = n37 - n35;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n48: Int;
                            n48 = Math.floor(diff2 / 2.0);
                            var n49: Int;
                            n49 = n35;
                            var n50: Int;
                            n50 = (n35 < n37 ? 1 : -1);
                            var flag16: Bool;
                            flag16 = true;
                            if (flag15) {
                                for (i3 in n34...(n36 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n49, i3)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n48 - absDiff3;
                                    n48 = diff;
                                    if (diff < 0) {
                                        n49 += n50;
                                        n48 += diff2;
                                    }
                                }
                            } else {
                                for (i4 in n34...(n36 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n49)) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n48 - absDiff3;
                                    n48 = diff;
                                    if (diff < 0) {
                                        n49 += n50;
                                        n48 += diff2;
                                    }
                                }
                            }
                            flag = flag16;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                return e;
            }
        }
        return null;
    }

    public function getVictims(): Array<Entity> {
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterUntargetables();
        t.filterByDeltaCells(this.activeCells);
        t.filterBySight(null, (null : Null<Int>));
        t.filterGlobalShieldeds();
        var result: Array<Entity> = ([] : Array<Entity>);
        for (current in t.currents) {
            if (!current.out) {
                result.push(current.e);
            }
        }
        return result;
    }

    public function isFiring(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.cd.has("firing");
        }
        return false;
    }

    public override function shoot(e: Entity): Void {
        super.shoot(e);
        if (!this.isFiring()) {
            this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_turret_fire, super.get_headX(), super.get_headY(), null, null, null);
            var e: Event = this._level.lAudio.playEventAt(hxd.Res.sfx.active.fire_spell2_loop, super.get_headX(), super.get_headY(), null, null, null);
            e.holdWhile(this.isFiring, true, 0.2, null);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("firing", 0.6 * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("firing")) {
            if (this.spr.groupName == "turretFlame") {
                var spr2: HSprite;
                spr2 = this.spr;
                                spr2.set(null, "turretFlameOn");
            }
            var spr3: HSprite = this.spr;
            var x: Float = spr3.x + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.x = x;
        } else {
            if (this.spr.groupName == "turretFlameOn") {
                var spr4: HSprite;
                spr4 = this.spr;
                                spr4.set(null, "turretFlame");
            }
        }
        if (this.cd.has("firing") && !this.cd.hasSetS("firingFx", 0.03, false)) {
            var fx2: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY2: Float = this.get_shootY();
            var diff: Float = this.leftMax - this.cx;
            fx2.fireThrow(shootX, shootY2, -1, (diff < 0.0 ? -diff : diff) * 24.0, this);
            var fx3: Fx = this._level.fx;
            var shootX2: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            var diff2: Float = this.rightMax - this.cx;
            fx3.fireThrow(shootX2, shootY, 1, (diff2 < 0.0 ? -diff2 : diff2) * 24.0, this);
        }
    }

    public function updateBounds(): Void {
        this.rightMax = this.cx;
        while (true) {
            var diff: Float = this.cx - this.rightMax;
            var flag: Bool;
            if ((diff < 0.0 ? -diff : diff) <= (this.rangeCase : Float)) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var nextRightMax: Int = this.rightMax + 1;
                var cy2: Int = this.cy;
                flag = !levelMap.hasColl(nextRightMax, cy2);
            } else {
                flag = false;
            }
            if (!flag) {
                break;
            }
            this.rightMax++;
        }
        this.leftMax = this.cx;
        while (true) {
            var diff: Float = this.cx - this.leftMax;
            var flag2: Bool;
            if ((diff < 0.0 ? -diff : diff) <= (this.rangeCase : Float)) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var prevLeftMax: Int = this.leftMax - 1;
                var cy3: Int = this.cy;
                flag2 = !levelMap2.hasColl(prevLeftMax, cy3);
            } else {
                flag2 = false;
            }
            if (!flag2) {
                break;
            }
            this.leftMax--;
        }
    }

    public override function deploy(): Void {
        super.deploy();
        this.updateBounds();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("firing") && !this.cd.hasSetS("tick", 0.3, false)) {
            if (this.affects[37].length <= 0) {
                for (d in 2...Std.int(this.rangeCase + 1)) {
                    var level2: pr.Level = this._level;
                    var diff: Int = this.cx - d;
                    var cy2: Int = this.cy;
                    var rand: Float = 0.8 + Math.random() * 0.30000000000000004;
                    var itemData: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        var item3: tool.InventItem = this.item;
                        itemData = (cast item3.getItemData());
                    }
                    var aoeDurationS: Float = rand * cast(itemData.props.aoeDuration, Float);
                    var itemData2: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        itemData2 = null;
                    } else {
                        var item4: tool.InventItem = this.item;
                        itemData2 = (cast item4.getItemData());
                    }
                    var propsDuration: Null<Float> = itemData2.props.duration;
                    var itemData3: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        itemData3 = (cast item5.getItemData());
                    }
                    level2.addAreaAffectS(diff, cy2, aoeDurationS, 88, cast(propsDuration, Float), Const.scaleHeroValueToTier(itemData3.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), null);
                }
                for (e in this.getVictims()) {
                    e.addAllAffixesFrom(this.item);
                    var parent: en.Hero = (cast this.parent : en.Hero);
                    var item6: tool.InventItem = this.item;
                    var itemData4: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item7: tool.InventItem = this.item;
                        itemData4 = (cast item7.getItemData());
                    }
                    var dotDmg: Float = parent.getDoTValue(item6, itemData4.props.dps, e, null);
                    var itemData5: Rows.ItemRow2 = null;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item8: tool.InventItem = this.item;
                        itemData5 = (cast item8.getItemData());
                    }
                    e.setAffectS(88, cast(itemData5.props.duration, Float), dotDmg, null);
                }
            }
        }
        if (!this.cd.hasSetS("bounds", 0.33, false)) {
            this.updateBounds();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.FireTurret.__eclids;
    }
}
