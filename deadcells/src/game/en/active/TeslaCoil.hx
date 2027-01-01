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
import libs.misc.Bresenham;

class TeslaCoil extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.TeslaCoil {
        var e: en.active.TeslaCoil = new en.active.TeslaCoil(h, cx, cy, i);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public var rangeCase: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 33.599999999999994;
        this.radius = 28.799999999999997;
    }

    @:generated public static var __eclids: Array<Int> = [58319, 41031, 30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "turretCoil", 0.5, 0.5, Const.DP_ROOM_BACK, null, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var e: Event = la.playEventAt(hxd.Res.sfx.active.active_teslaCoil_loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
        super.setGlowColor(47871, null, null, null);
    }

    public override function initStats(): Void {
        var itemData: Rows.ItemRow2;
        super.initStats();
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        this.rangeCase = Std.int(cast(itemData.props.range, Float));
        super.clearActiveCells();
        for (tile in Bresenham.getDisc(this.cx, this.cy, this.rangeCase)) {
            super.addActiveCell(tile.x - this.cx, tile.y - this.cy);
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
        var src: Entity = null;
        var spot: Null<Int> = null;
        t.filterBySight(src, spot);
        t.filterByClass(en.Mob);
        var result: Array<Entity> = ([] : Array<Entity>);
        for (current in t.currents) {
            if (!current.out) {
                result.push(current.e);
            }
        }
        return result;
    }

    public override function shoot(e: Entity): Void {
        super.shoot(e);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("firing", 0.6 * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        var enumParam: String;
        var aoeDurationS: Float;
        var itemData: Rows.ItemRow2;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var propsDuration: Null<Float>;
        var itemData2: Rows.ItemRow2;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var eCd: tool.Cooldown;
        var frames: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var flag: Bool;
        var fx2: Fx;
        var headX: Float;
        var headY: Float;
        var eCellX: Float;
        var eCenterY: Float;
        var itemData3: Rows.ItemRow2;
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var propsColor: Null<Int>;
        var itemData4: Rows.ItemRow2;
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData5: Rows.ItemRow2;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var propsDps: Dynamic;
        var rand: libs.Rand;
        rand = null;
        var flag2: Bool;
        flag2 = false;
        var propsDps2: Float;
        var typeof: Type.ValueType;
        var propsDps3: String;
        var propsDps4: Array<Float>;
        var propsDp: Float;
        var value5: Float;
        var seed: Float;
        var value6: Float;
        var value7: Float;
        var propsDp2: Float;
        var propsDp3: Float;
        var seed2: Float;
        var itemData6: Rows.ItemRow2;
        var item9: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var atk: tool.atk.AttackData;
        var itemData7: Rows.ItemRow2;
        var item10: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        super.fixedUpdate();
        if (this.cd.has("firing")) {
            if (this.affects[37].length <= 0) {
                var nextRangeCase: Int;
                nextRangeCase = Std.int(this.rangeCase + 1);
                for (d in 2...nextRangeCase) {
                    var level2: pr.Level;
                    level2 = this._level;
                    var diff: Int;
                    diff = this.cx - d;
                    var cy2: Int;
                    cy2 = this.cy;
                    var rand: Float;
                    rand = 0.8 + Math.random() * 0.30000000000000004;
                    var itemData8: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData8 = null;
                    } else {
                        var item3: tool.InventItem;
                        item3 = this.item;
                        if (item3._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem = Data.item;
                            var kind2: tool.InventItemKind;
                            kind2 = item3.kind;
                            switch (kind2) {
                                case Weapon(id):
                                    enumParam = id;
                                case Active(id):
                                    enumParam = id;
                                case Talisman(id):
                                    enumParam = id;
                                case BagItem(id):
                                    enumParam = id;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(id):
                                    enumParam = id;
                                case PreciousLoot(id):
                                    enumParam = id;
                                case Meta(id):
                                    enumParam = id;
                                case Perk(id):
                                    enumParam = id;
                                case Skin(id):
                                    enumParam = id;
                                case Head(id):
                                    enumParam = id;
                                case Aspect(id):
                                    enumParam = id;
                                case BossRushStatueUnlock(id):
                                    enumParam = id;
                            }
                            item3._itemData = dataItem.byId.get(enumParam);
                        }
                        itemData8 = (cast item3._itemData);
                    }
                    aoeDurationS = rand * cast(itemData8.props.aoeDuration, Float);
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item4.kind;
                            switch (kind3) {
                                case Weapon(id):
                                    enumParam = id;
                                case Active(id):
                                    enumParam = id;
                                case Talisman(id):
                                    enumParam = id;
                                case BagItem(id):
                                    enumParam = id;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(id):
                                    enumParam = id;
                                case PreciousLoot(id):
                                    enumParam = id;
                                case Meta(id):
                                    enumParam = id;
                                case Perk(id):
                                    enumParam = id;
                                case Skin(id):
                                    enumParam = id;
                                case Head(id):
                                    enumParam = id;
                                case Aspect(id):
                                    enumParam = id;
                                case BossRushStatueUnlock(id):
                                    enumParam = id;
                            }
                            item4._itemData = dataItem2.byId.get(enumParam);
                        }
                        itemData = (cast item4._itemData);
                    }
                    propsDuration = itemData.props.duration;
                    if (this.item == null) {
                        itemData2 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
                                case Weapon(id):
                                    enumParam = id;
                                case Active(id):
                                    enumParam = id;
                                case Talisman(id):
                                    enumParam = id;
                                case BagItem(id):
                                    enumParam = id;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(id):
                                    enumParam = id;
                                case PreciousLoot(id):
                                    enumParam = id;
                                case Meta(id):
                                    enumParam = id;
                                case Perk(id):
                                    enumParam = id;
                                case Skin(id):
                                    enumParam = id;
                                case Head(id):
                                    enumParam = id;
                                case Aspect(id):
                                    enumParam = id;
                                case BossRushStatueUnlock(id):
                                    enumParam = id;
                            }
                            item5._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData2 = (cast item5._itemData);
                    }
                    level2.addAreaAffectS(diff, cy2, aoeDurationS, 93, cast(propsDuration, Float), Const.scaleHeroValueToTier(itemData2.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
                for (e in this.getVictims()) {
                    eCd = e.cd;
                    frames = 0.2 * e.cd.baseFps;
                    fastCheck = eCd.fastCheck;
                    if (eCd.has("teslaCoilHit")) {
                        flag = true;
                    } else {
                        eCd.setF("teslaCoilHit", frames, false);
                        flag = false;
                    }
                    if (!flag) {
                        fx2 = this._level.fx;
                        headX = super.get_headX();
                        headY = super.get_headY();
                        eCellX = e.cx + e.xr;
                        eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        if (this.item == null) {
                            itemData3 = null;
                        } else {
                            item6 = this.item;
                            if (item6._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = item6.kind;
                                switch (kind5) {
                                    case Weapon(id):
                                        enumParam = id;
                                    case Active(id):
                                        enumParam = id;
                                    case Talisman(id):
                                        enumParam = id;
                                    case BagItem(id):
                                        enumParam = id;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(id):
                                        enumParam = id;
                                    case PreciousLoot(id):
                                        enumParam = id;
                                    case Meta(id):
                                        enumParam = id;
                                    case Perk(id):
                                        enumParam = id;
                                    case Skin(id):
                                        enumParam = id;
                                    case Head(id):
                                        enumParam = id;
                                    case Aspect(id):
                                        enumParam = id;
                                    case BossRushStatueUnlock(id):
                                        enumParam = id;
                                }
                                item6._itemData = dataItem4.byId.get(enumParam);
                            }
                            itemData3 = (cast item6._itemData);
                        }
                        propsColor = itemData3.props.color2;
                        if (this.item == null) {
                            itemData4 = null;
                        } else {
                            item7 = this.item;
                            if (item7._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item7.kind;
                                switch (kind6) {
                                    case Weapon(id):
                                        enumParam = id;
                                    case Active(id):
                                        enumParam = id;
                                    case Talisman(id):
                                        enumParam = id;
                                    case BagItem(id):
                                        enumParam = id;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(id):
                                        enumParam = id;
                                    case PreciousLoot(id):
                                        enumParam = id;
                                    case Meta(id):
                                        enumParam = id;
                                    case Perk(id):
                                        enumParam = id;
                                    case Skin(id):
                                        enumParam = id;
                                    case Head(id):
                                        enumParam = id;
                                    case Aspect(id):
                                        enumParam = id;
                                    case BossRushStatueUnlock(id):
                                        enumParam = id;
                                }
                                item7._itemData = dataItem5.byId.get(enumParam);
                            }
                            itemData4 = (cast item7._itemData);
                        }
                        fx2.lightningBolt(headX, headY, eCellX * 24.0, eCenterY, 0.2, cast(propsColor, Int), cast(itemData4.props.color, Int), null, null, null);
                        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_teslaCoil_release, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                        if (this.item == null) {
                            itemData5 = null;
                        } else {
                            item8 = this.item;
                            if (item8._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item8.kind;
                                switch (kind7) {
                                    case Weapon(id):
                                        enumParam = id;
                                    case Active(id):
                                        enumParam = id;
                                    case Talisman(id):
                                        enumParam = id;
                                    case BagItem(id):
                                        enumParam = id;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(id):
                                        enumParam = id;
                                    case PreciousLoot(id):
                                        enumParam = id;
                                    case Meta(id):
                                        enumParam = id;
                                    case Perk(id):
                                        enumParam = id;
                                    case Skin(id):
                                        enumParam = id;
                                    case Head(id):
                                        enumParam = id;
                                    case Aspect(id):
                                        enumParam = id;
                                    case BossRushStatueUnlock(id):
                                        enumParam = id;
                                }
                                item8._itemData = dataItem6.byId.get(enumParam);
                            }
                            itemData5 = (cast item8._itemData);
                        }
                        propsDps = itemData5.props.dps;
                        if (propsDps == null) {
                            propsDps2 = 0.0;
                        } else {
                            typeof = Type.typeof(propsDps);
                            switch (typeof) {
                                case TInt, TFloat:
                                    propsDps2 = cast(propsDps, Float);
                                case TBool:
                                    propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                case TClass(var64):
                                    if (var64 != hl.types.ArrayBase) {
                                        if (var64 != String) {
                                            propsDps2 = 0.0;
                                        } else {
                                            if (propsDps == null) {
                                                propsDps3 = null;
                                            } else {
                                                propsDps3 = Std.string(propsDps);
                                            }
                                            enumParam = propsDps3.substr(1, 999);
                                            propsDps2 = cast(Std.parseInt("0x" + enumParam), Int);
                                        }
                                    } else {
                                        propsDps4 = propsDps;
                                        if (propsDps4.length == 1) {
                                            if (flag2 || Cdb.NO_RANDOM) {
                                                propsDps2 = propsDps4[0];
                                            } else {
                                                propsDp = propsDps4[0];
                                                if (rand == null) {
                                                    value5 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    seed = (rand.seed * 16807.0) % 2147483647.0;
                                                    rand.seed = seed;
                                                    value5 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                value6 = propsDp * value5;
                                                if (Type.typeof(propsDps4[0]) == Type.ValueType.TInt) {
                                                    value7 = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
                                                } else {
                                                    value7 = value6;
                                                }
                                                propsDps2 = value7;
                                            }
                                        } else {
                                            if (flag2) {
                                                propsDps2 = (propsDps4[0] + propsDps4[1]) * 0.5;
                                            } else {
                                                if (rand == null) {
                                                    propsDp2 = propsDps4[0];
                                                    var propsDp4: Float;
                                                    propsDp4 = propsDps4[1];
                                                    propsDps2 = propsDp2 + Math.random() * (propsDp4 - propsDp2);
                                                } else {
                                                    propsDp3 = propsDps4[0];
                                                    seed2 = (rand.seed * 16807.0) % 2147483647.0;
                                                    rand.seed = seed2;
                                                    propsDps2 = propsDp3 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps4[1] - propsDp3);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    propsDps2 = 0.0;
                            }
                        }
                        if (this.item == null) {
                            itemData6 = null;
                        } else {
                            item9 = this.item;
                            if (item9._itemData == null) {
                                dataItem7 = Data.item;
                                kind8 = item9.kind;
                                switch (kind8) {
                                    case Weapon(id):
                                        enumParam = id;
                                    case Active(id):
                                        enumParam = id;
                                    case Talisman(id):
                                        enumParam = id;
                                    case BagItem(id):
                                        enumParam = id;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(id):
                                        enumParam = id;
                                    case PreciousLoot(id):
                                        enumParam = id;
                                    case Meta(id):
                                        enumParam = id;
                                    case Perk(id):
                                        enumParam = id;
                                    case Skin(id):
                                        enumParam = id;
                                    case Head(id):
                                        enumParam = id;
                                    case Aspect(id):
                                        enumParam = id;
                                    case BossRushStatueUnlock(id):
                                        enumParam = id;
                                }
                                item9._itemData = dataItem7.byId.get(enumParam);
                            }
                            itemData6 = (cast item9._itemData);
                        }
                        atk = tool.atk.AttackUtils.createFromHeroActive(this, propsDps2 * cast(itemData6.props.effectCD, Float));
                        atk.dmgType = DamageType.Electricity;
                        tool.atk.AttackUtils.hit(atk, e);
                        if (atk.isSuccess()) {
                            if (this.item == null) {
                                itemData7 = null;
                            } else {
                                item10 = this.item;
                                if (item10._itemData == null) {
                                    dataItem8 = Data.item;
                                    kind9 = item10.kind;
                                    switch (kind9) {
                                        case Weapon(id):
                                            enumParam = id;
                                        case Active(id):
                                            enumParam = id;
                                        case Talisman(id):
                                            enumParam = id;
                                        case BagItem(id):
                                            enumParam = id;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(id):
                                            enumParam = id;
                                        case PreciousLoot(id):
                                            enumParam = id;
                                        case Meta(id):
                                            enumParam = id;
                                        case Perk(id):
                                            enumParam = id;
                                        case Skin(id):
                                            enumParam = id;
                                        case Head(id):
                                            enumParam = id;
                                        case Aspect(id):
                                            enumParam = id;
                                        case BossRushStatueUnlock(id):
                                            enumParam = id;
                                    }
                                    item10._itemData = dataItem8.byId.get(enumParam);
                                }
                                itemData7 = (cast item10._itemData);
                            }
                            e.setAffectS(91, cast 3, itemData7.props.dps2, null);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var currentGroup: LibGroup;
        var currentGroup2: LibGroup;
        var frame: FrameData;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var currentGroup3: LibGroup;
        var lib5: SpriteLib;
        var groupName4: String;
        var currentGroup4: LibGroup;
        var frame2: FrameData;
        super.postUpdate();
        if (this.cd.has("firing")) {
            if (this.spr.groupName == "turretCoil") {
                var spr2: HSprite = this.spr;
                var rtVisualLibrary60:SpriteLib = null;
                var rtVisualFrame60:Int = 0;
                if (rtVisualLibrary60 != null) {
                    if (rtVisualLibrary60.pages == null || rtVisualLibrary60.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr2.allocated && spr2.lib != null) {
                        spr2.lib.removeChild(spr2);
                    }
                    spr2.lib = rtVisualLibrary60;
                    if (spr2.allocated) {
                        spr2.lib.addChild(spr2);
                    }
                    if (spr2.pivot.isUndefined) {
                        var pivot2: SpritePivot = spr2.pivot;
                        pivot2.centerFactorX = spr2.lib.defaultCenterX;
                        pivot2.centerFactorY = spr2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if ("turretCoilOn" != spr2.groupName) {
                    spr2.groupName = "turretCoilOn";
                }
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                    var lib3: SpriteLib = spr2.lib;
                    var groupName2: String = spr2.groupName;
                    if (groupName2 == null) {
                        currentGroup = lib3.currentGroup;
                    } else {
                        currentGroup = lib3.groups.get(groupName2);
                    }
                    spr2.group = currentGroup;
                    var lib2: SpriteLib = spr2.lib;
                    var groupName5: String = spr2.groupName;
                    if (groupName5 == null) {
                        currentGroup2 = lib2.currentGroup;
                    } else {
                        currentGroup2 = lib2.groups.get(groupName5);
                    }
                    if (currentGroup2 == null) {
                        frame = null;
                    } else {
                        frame = currentGroup2.frames[rtVisualFrame60];
                    }
                    spr2.frameData = frame;
                    if (spr2.frameData == null) {
                        throw 'Unknown frame: ${spr2.groupName}(${rtVisualFrame60})';
                    }
                    if (spr2.rawTile == null) {
                        spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                    } else {
                        spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                    }
                    if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                        spr2.onPageChange();
                    }
                    spr2.lastPage = spr2.frameData.page;
                    spr2.setFrame(rtVisualFrame60);
                } else {
                    spr2.setEmptyTexture();
                }
                var level2: pr.Level = this._level;
                var xPx: Float = (this.cx + this.xr) * 24.0;
                var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    itemData = (cast item3.getItemData());
                }
                var propsColor: Null<Int> = itemData.props.color;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    itemData2 = (cast item4.getItemData());
                }
                FlashLight.create(level2, xPx, centerY, cast(propsColor, Int), 120.0, cast 2, itemData2.props.effectCD, null);
            }
            var spr3: HSprite = this.spr;
            var x: Float = spr3.x + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.x = x;
            if (!this.cd.hasSetF("teslaCoilRandomBoltFX", ({ var rate: tool.Cooldown = this.cd; Math.random() * 0.2 * rate.baseFps; }), false)) {
                var rangeCasePx: Int = this.rangeCase * 24;
                var randomX: Float = (24.0 + Math.random() * (rangeCasePx - 24.0)) * (Std.random(2) * 2 - 1);
                var rangeCasePx2: Int = this.rangeCase * 24;
                var randomY: Float = 24.0 + Math.random() * (rangeCasePx2 - 24.0);
                if (super.sightCheckCase(Std.int(((this.cx + this.xr) * 24.0 + randomX) / 24.0), Std.int(((this.cy + this.yr) * 24.0 - randomY) / 24.0), false, null)) {
                    var fx2: Fx = this._level.fx;
                    var headX: Float = super.get_headX();
                    var headY: Float = super.get_headY();
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var yPx: Float = (this.cy + this.yr) * 24.0;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        itemData3 = (cast item5.getItemData());
                    }
                    var propsColor2: Null<Int> = itemData3.props.color2;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item6: tool.InventItem = this.item;
                        itemData4 = (cast item6.getItemData());
                    }
                    fx2.lightningBolt(headX, headY, xPx + randomX, yPx - randomY, 0.2, cast(propsColor2, Int), cast(itemData4.props.color, Int), null, false, false);
                }
            }
            if (!this.cd.hasSetS("teslaCoilCircleBoltFX", 0.4, false)) {
                var fx3: Fx = this._level.fx;
                var rangeCasePx: Int = this.rangeCase * 24;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item7: tool.InventItem = this.item;
                    itemData5 = (cast item7.getItemData());
                }
                fx3.teslaCoilElectricArea(this, rangeCasePx, cast(itemData5.props.color, Int));
            }
        } else {
            if (this.spr.groupName == "turretCoilOn") {
                var spr4: HSprite = this.spr;
                var rtVisualLibrary349:SpriteLib = null;
                var rtVisualFrame349:Int = 0;
                if (rtVisualLibrary349 != null) {
                    if (rtVisualLibrary349.pages == null || rtVisualLibrary349.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr4.allocated && spr4.lib != null) {
                        spr4.lib.removeChild(spr4);
                    }
                    spr4.lib = rtVisualLibrary349;
                    if (spr4.allocated) {
                        spr4.lib.addChild(spr4);
                    }
                    if (spr4.pivot.isUndefined) {
                        var pivot3: SpritePivot = spr4.pivot;
                        pivot3.centerFactorX = spr4.lib.defaultCenterX;
                        pivot3.centerFactorY = spr4.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if ("turretCoil" != spr4.groupName) {
                    spr4.groupName = "turretCoil";
                }
                if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null) {
                    var lib4: SpriteLib = spr4.lib;
                    var groupName3: String = spr4.groupName;
                    if (groupName3 == null) {
                        currentGroup3 = lib4.currentGroup;
                    } else {
                        currentGroup3 = lib4.groups.get(groupName3);
                    }
                    spr4.group = currentGroup3;
                    lib5 = spr4.lib;
                    groupName4 = spr4.groupName;
                    if (groupName4 == null) {
                        currentGroup4 = lib5.currentGroup;
                    } else {
                        currentGroup4 = lib5.groups.get(groupName4);
                    }
                    if (currentGroup4 == null) {
                        frame2 = null;
                    } else {
                        frame2 = currentGroup4.frames[rtVisualFrame349];
                    }
                    spr4.frameData = frame2;
                    if (spr4.frameData == null) {
                        throw 'Unknown frame: ${spr4.groupName}(${rtVisualFrame349})';
                    }
                    if (spr4.rawTile == null) {
                        spr4.rawTile = spr4.lib.pages[spr4.frameData.page].clone();
                    } else {
                        spr4.rawTile.setTexture(spr4.lib.pages[spr4.frameData.page].innerTex);
                    }
                    if (spr4.lastPage != spr4.frameData.page && spr4.onPageChange != null) {
                        spr4.onPageChange();
                    }
                    spr4.lastPage = spr4.frameData.page;
                    spr4.setFrame(rtVisualFrame349);
                } else {
                    spr4.setEmptyTexture();
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.TeslaCoil.__eclids;
    }
}
