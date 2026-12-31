// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;

class Crusher extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.Crusher {
        var e: en.active.Crusher = new en.active.Crusher(h, cx, cy, i);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [63447, 30318, 38538];

    @:s public var maxUses: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        this.maxUses = Std.int(cast(itemData.props.uses, Int));
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trinket", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var e: Event = la.playEventAt(hxd.Res.sfx.active.active_crusher_loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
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
        var size: Int = Std.int(cast(itemData.props.range, Float));
        var nextSize: Int = size + 1;
        for (i in -size...nextSize) {
            super.addActiveCell(i, 0);
            super.addActiveCell(i, -1);
            super.addActiveCell(i, -2);
        }
    }

    public function crush(): Void {
        var reset: tool.Team.TeamMobIterator;
        var fx2: Fx;
        var eCellX: Float;
        var eCellY: Float;
        var hei: Float;
        var rand: Float;
        var randSign: Float;
        var rand2: Float;
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_crusher_release, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.viewport.shakeS(0.2, 0.75, 0.5);
        var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; } = this.activeCells.iterator();
        while (c.hasNext()) {
            var c2: en.Active.DeltaCell;
            c2 = c.next();
            var hasColl: Bool;
            if (c2.dy == 0 && super.sightCheckCase(c2.dx + c2.e.cx, c2.dy + c2.e.cy, false, null)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx: Int = c2.dx + c2.e.cx;
                var cy: Int = c2.dy + c2.e.cy + 1;
                hasColl = levelMap.hasColl(cx, cy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                this._level.fx.crush((this.cx + this.xr) * 24.0 + c2.dx * 24, (this.cy + this.yr) * 24.0 + c2.dy * 24, 6439167, null);
            }
        }
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, itemData.props.power);
        a.addTag(7);
        if (this._team == null) {
            reset = null;
        } else {
            var team: tool.Team = this._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null) {
            if (reset.teamIdx >= reset.team.opposingTeams.length) {
                break;
            }
            if (reset.team.opposingTeams[reset.teamIdx] != null) {
                if (reset.memberIdx >= reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = reset.next();
                if (this.canAttack(e)) {
                    tool.atk.AttackUtils.hit(a, e);
                    fx2 = this._level.fx;
                    eCellX = e.cx + e.xr;
                    eCellY = e.cy + e.yr;
                    hei = e.hei;
                    fx2.crush(eCellX * 24.0, eCellY * 24.0 - e.hei * 0.5, 4246527, null);
                    if (a.isSuccess()) {
                        rand = 0.1 + Math.random() * 0.1;
                        randSign = Std.random(2) * 2 - 1;
                        hei = Math.random();
                        hei *= 0.09999999999999998;
                        e.bump(rand * randSign, -(0.2 + hei), null);
                        rand2 = (1.0 + Math.random()) * e.getDiminishingFactor(12, 1, 10, null);
                        e.setAffectS(8, rand2);
                    }
                }
            } else {
                break;
            }
        }
        this.maxUses--;
        if (this.maxUses <= 0) {
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10511423, 5255455, 0.7);
            super.kill();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "charging") {
            this.crush();
        }
    }

    public function canAttack(e: Entity): Bool {
        var hasColl: Bool;
        if (Std.is(e, en.Mob) && e._team == this._level.teamMob && e.canBeHitBy(this) && this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy))) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var eCx: Int = e.cx;
            var belowCy: Int = this.cy + 1;
            hasColl = levelMap.hasColl(eCx, belowCy);
        } else {
            hasColl = false;
        }
        var hasColl2: Bool;
        if (hasColl) {
            var flag: Bool = false;
            var n2: Null<Int> = null;
            var entity: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl2 = levelMap2.hasColl(eCx2, eCy);
            } else {
                hasColl2 = false;
            }
        if (hasColl2) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n2 != null) {
            var n7: Int = cx;
            var n8: Int = centerCy;
            var n9: Int = eCx;
            var n10: Int = eCenterCy;
            var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(cx >= 0 && cx < levelMap4.wid && centerCy >= 0 && centerCy < levelMap4.hei) || levelMap4.hasColl(cx, centerCy) && levelMap4.collisions[cx + centerCy * levelMap4.wid] & 4 == 0) {
                if (flag) {
                    levelMap3 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var rtIndex = centerCy - 1;
                    flag2 = cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei && (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0 && (!(levelMap3.hasColl(cx, centerCy + 1)) || cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0));
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            var flag3: Bool;
            if (!flag2) {
                var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var n11: Int;
                n11 = cast(n2, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap5.wid;
                if (cellIdx >= levelMap5.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[cellIdx];
                    if (fastSpot != null && (n11 > 31 ? fastSpot.high : fastSpot.low) & 1 << n11 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap6: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                var levelMap7: LevelMap;
                var flag5: Bool;
                if (!(eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) || levelMap6.hasColl(eCx, eCenterCy) && levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 4 == 0) {
                    if (flag) {
                        levelMap7 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtIndex = eCenterCy - 1;
                        flag5 = eCx >= 0 && eCx < levelMap7.wid && eCenterCy >= 0 && eCenterCy < levelMap7.hei && (levelMap7.collisions[eCx + eCenterCy * levelMap7.wid] & 8 != 0 && (!(levelMap7.hasColl(eCx, eCenterCy + 1)) || eCx >= 0 && eCx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[eCx + (rtIndex) * levelMap7.wid] & 512 != 0));
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var levelMap8: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var n13: Int;
                    n13 = cast(n2, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap8.wid;
                    if (cellIdx >= levelMap8.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag7: Bool = absDiff > absDiff2;
            if (flag7) {
                n7 = centerCy;
                n8 = cx;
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
            var n26: Int = n8;
            var n27: Int = (n8 < n10 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                for (i in n7...n9 + 1) {
                    var levelMap9: LevelMap = (entity._level == null ? null : entity._level.map);
                    var levelMap10: LevelMap;
                    var flag8: Bool;
                    if (!(n26 >= 0 && n26 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n26 >= 0 && n26 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n26 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n26 + i * levelMap9.wid] & 4 == 0) {
                        if (flag) {
                            levelMap10 = (entity._level == null ? null : entity._level.map);
                            var rtIndex = i - 1;
                            flag8 = n26 >= 0 && n26 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (levelMap10.collisions[n26 + i * levelMap10.wid] & 8 != 0 && (!(levelMap10.hasColl(n26, i + 1)) || n26 >= 0 && n26 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n26 + (rtIndex) * levelMap10.wid] & 512 != 0));
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap11: LevelMap = (entity._level == null ? null : entity._level.map);
                        var n28: Int;
                        n28 = cast(n2, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n26 + i * levelMap11.wid;
                        if (cellIdx >= levelMap11.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n25 - absDiff4;
                    n25 = diff;
                    if (diff < 0) {
                        n26 += n27;
                        n25 += diff3;
                    }
                }
            } else {
                for (i2 in n7...n9 + 1) {
                    var levelMap12: LevelMap = (entity._level == null ? null : entity._level.map);
                    var levelMap13: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n26 >= 0 && n26 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n26 >= 0 && n26 < levelMap12.hei ? levelMap12.collisions[i2 + n26 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n26 * levelMap12.wid] & 4 == 0) {
                        if (flag) {
                            levelMap13 = (entity._level == null ? null : entity._level.map);
                            var rtIndex = n26 - 1;
                            flag10 = i2 >= 0 && i2 < levelMap13.wid && n26 >= 0 && n26 < levelMap13.hei && (levelMap13.collisions[i2 + n26 * levelMap13.wid] & 8 != 0 && (!(levelMap13.hasColl(i2, n26 + 1)) || i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0));
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                    var flag11: Bool;
                    if (!flag10) {
                        var levelMap14: LevelMap = (entity._level == null ? null : entity._level.map);
                        var n31: Int;
                        n31 = cast(n2, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n26 * levelMap14.wid;
                        if (cellIdx >= levelMap14.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n31 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n31 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n25 - absDiff4;
                    n25 = diff;
                    if (diff < 0) {
                        n26 += n27;
                        n25 += diff3;
                    }
                }
            }
            return result;
        }
        var n34: Int = cx;
        var n35: Int = centerCy;
        var n36: Int = eCx;
        var n37: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - centerCy;
            diff = eCx - cx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag12: Bool = absDiff4 > absDiff;
        if (flag12) {
            n34 = centerCy;
            n35 = cx;
            n36 = eCenterCy;
            n37 = eCx;
        }
        if (n36 < n34) {
            var n42: Int = n34;
            n34 = n36;
            n36 = n42;
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
        }
        var diff2: Int = n36 - n34;
        var diff3: Int = n37 - n35;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n48: Int = Math.floor(diff2 / 2.0);
        var n49: Int = n35;
        var n50: Int = (n35 < n37 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n34...n36 + 1) {
                if (!isPositionEmptyWithoutOneWay(n49, i3)) {
                    result2 = false;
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
            for (i4 in n34...n36 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n49)) {
                    result2 = false;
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
        return result2;
            }
        return false;
}

    public override function fixedUpdate(): Void {
        var flag2: Bool;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var frames: Float;
        var itemData4: Rows.ItemRow2;
        var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; };
        var levelMap: LevelMap;
        var hasColl: Bool;
        super.fixedUpdate();
        if (this.cd.has("charging")) {
            if (this.affects[37].length > 0) {
                var cd2: tool.Cooldown = this.cd;
                cd2.unset("charging");
            }
        }
        var parent2: Entity = this.parent;
        var e: tool.Team.TeamIterator;
        if (parent2._team == null) {
            e = null;
        } else {
            var team: tool.Team = parent2._team;
            e = team.opponentsIterator.reset(team);
        }
        var e2: Entity;
        while (e.hasNext()) {
            e2 = e.next();
            if (this.canAttack(e2)) {
                var e1Cd2: tool.Cooldown = e2.cd;
                var e1Cd: tool.Cooldown = e2.cd;
                var itemData5: Rows.ItemRow2;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    itemData5 = (cast item3.getItemData());
                }
                flag2 = !e1Cd2.hasSetF("CrusherThawTick", cast(itemData5.props.duration, Float) * e1Cd.baseFps, false);
            } else {
                flag2 = false;
            }
            if (flag2) {
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    itemData = (cast item4.getItemData());
                }
                var propsDuration: Null<Float> = itemData.props.duration;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    itemData2 = (cast item5.getItemData());
                }
                e2.setAffectS(133, cast(propsDuration, Float), itemData2.props.count, null);
            }
        }
        if (!this.cd.has("coolDown") && !({ var cdRecv = this.cd; cdRecv.hasSetF("tick", 0.25 * this.cd.baseFps, false); })) {
            if (this.affects[37].length <= 0) {
                var parent3: Entity = this.parent;
                if (parent3._team == null) {
                    e = null;
                } else {
                    var team2: tool.Team = parent3._team;
                    e = team2.opponentsIterator.reset(team2);
                }
                while (e.hasNext()) {
                    e2 = e.next();
                    if (this.canAttack(e2)) {
                        var cd4: tool.Cooldown = this.cd;
                        var cd5: tool.Cooldown = this.cd;
                        if (this.item == null) {
                            itemData3 = null;
                        } else {
                            var item6: tool.InventItem = this.item;
                            itemData3 = (cast item6.getItemData());
                        }
                        cd4.setF("charging", cast(itemData3.props.effectCharge, Float) * cd5.baseFps, false);
                        var cd6: tool.Cooldown = this.cd;
                        var cd7: tool.Cooldown = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("charging"));
                        if (toolCdInst == null) {
                            frames = 0.0;
                        } else {
                            frames = toolCdInst.frames;
                        }
                        var value2: Float = frames / this.cd.baseFps;
                        if (this.item == null) {
                            itemData4 = null;
                        } else {
                            var item7: tool.InventItem = this.item;
                            itemData4 = (cast item7.getItemData());
                        }
                        cd6.setF("coolDown", (value2 + cast(itemData4.props.effectCD, Float)) * cd7.baseFps, false);
                        break;
                    }
                }
            }
        }
        if (!({ var cdRecv2 = this.cd; cdRecv2.hasSetF("groundFx", 0.06 * this.cd.baseFps, false); })) {
            if (this.affects[37].length <= 0) {
                c = this.activeCells.iterator();
                while (c.hasNext()) {
                    var c: en.Active.DeltaCell = c.next();
                    if (c.dy == 0 && super.sightCheckCase(c.dx + c.e.cx, c.dy + c.e.cy, (null : Null<Int>))) {
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var cx: Int = c.dx + c.e.cx;
                        var cy: Int = c.dy + c.e.cy + 1;
                        hasColl = levelMap.hasColl(cx, cy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        this._level.fx.electricGround((c.dx + c.e.cx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - 3.0, 6439167);
                    }
                }
            }
        }
        if (this.cd.has("charging")) {
            this._level.fx.chargeCaster(this, 1.0 - this.cd._getRatio(this.cd.key("charging")), 6439167);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Crusher.__eclids;
    }
}
