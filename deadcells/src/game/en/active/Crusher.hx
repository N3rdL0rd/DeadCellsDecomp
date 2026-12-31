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
        var enumParam: String;
        super(h, cx, cy, i);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam37):
                        enumParam = enumParam37;
                    case Active(enumParam38):
                        enumParam = enumParam38;
                    case Talisman(enumParam39):
                        enumParam = enumParam39;
                    case BagItem(enumParam40):
                        enumParam = enumParam40;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam41):
                        enumParam = enumParam41;
                    case PreciousLoot(enumParam42):
                        enumParam = enumParam42;
                    case Meta(enumParam43):
                        enumParam = enumParam43;
                    case Perk(enumParam44):
                        enumParam = enumParam44;
                    case Skin(enumParam45):
                        enumParam = enumParam45;
                    case Head(enumParam46):
                        enumParam = enumParam46;
                    case Aspect(enumParam47):
                        enumParam = enumParam47;
                    case BossRushStatueUnlock(enumParam48):
                        enumParam = enumParam48;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        this.maxUses = Std.int(cast(itemData.props.uses, Int));
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trinket", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventAt((cast loader.loadCache("sfx/active/active_crusher_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
        super.setGlowColor(47871, null, null, null);
    }

    public override function initStats(): Void {
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.initStats();
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam39):
                        enumParam = enumParam39;
                    case Active(enumParam40):
                        enumParam = enumParam40;
                    case Talisman(enumParam41):
                        enumParam = enumParam41;
                    case BagItem(enumParam42):
                        enumParam = enumParam42;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam43):
                        enumParam = enumParam43;
                    case PreciousLoot(enumParam44):
                        enumParam = enumParam44;
                    case Meta(enumParam45):
                        enumParam = enumParam45;
                    case Perk(enumParam46):
                        enumParam = enumParam46;
                    case Skin(enumParam47):
                        enumParam = enumParam47;
                    case Head(enumParam48):
                        enumParam = enumParam48;
                    case Aspect(enumParam49):
                        enumParam = enumParam49;
                    case BossRushStatueUnlock(enumParam50):
                        enumParam = enumParam50;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        var size: Int = Std.int(cast(itemData.props.range, Float));
        var n: Int = size + 1;
        for (i in -size...n) {
            super.addActiveCell(i, 0);
            super.addActiveCell(i, -1);
            super.addActiveCell(i, -2);
        }
    }

    public function crush(): Void {
        var enumParam: String;
        var reset: tool.Team.TeamMobIterator;
        var fx2: Fx;
        var value: Float;
        var value2: Float;
        var hei: Float;
        var value3: Float;
        var value4: Float;
        var value5: Float;
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_crusher_release.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.viewport.shakeS(0.2, 0.75, 0.5);
        var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; } = this.activeCells.iterator();
        while (c.hasNext()) {
            var c1: en.Active.DeltaCell;
            c1 = c.next();
            var hasColl: Bool;
            if (c1.dy == 0 && super.sightCheckCase(c1.dx + c1.e.cx, c1.dy + c1.e.cy, false, null)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var n: Int = c1.dx + c1.e.cx;
                var n2: Int = c1.dy + c1.e.cy + 1;
                hasColl = levelMap.hasColl(n, n2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                this._level.fx.crush((this.cx + this.xr) * 24.0 + c1.dx * 24, (this.cy + this.yr) * 24.0 + c1.dy * 24, 6439167, null);
            }
        }
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam228):
                        enumParam = enumParam228;
                    case Active(enumParam229):
                        enumParam = enumParam229;
                    case Talisman(enumParam230):
                        enumParam = enumParam230;
                    case BagItem(enumParam231):
                        enumParam = enumParam231;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam232):
                        enumParam = enumParam232;
                    case PreciousLoot(enumParam233):
                        enumParam = enumParam233;
                    case Meta(enumParam234):
                        enumParam = enumParam234;
                    case Perk(enumParam235):
                        enumParam = enumParam235;
                    case Skin(enumParam236):
                        enumParam = enumParam236;
                    case Head(enumParam237):
                        enumParam = enumParam237;
                    case Aspect(enumParam238):
                        enumParam = enumParam238;
                    case BossRushStatueUnlock(enumParam239):
                        enumParam = enumParam239;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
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
                    value = e.cx + e.xr;
                    value2 = e.cy + e.yr;
                    hei = e.hei;
                    fx2.crush(value * 24.0, value2 * 24.0 - e.hei * 0.5, 4246527, null);
                    if (a.isSuccess()) {
                        value3 = 0.1 + Math.random() * 0.1;
                        value4 = Std.random(2) * 2 - 1;
                        hei = Math.random();
                        hei *= 0.09999999999999998;
                        e.bump(value3 * value4, -(0.2 + hei), null);
                        value5 = (1.0 + Math.random()) * e.getDiminishingFactor(12, 1, 10, null);
                        e.setAffectS(8, value5);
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
            var n: Int = this.cy + 1;
            hasColl = levelMap.hasColl(eCx, n);
        } else {
            hasColl = false;
        }
        var hasColl2: Bool;
        if (hasColl) {
            var flag: Bool = false;
            var n2: Null<Int> = null;
            var this2: Entity = this;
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
        var n3: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n4: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var n5: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var n6: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n2 != null) {
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var n10: Int = n6;
            var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n3 >= 0 && n3 < levelMap4.wid && n4 >= 0 && n4 < levelMap4.hei) || levelMap4.hasColl(n3, n4) && levelMap4.collisions[n3 + n4 * levelMap4.wid] & 4 == 0) {
                if (flag) {
                    levelMap3 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var rtIndex = n4 - 1;
                    flag2 = n3 >= 0 && n3 < levelMap3.wid && n4 >= 0 && n4 < levelMap3.hei && (levelMap3.collisions[n3 + n4 * levelMap3.wid] & 8 != 0 && (!(levelMap3.hasColl(n3, n4 + 1)) || n3 >= 0 && n3 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n3 + (rtIndex) * levelMap3.wid] & 512 != 0));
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
                var n12: Int;
                n12 = n3 + n4 * levelMap5.wid;
                if (n12 >= levelMap5.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[n12];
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
                if (!(n5 >= 0 && n5 < levelMap6.wid && n6 >= 0 && n6 < levelMap6.hei) || levelMap6.hasColl(n5, n6) && levelMap6.collisions[n5 + n6 * levelMap6.wid] & 4 == 0) {
                    if (flag) {
                        levelMap7 = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtIndex = n6 - 1;
                        flag5 = n5 >= 0 && n5 < levelMap7.wid && n6 >= 0 && n6 < levelMap7.hei && (levelMap7.collisions[n5 + n6 * levelMap7.wid] & 8 != 0 && (!(levelMap7.hasColl(n5, n6 + 1)) || n5 >= 0 && n5 < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[n5 + (rtIndex) * levelMap7.wid] & 512 != 0));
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
                    var n14: Int;
                    n14 = n5 + n6 * levelMap8.wid;
                    if (n14 >= levelMap8.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[n14];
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
            var n15: Int = n6 - n4;
            var n16: Int = n5 - n3;
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var n18: Int = (n16 < 0 ? -n16 : n16);
            var flag7: Bool = n17 > n18;
            if (flag7) {
                n7 = n4;
                n8 = n3;
                n9 = n6;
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
            var n21: Int = n9 - n7;
            var n22: Int = n10 - n8;
            var n23: Int = (n22 < 0 ? -n22 : n22);
            var n24: Int = Math.floor(n23);
            var n25: Int = Math.floor(n21 / 2.0);
            var n26: Int = n8;
            var n27: Int = (n8 < n10 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                for (i in n7...n9 + 1) {
                    var levelMap9: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap10: LevelMap;
                    var flag8: Bool;
                    if (!(n26 >= 0 && n26 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n26 >= 0 && n26 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n26 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n26 + i * levelMap9.wid] & 4 == 0) {
                        if (flag) {
                            levelMap10 = (this2._level == null ? null : this2._level.map);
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
                        var levelMap11: LevelMap = (this2._level == null ? null : this2._level.map);
                        var n28: Int;
                        n28 = cast(n2, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n26 + i * levelMap11.wid;
                        if (n29 >= levelMap11.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n25 - n24;
                    n25 = n30;
                    if (n30 < 0) {
                        n26 += n27;
                        n25 += n21;
                    }
                }
            } else {
                for (i2 in n7...n9 + 1) {
                    var levelMap12: LevelMap = (this2._level == null ? null : this2._level.map);
                    var levelMap13: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n26 >= 0 && n26 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n26 >= 0 && n26 < levelMap12.hei ? levelMap12.collisions[i2 + n26 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n26 * levelMap12.wid] & 4 == 0) {
                        if (flag) {
                            levelMap13 = (this2._level == null ? null : this2._level.map);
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
                        var levelMap14: LevelMap = (this2._level == null ? null : this2._level.map);
                        var n31: Int;
                        n31 = cast(n2, Int);
                        var wid7: Int;
                        var n32: Int;
                        n32 = i2 + n26 * levelMap14.wid;
                        if (n32 >= levelMap14.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[n32];
                            if (fastSpot4 != null && (n31 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n31 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n33: Int;
                    n33 = n25 - n24;
                    n25 = n33;
                    if (n33 < 0) {
                        n26 += n27;
                        n25 += n21;
                    }
                }
            }
            return result;
        }
        var n34: Int = n3;
        var n35: Int = n4;
        var n36: Int = n5;
        var n37: Int = n6;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
        var n38: Int;
        var n39: Int;
        if (!(isPositionEmptyWithoutOneWay(n3, n4) && isPositionEmptyWithoutOneWay(n5, n6))) {
            return false;
        } else {
            var n40: Int = n6 - n4;
            n38 = n5 - n3;
            n39 = (n40 < 0 ? -n40 : n40);
        }
        var n41: Int = (n38 < 0 ? -n38 : n38);
        var flag12: Bool = n39 > n41;
        if (flag12) {
            n34 = n4;
            n35 = n3;
            n36 = n6;
            n37 = n5;
        }
        if (n36 < n34) {
            var n42: Int = n34;
            n34 = n36;
            n36 = n42;
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
        }
        var n44: Int = n36 - n34;
        var n45: Int = n37 - n35;
        var n46: Int = (n45 < 0 ? -n45 : n45);
        var n47: Int = Math.floor(n46);
        var n48: Int = Math.floor(n44 / 2.0);
        var n49: Int = n35;
        var n50: Int = (n35 < n37 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n34...n36 + 1) {
                if (!isPositionEmptyWithoutOneWay(n49, i3)) {
                    result2 = false;
                    break;
                }
                var n51: Int;
                n51 = n48 - n47;
                n48 = n51;
                if (n51 < 0) {
                    n49 += n50;
                    n48 += n44;
                }
            }
        } else {
            for (i4 in n34...n36 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n49)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n48 - n47;
                n48 = n52;
                if (n52 < 0) {
                    n49 += n50;
                    n48 += n44;
                }
            }
        }
        return result2;
            }
        return false;
}

    public override function fixedUpdate(): Void {
        var enumParam: String;
        var value: Float;
        var flag: Bool;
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
        if (this.cd.fastCheck.exists(134217728)) {
            if (this.affects[37].length > 0) {
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(134217728);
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
        var e1: Entity;
        while (e.hasNext()) {
            e1 = e.next();
            if (this.canAttack(e1)) {
                var e1Cd2: tool.Cooldown = e1.cd;
                var e1Cd: tool.Cooldown = e1.cd;
                var itemData5: Rows.ItemRow2;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam454):
                                enumParam = enumParam454;
                            case Active(enumParam455):
                                enumParam = enumParam455;
                            case Talisman(enumParam456):
                                enumParam = enumParam456;
                            case BagItem(enumParam457):
                                enumParam = enumParam457;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam458):
                                enumParam = enumParam458;
                            case PreciousLoot(enumParam459):
                                enumParam = enumParam459;
                            case Meta(enumParam460):
                                enumParam = enumParam460;
                            case Perk(enumParam461):
                                enumParam = enumParam461;
                            case Skin(enumParam462):
                                enumParam = enumParam462;
                            case Head(enumParam463):
                                enumParam = enumParam463;
                            case Aspect(enumParam464):
                                enumParam = enumParam464;
                            case BossRushStatueUnlock(enumParam465):
                                enumParam = enumParam465;
                        }
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData5 = (cast item3._itemData);
                }
                flag2 = !e1Cd2._hasSetF(-1891631104, cast(itemData5.props.duration, Float) * e1Cd.baseFps, false);
            } else {
                flag2 = false;
            }
            if (flag2) {
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind3: tool.InventItemKind = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam466):
                                enumParam = enumParam466;
                            case Active(enumParam467):
                                enumParam = enumParam467;
                            case Talisman(enumParam468):
                                enumParam = enumParam468;
                            case BagItem(enumParam469):
                                enumParam = enumParam469;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam470):
                                enumParam = enumParam470;
                            case PreciousLoot(enumParam471):
                                enumParam = enumParam471;
                            case Meta(enumParam472):
                                enumParam = enumParam472;
                            case Perk(enumParam473):
                                enumParam = enumParam473;
                            case Skin(enumParam474):
                                enumParam = enumParam474;
                            case Head(enumParam475):
                                enumParam = enumParam475;
                            case Aspect(enumParam476):
                                enumParam = enumParam476;
                            case BossRushStatueUnlock(enumParam477):
                                enumParam = enumParam477;
                        }
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData = (cast item4._itemData);
                }
                var propsDuration: Null<Float> = itemData.props.duration;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam478):
                                enumParam = enumParam478;
                            case Active(enumParam479):
                                enumParam = enumParam479;
                            case Talisman(enumParam480):
                                enumParam = enumParam480;
                            case BagItem(enumParam481):
                                enumParam = enumParam481;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam482):
                                enumParam = enumParam482;
                            case PreciousLoot(enumParam483):
                                enumParam = enumParam483;
                            case Meta(enumParam484):
                                enumParam = enumParam484;
                            case Perk(enumParam485):
                                enumParam = enumParam485;
                            case Skin(enumParam486):
                                enumParam = enumParam486;
                            case Head(enumParam487):
                                enumParam = enumParam487;
                            case Aspect(enumParam488):
                                enumParam = enumParam488;
                            case BossRushStatueUnlock(enumParam489):
                                enumParam = enumParam489;
                        }
                        item5._itemData = dataItem3.byId.get(enumParam);
                    }
                    itemData2 = (cast item5._itemData);
                }
                e1.setAffectS(133, cast(propsDuration, Float), itemData2.props.count, null);
            }
        }
        if (!this.cd.fastCheck.exists(2101346304) && !({ var cdRecv = this.cd; cdRecv._hasSetF(1463812096, 0.25 * this.cd.baseFps, false); })) {
            if (this.affects[37].length <= 0) {
                var parent3: Entity = this.parent;
                if (parent3._team == null) {
                    e = null;
                } else {
                    var team2: tool.Team = parent3._team;
                    e = team2.opponentsIterator.reset(team2);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    if (this.canAttack(e1)) {
                        var cd4: tool.Cooldown = this.cd;
                        var cd5: tool.Cooldown = this.cd;
                        if (this.item == null) {
                            itemData3 = null;
                        } else {
                            var item6: tool.InventItem = this.item;
                            if (item6._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = item6.kind;
                                switch (kind5) {
                                    case Weapon(enumParam490):
                                        enumParam = enumParam490;
                                    case Active(enumParam491):
                                        enumParam = enumParam491;
                                    case Talisman(enumParam492):
                                        enumParam = enumParam492;
                                    case BagItem(enumParam493):
                                        enumParam = enumParam493;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam494):
                                        enumParam = enumParam494;
                                    case PreciousLoot(enumParam495):
                                        enumParam = enumParam495;
                                    case Meta(enumParam496):
                                        enumParam = enumParam496;
                                    case Perk(enumParam497):
                                        enumParam = enumParam497;
                                    case Skin(enumParam498):
                                        enumParam = enumParam498;
                                    case Head(enumParam499):
                                        enumParam = enumParam499;
                                    case Aspect(enumParam500):
                                        enumParam = enumParam500;
                                    case BossRushStatueUnlock(enumParam501):
                                        enumParam = enumParam501;
                                }
                                item6._itemData = dataItem4.byId.get(enumParam);
                            }
                            itemData3 = (cast item6._itemData);
                        }
                        cd4._setF(134217728, cast(itemData3.props.effectCharge, Float) * cd5.baseFps, false);
                        var cd6: tool.Cooldown = this.cd;
                        var cd7: tool.Cooldown = this.cd;
                        var get6: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(134217728);
                        if (get6 == null) {
                            frames = 0.0;
                        } else {
                            frames = get6.frames;
                        }
                        var value2: Float = frames / this.cd.baseFps;
                        if (this.item == null) {
                            itemData4 = null;
                        } else {
                            var item7: tool.InventItem = this.item;
                            if (item7._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind6: tool.InventItemKind = item7.kind;
                                switch (kind6) {
                                    case Weapon(enumParam502):
                                        enumParam = enumParam502;
                                    case Active(enumParam503):
                                        enumParam = enumParam503;
                                    case Talisman(enumParam504):
                                        enumParam = enumParam504;
                                    case BagItem(enumParam505):
                                        enumParam = enumParam505;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam506):
                                        enumParam = enumParam506;
                                    case PreciousLoot(enumParam507):
                                        enumParam = enumParam507;
                                    case Meta(enumParam508):
                                        enumParam = enumParam508;
                                    case Perk(enumParam509):
                                        enumParam = enumParam509;
                                    case Skin(enumParam510):
                                        enumParam = enumParam510;
                                    case Head(enumParam511):
                                        enumParam = enumParam511;
                                    case Aspect(enumParam512):
                                        enumParam = enumParam512;
                                    case BossRushStatueUnlock(enumParam513):
                                        enumParam = enumParam513;
                                }
                                item7._itemData = dataItem5.byId.get(enumParam);
                            }
                            itemData4 = (cast item7._itemData);
                        }
                        cd6._setF(2101346304, (value2 + cast(itemData4.props.effectCD, Float)) * cd7.baseFps, false);
                        break;
                    }
                }
            }
        }
        if (!({ var cdRecv2 = this.cd; cdRecv2._hasSetF(2097152000, 0.06 * this.cd.baseFps, false); })) {
            if (this.affects[37].length <= 0) {
                c = this.activeCells.iterator();
                while (c.hasNext()) {
                    var c1: en.Active.DeltaCell = c.next();
                    if (c1.dy == 0 && super.sightCheckCase(c1.dx + c1.e.cx, c1.dy + c1.e.cy, (null : Null<Int>))) {
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var n: Int = c1.dx + c1.e.cx;
                        var n2: Int = c1.dy + c1.e.cy + 1;
                        hasColl = levelMap.hasColl(n, n2);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        this._level.fx.electricGround((c1.dx + c1.e.cx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - 3.0, 6439167);
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.chargeCaster(this, 1.0 - this.cd._getRatio(134217728), 6439167);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Crusher.__eclids;
    }
}
