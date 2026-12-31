// This file has been completely decompiled.
package ui.hud.map.painter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;

class MapPainter {
    public var level: pr.Level;
    public var hasReflectFlag: Bool;
    public var hasHorizonFlag: Bool;
    public var waterMarkers: Array<{ var cy: Int; var left: Int; var right: Int; }>;
    public var horizonY: Int;
    public var currentColorGrid: Array<Array<Int>>;
    public var currentAltColorGrid: Array<Array<{ var alpha: Float; var color: Int; }>>;

    public function new(level: pr.Level) {
        this.hasHorizonFlag = false;
        this.hasReflectFlag = false;
        this.level = level;
        var n: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.level.map.infos.flagsProps;
        var zzShiftGen0: Null<Int> = null;
        var zzShiftLoot0: Null<Int> = null;
        var zzShiftGameplay0: Null<Int> = null;
        var zzShiftMeta0: Null<Int> = null;
        var hasReflectFlag: Bool;
        if (zzShiftGen0 != null) {
            hasReflectFlag = infosFlagsProps.genFlags & 1 << cast(zzShiftGen0, Int) != 0;
        } else {
            if (zzShiftLoot0 != null) {
                hasReflectFlag = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot0, Int) != 0;
            } else {
                if (zzShiftGameplay0 != null) {
                    hasReflectFlag = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay0, Int) != 0;
                } else {
                    if (zzShiftMeta0 != null) {
                        hasReflectFlag = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta0, Int) != 0;
                    } else {
                        hasReflectFlag = n == null || infosFlagsProps.visualFlags & 1 << cast(n, Int) != 0;
                    }
                }
            }
        }
        this.hasReflectFlag = hasReflectFlag;
        var n2: Null<Int> = 2;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.level.map.infos.flagsProps;
        var zzShiftGen1: Null<Int> = null;
        var zzShiftLoot1: Null<Int> = null;
        var zzShiftGameplay1: Null<Int> = null;
        var zzShiftMeta1: Null<Int> = null;
        var hasHorizonFlag: Bool;
        if (zzShiftGen1 != null) {
            hasHorizonFlag = infosFlagsProps2.genFlags & 1 << cast(zzShiftGen1, Int) != 0;
        } else {
            if (zzShiftLoot1 != null) {
                hasHorizonFlag = infosFlagsProps2.lootFlags & 1 << cast(zzShiftLoot1, Int) != 0;
            } else {
                if (zzShiftGameplay1 != null) {
                    hasHorizonFlag = infosFlagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay1, Int) != 0;
                } else {
                    if (zzShiftMeta1 != null) {
                        hasHorizonFlag = infosFlagsProps2.metaFlags & 1 << cast(zzShiftMeta1, Int) != 0;
                    } else {
                        hasHorizonFlag = n2 == null || infosFlagsProps2.visualFlags & 1 << cast(n2, Int) != 0;
                    }
                }
            }
        }
        this.hasHorizonFlag = hasHorizonFlag;
        this.initColorGrids();
    }

    public function initWaterMarkers(): Void {
        var waterMarkers: Array<{ var cy: Int; var left: Int; var right: Int; }> = ([] : Array<{ var cy: Int; var left: Int; var right: Int; }>);
        for (r in this.level.map.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "ReflectWater") {
                    waterMarkers.push({ left: r.x + m.cx, right: r.x + m.cx + m.width, cy: r.y + m.cy });
                }
            }
        }
        this.waterMarkers = waterMarkers;
        (cast this.waterMarkers : Array<{ var cy: Int; var left: Int; var right: Int; }>).sort((m1, m2) -> m1.right - m2.right);
        var i: Int = 1;
        while (i < this.waterMarkers.length) {
            var cur: { var cy: Int; var left: Int; var right: Int; };
            cur = this.waterMarkers[i];
            var prev: { var cy: Int; var left: Int; var right: Int; };
            prev = this.waterMarkers[i - 1];
            if (cur.cy == prev.cy && cur.left == prev.right - 1) {
                cur.left = prev.left;
                this.waterMarkers.remove(prev);
            } else {
                i++;
            }
        }
        if (this.level.map.id == "Swamp") {
            for (i in 0...this.waterMarkers.length) {
                if (i > 0) {
                    var waterMarker: { var cy: Int; var left: Int; var right: Int; };
                    waterMarker = this.waterMarkers[i];
                    waterMarker.left += 27;
                }
                var waterMarker2: { var cy: Int; var left: Int; var right: Int; };
                waterMarker2 = this.waterMarkers[i];
                waterMarker2.right -= 32;
            }
        }
        if (this.waterMarkers.length > 0) {
            var waterMarker3: { var cy: Int; var left: Int; var right: Int; } = this.waterMarkers[0];
            waterMarker3.left = this.level.map.id == "Swamp" ? this.waterMarkers[0].left + 51 : 0;
            var waterMarker4: { var cy: Int; var left: Int; var right: Int; } = this.waterMarkers[this.waterMarkers.length - 1];
            waterMarker4.right = this.level.map.id == "Swamp" ? this.waterMarkers[this.waterMarkers.length - 1].right - 9 : this.level.map.wid + 1;
        }
    }

    public function computeHorizon(): Void {
        this.horizonY = this.level.map.hei + 1;
        var zzShiftGen: Null<Int> = null;
        var zzShiftLoot: Null<Int> = null;
        var zzShiftGameplay: Null<Int> = null;
        var zzShiftMeta: Null<Int> = null;
        var n: Null<Int> = 2;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.level.map.infos.flagsProps;
        var hasFlag: Bool;
        if (zzShiftGen != null) {
            hasFlag = infosFlagsProps.genFlags & 1 << cast(zzShiftGen, Int) != 0;
        } else {
            if (zzShiftLoot != null) {
                hasFlag = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot, Int) != 0;
            } else {
                if (zzShiftGameplay != null) {
                    hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay, Int) != 0;
                } else {
                    if (zzShiftMeta != null) {
                        hasFlag = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta, Int) != 0;
                    } else {
                        hasFlag = n == null || infosFlagsProps.visualFlags & 1 << cast(n, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag) {
            var mapId: String = this.level.map.id;
            switch (mapId) {
                case "Greenhouse":
                    var entranceRooms: Array<Room> = [];
                    for (room in (cast this.level.map.rooms : Array<Room>)) {
                        if (room.name == "start") {
                            entranceRooms.push(room);
                        }
                    }
                    if (entranceRooms.length > 0) {
                        var entranceRoom: Room = entranceRooms[0];
                        var entrance: Marker = entranceRoom.getMarker("SpecialEquipment", null);
                        this.horizonY = this.level.map.getGroundY(entranceRoom.x + entrance.cx, entranceRoom.y + entrance.cy) + 1;
                    } else {
                        this.horizonY = 0;
                    }
                case "Shipwreck":
                    this.horizonY = Math.floor(this.level.map.hei * cast(this.level.map.infos.props.horizon, Float));
                default:
                    this.horizonY = 0;
            }
        }
    }

    public function initColorGrids(): Void {
        var mapWid: Int = this.level.map.wid;
        var currentColorGrid: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (mapWid > 0) {
            currentColorGrid[mapWid - 1] = cast null;
        }
        this.currentColorGrid = currentColorGrid;
        for (x in 0...this.level.map.wid) {
            var mapHei: Int = this.level.map.hei;
            var list: Array<Int> = ([] : Array<Int>);
            if (mapHei > 0) {
                list[mapHei - 1] = cast(null, Int);
            }
            this.currentColorGrid[x] = list;
        }
        var mapWid3: Int = this.level.map.wid;
        var currentAltColorGrid: Array<Array<{ var alpha: Float; var color: Int; }>> = ([] : Array<Array<{ var alpha: Float; var color: Int; }>>);
        if (mapWid3 > 0) {
            currentAltColorGrid[mapWid3 - 1] = cast null;
        }
        this.currentAltColorGrid = currentAltColorGrid;
        for (x in 0...this.level.map.wid) {
            var mapHei2: Int = this.level.map.hei;
            var list2: Array<{ var alpha: Float; var color: Int; }> = ([] : Array<{ var alpha: Float; var color: Int; }>);
            if (mapHei2 > 0) {
                list2[mapHei2 - 1] = cast null;
            }
            this.currentAltColorGrid[x] = list2;
        }
    }

    public function getColorGrid(refreshLocaly: Bool = false): Array<Array<Int>> {
        this.initWaterMarkers();
        this.computeHorizon();
        if (refreshLocaly) {
            var n: Int = this.level.game.hero.cx - 20;
            var mapWid: Int = this.level.map.wid;
            var mapWid3: Int;
            mapWid3 = (n < 0 ? 0 : (mapWid < n ? mapWid : n));
            var n2: Int = this.level.game.hero.cx + 20;
            var mapWid2: Int = this.level.map.wid;
            for (x in mapWid3...(n2 < 0 ? 0 : (mapWid2 < n2 ? mapWid2 : n2))) {
                var levelGame: pr.Game;
                levelGame = this.level.game;
                var hero2: en.Hero;
                hero2 = levelGame.hero;
                var n3: Int;
                n3 = levelGame.hero.cy - 20;
                var mapHei: Int;
                mapHei = this.level.map.hei;
                var mapHei3: Int;
                mapHei3 = (n3 < 0 ? 0 : (mapHei < n3 ? mapHei : n3));
                var levelGame2: pr.Game;
                levelGame2 = this.level.game;
                var hero3: en.Hero;
                hero3 = levelGame2.hero;
                var n4: Int;
                n4 = levelGame2.hero.cy + 20;
                var mapHei2: Int;
                mapHei2 = this.level.map.hei;
                for (y in mapHei3...(n4 < 0 ? 0 : (mapHei2 < n4 ? mapHei2 : n4))) {
                    var currentColorGrid: Array<Int>;
                    currentColorGrid = this.currentColorGrid[x];
                    currentColorGrid[y] = this.getColorFor(x, y);
                }
            }
        } else {
            for (x in 0...this.level.map.wid) {
                for (y in 0...this.level.map.hei) {
                    var currentColorGrid2: Array<Int>;
                    currentColorGrid2 = this.currentColorGrid[x];
                    currentColorGrid2[y] = this.getColorFor(x, y);
                }
            }
        }
        return this.currentColorGrid;
    }

    public function getAltColorGrid(refreshLocaly: Bool = false): Array<Array<{ var alpha: Float; var color: Int; }>> {
        this.initWaterMarkers();
        this.computeHorizon();
        if (refreshLocaly) {
            inline function bound(v: Int, max: Int): Int {
                return v < 0 ? 0 : (max < v ? max : v);
            }
            for (x in bound(this.level.game.hero.cx - 20, this.level.map.wid)...bound(this.level.game.hero.cx + 20, this.level.map.wid)) {
                for (y in bound(this.level.game.hero.cy - 20, this.level.map.hei)...bound(this.level.game.hero.cy + 20, this.level.map.hei)) {
                    this.currentAltColorGrid[x][y] = this.getAltColorFor(x, y);
                }
            }
        } else {
            for (x in 0...this.level.map.wid) {
                for (y in 0...this.level.map.hei) {
                    this.currentAltColorGrid[x][y] = this.getAltColorFor(x, y);
                }
            }
        }
        return cast this.currentAltColorGrid;
    }

    public function getColorFor(x: Int, y: Int): Int {
        var levelMap: LevelMap = this.level.map;
        var flag: Bool;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            var spotK: Int = 24;
            var cellIdx: Int = x + y * levelMap.wid;
            var flag2: Bool;
            if (cellIdx >= levelMap.fastSpots.length) {
                flag2 = false;
            } else {
                var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        var value = flag ? levelMap.collisions[x + y * levelMap.wid] & 289 == 1 || levelMap.collisions[x + y * levelMap.wid] & 512 != 0 : true;
        var flag3: Bool;
        if (value) {
            var levelMap2: LevelMap = this.level.map;
            if (x >= 0 && x < levelMap2.wid && y >= 0 && y < levelMap2.hei && levelMap2.collisions[x + y * levelMap2.wid] & 512 != 0) {
                var levelMap3: LevelMap = this.level.map;
                var spotK2: Int = 24;
                var cellIdx: Int = x + y * levelMap3.wid;
                var flag4: Bool;
                if (cellIdx >= levelMap3.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot2: SpotFlags = levelMap3.fastSpots[cellIdx];
                    if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag4 = true; } else { flag4 = false; }
                }
                flag3 = !flag4;
            } else {
                flag3 = false;
            }
        } else {
            flag3 = true;
        }
        if (flag3) {
            var c = 5271796;
            var room = this.level.map.getRoomAt(x, y);
            var levelMap6: LevelMap = this.level.map;
            if ((((x >= 0 && x < levelMap6.wid && y >= 0 && y < levelMap6.hei ? levelMap6.decoGrid[x + y * levelMap6.wid] : 0)) : Int) & 8 != 0) {
                c = 2769573;
                if (room != null) {
                    var roomRType: String = room.rType;
                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    switch (roomRType) {
                        case "Boss":
                            c = 9043968;
                        case "Collector":
                            c = 6949817;
                        case "BankEntrance", "CursedTreasure", "MultiTreasure", "Treasure":
                            var n3: Null<Int> = 0;
                            var zzShiftLoot0: Null<Int> = null;
                            var zzShiftGameplay0: Null<Int> = null;
                            var zzShiftMeta0: Null<Int> = null;
                            var zzShiftVisual0: Null<Int> = null;
                            infosFlagsProps = this.level.map.infos.flagsProps;
                            var hasFlag: Bool;
                            if (n3 != null) {
                                hasFlag = infosFlagsProps.genFlags & 1 << cast(n3, Int) != 0;
                            } else {
                                if (zzShiftLoot0 != null) {
                                    hasFlag = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot0, Int) != 0;
                                } else {
                                    if (zzShiftGameplay0 != null) {
                                        hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay0, Int) != 0;
                                    } else {
                                        if (zzShiftMeta0 != null) {
                                            hasFlag = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta0, Int) != 0;
                                        } else {
                                            hasFlag = zzShiftVisual0 != null ? infosFlagsProps.visualFlags & 1 << cast(zzShiftVisual0, Int) != 0 : true;
                                        }
                                    }
                                }
                            }
                            if (!hasFlag || room.x != x && room.x + room.wid != x && room.y != y && room.y + room.hei != y) {
                                c = 12747777;
                            }
                        case "Lore":
                            var n4: Null<Int> = 0;
                            var zzShiftLoot1: Null<Int> = null;
                            var zzShiftGameplay1: Null<Int> = null;
                            var zzShiftMeta1: Null<Int> = null;
                            var zzShiftVisual1: Null<Int> = null;
                            infosFlagsProps2 = this.level.map.infos.flagsProps;
                            var hasFlag2: Bool;
                            if (n4 != null) {
                                hasFlag2 = infosFlagsProps2.genFlags & 1 << cast(n4, Int) != 0;
                            } else {
                                if (zzShiftLoot1 != null) {
                                    hasFlag2 = infosFlagsProps2.lootFlags & 1 << cast(zzShiftLoot1, Int) != 0;
                                } else {
                                    if (zzShiftGameplay1 != null) {
                                        hasFlag2 = infosFlagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay1, Int) != 0;
                                    } else {
                                        if (zzShiftMeta1 != null) {
                                            hasFlag2 = infosFlagsProps2.metaFlags & 1 << cast(zzShiftMeta1, Int) != 0;
                                        } else {
                                            hasFlag2 = zzShiftVisual1 != null ? infosFlagsProps2.visualFlags & 1 << cast(zzShiftVisual1, Int) != 0 : true;
                                        }
                                    }
                                }
                            }
                            if (!hasFlag2 || room.x != x && room.x + room.wid != x && room.y != y && room.y + room.hei != y) {
                                c = 6983133;
                            }
                        case "Shop", "ShopMimic":
                            c = 10168423;
                    }
                }
                if (this.level.map.hasMarker("EliteShrine", x, y)) {
                    c = 12924470;
                }
            } else {
                if (this.hasReflectFlag && this.waterMarkers.length > 0) {
                    var i = 0;
                    while (i < this.waterMarkers.length && this.waterMarkers[i].right < x) i++;
                    if (i < this.waterMarkers.length && x >= this.waterMarkers[i].left) {
                        var m = this.waterMarkers[i];
                        if (y >= m.cy) {
                            c = 876918;
                        } else {
                            if (y == m.cy - 1 || (this.level.map.id == "Bridge" || this.level.map.id == "StiltVillage") && y == m.cy - 2) {
                                c = 16769505;
                            }
                        }
                    } else {
                        return -1;
                    }
                } else {
                    if (this.hasHorizonFlag) {
                        if (y == this.horizonY) {
                            c = 16769505;
                        } else {
                            if (this.horizonY < y && this.level.map.getRoomAt(x, y) == null) {
                                return -1;
                            }
                        }
                    }
                }
            }
            if (c == 5271796 && room != null && (room.rType == "Shop" || room.rType == "ShopMimic")) {
                c = 10168423;
            }
            return c;
        }
        var levelMap7: LevelMap = this.level.map;
        var flag7: Bool;
        if (x >= 0 && x < levelMap7.wid && y >= 0 && y < levelMap7.hei) {
            if (levelMap7.collisions[x + y * levelMap7.wid] & 8 != 0) {
                var rpBelow = y + 1;
                if ((((x >= 0 && x < levelMap7.wid && rpBelow >= 0 && rpBelow < levelMap7.hei ? levelMap7.collisions[x + (rpBelow) * levelMap7.wid] & 1 != 0 : true)) : Bool)) {
                    var rpAbove = y - 1;
                    flag7 = x >= 0 && x < levelMap7.wid && rpAbove >= 0 && rpAbove < levelMap7.hei && levelMap7.collisions[x + rpAbove * levelMap7.wid] & 512 != 0;
                } else {
                    flag7 = true;
                }
            } else {
                flag7 = false;
            }
        } else {
            flag7 = false;
        }
        var flag8: Bool;
        if (flag7) {
            var levelMap8: LevelMap = this.level.map;
            var spotK3: Int = 24;
            var cellIdx: Int = x + y * levelMap8.wid;
            var flag9: Bool;
            if (cellIdx >= levelMap8.fastSpots.length) {
                flag9 = false;
            } else {
                var fastSpot3: SpotFlags = levelMap8.fastSpots[cellIdx];
                if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag9 = true; } else { flag9 = false; }
            }
            flag8 = !flag9;
        } else {
            flag8 = false;
        }
        if (flag8) {
            return 9279725;
        }
        var flag10: Bool;
        if (this.level.map.id == "Tumulus") {
            var levelMap9: LevelMap = this.level.map;
            var spotK4: Int = 24;
            var cellIdx: Int = x + y * levelMap9.wid;
            if (cellIdx >= levelMap9.fastSpots.length) {
                flag10 = false;
            } else {
                var fastSpot4: SpotFlags = levelMap9.fastSpots[cellIdx];
                if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag10 = true; } else { flag10 = false; }
            }
        } else {
            flag10 = false;
        }
        if (flag10) {
            return 5271796;
        }
        var levelMap10: LevelMap = this.level.map;
        var n7: Int = x + 1;
        var flag11: Bool;
        if (n7 >= 0 && n7 < levelMap10.wid && y >= 0 && y < levelMap10.hei) {
            var spotK5: Int = 24;
            var cellIdx: Int = n7 + y * levelMap10.wid;
            var flag12: Bool;
            if (cellIdx >= levelMap10.fastSpots.length) {
                flag12 = false;
            } else {
                var fastSpot5: SpotFlags = levelMap10.fastSpots[cellIdx];
                if (fastSpot5 != null && (spotK5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK5 != 0) { flag12 = true; } else { flag12 = false; }
            }
            flag11 = !flag12;
        } else {
            flag11 = false;
        }
        var flag13: Bool;
        if (flag11) {
            if (levelMap10.collisions[n7 + y * levelMap10.wid] & 289 != 1) {
                flag13 = levelMap10.collisions[n7 + y * levelMap10.wid] & 512 != 0;
            } else {
                flag13 = true;
            }
        } else {
            flag13 = true;
        }
        var flag14: Bool;
        if (flag13) {
            var levelMap4: LevelMap = this.level.map;
            var n9: Int = y + 1;
            var flag15: Bool;
            if (x >= 0 && x < levelMap4.wid && n9 >= 0 && n9 < levelMap4.hei) {
                var spotK6: Int = 24;
                var cellIdx: Int = x + n9 * levelMap4.wid;
                var flag16: Bool;
                if (cellIdx >= levelMap4.fastSpots.length) {
                    flag16 = false;
                } else {
                    var fastSpot6: SpotFlags = levelMap4.fastSpots[cellIdx];
                    if (fastSpot6 != null && (spotK6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK6 != 0) { flag16 = true; } else { flag16 = false; }
                }
                flag15 = !flag16;
            } else {
                flag15 = false;
            }
            flag14 = !(((flag15 ? levelMap4.collisions[x + n9 * levelMap4.wid] & 289 == 1 || levelMap4.collisions[x + n9 * levelMap4.wid] & 512 != 0 : true)) : Bool);
        } else {
            flag14 = true;
        }
        var flag17: Bool;
        if (!flag14) {
            var levelMap11: LevelMap = this.level.map;
            var n11: Int = x - 1;
            var flag18: Bool;
            if (n11 >= 0 && n11 < levelMap11.wid && y >= 0 && y < levelMap11.hei) {
                var spotK7: Int = 24;
                var cellIdx: Int = n11 + y * levelMap11.wid;
                var flag19: Bool;
                if (cellIdx >= levelMap11.fastSpots.length) {
                    flag19 = false;
                } else {
                    var fastSpot7: SpotFlags = levelMap11.fastSpots[cellIdx];
                    if (fastSpot7 != null && (spotK7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK7 != 0) { flag19 = true; } else { flag19 = false; }
                }
                flag18 = !flag19;
            } else {
                flag18 = false;
            }
            flag17 = !(((flag18 ? levelMap11.collisions[n11 + y * levelMap11.wid] & 289 == 1 || levelMap11.collisions[n11 + y * levelMap11.wid] & 512 != 0 : true)) : Bool);
        } else {
            flag17 = true;
        }
        var flag20: Bool;
        if (!flag17) {
            var levelMap12: LevelMap = this.level.map;
            var n13: Int = y - 1;
            var flag21: Bool;
            if (x >= 0 && x < levelMap12.wid && n13 >= 0 && n13 < levelMap12.hei) {
                var spotK8: Int = 24;
                var cellIdx: Int = x + n13 * levelMap12.wid;
                var flag22: Bool;
                if (cellIdx >= levelMap12.fastSpots.length) {
                    flag22 = false;
                } else {
                    var fastSpot8: SpotFlags = levelMap12.fastSpots[cellIdx];
                    if (fastSpot8 != null && (spotK8 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK8 != 0) { flag22 = true; } else { flag22 = false; }
                }
                flag21 = !flag22;
            } else {
                flag21 = false;
            }
            flag20 = !(((flag21 ? levelMap12.collisions[x + n13 * levelMap12.wid] & 289 == 1 || levelMap12.collisions[x + n13 * levelMap12.wid] & 512 != 0 : true)) : Bool);
        } else {
            flag20 = true;
        }
        var flag23: Bool;
        if (!flag20) {
            var levelMap13: LevelMap = this.level.map;
            var n15: Int = x + 1;
            var n16: Int = y + 1;
            var flag24: Bool;
            if (n15 >= 0 && n15 < levelMap13.wid && n16 >= 0 && n16 < levelMap13.hei) {
                var spotK9: Int = 24;
                var cellIdx: Int = n15 + n16 * levelMap13.wid;
                var flag25: Bool;
                if (cellIdx >= levelMap13.fastSpots.length) {
                    flag25 = false;
                } else {
                    var fastSpot9: SpotFlags = levelMap13.fastSpots[cellIdx];
                    if (fastSpot9 != null && (spotK9 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << spotK9 != 0) { flag25 = true; } else { flag25 = false; }
                }
                flag24 = !flag25;
            } else {
                flag24 = false;
            }
            flag23 = !(((flag24 ? levelMap13.collisions[n15 + n16 * levelMap13.wid] & 289 == 1 || levelMap13.collisions[n15 + n16 * levelMap13.wid] & 512 != 0 : true)) : Bool);
        } else {
            flag23 = true;
        }
        var flag26: Bool;
        if (!flag23) {
            var levelMap14: LevelMap = this.level.map;
            var n18: Int = x - 1;
            var n19: Int = y - 1;
            var flag27: Bool;
            if (n18 >= 0 && n18 < levelMap14.wid && n19 >= 0 && n19 < levelMap14.hei) {
                var spotK10: Int = 24;
                var cellIdx: Int = n18 + n19 * levelMap14.wid;
                var flag28: Bool;
                if (cellIdx >= levelMap14.fastSpots.length) {
                    flag28 = false;
                } else {
                    var fastSpot10: SpotFlags = levelMap14.fastSpots[cellIdx];
                    if (fastSpot10 != null && (spotK10 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << spotK10 != 0) { flag28 = true; } else { flag28 = false; }
                }
                flag27 = !flag28;
            } else {
                flag27 = false;
            }
            flag26 = !(((flag27 ? levelMap14.collisions[n18 + n19 * levelMap14.wid] & 289 == 1 || levelMap14.collisions[n18 + n19 * levelMap14.wid] & 512 != 0 : true)) : Bool);
        } else {
            flag26 = true;
        }
        var flag29: Bool;
        if (!flag26) {
            var levelMap15: LevelMap = this.level.map;
            var n21: Int = x + 1;
            var n22: Int = y - 1;
            var flag30: Bool;
            if (n21 >= 0 && n21 < levelMap15.wid && n22 >= 0 && n22 < levelMap15.hei) {
                var spotK11: Int = 24;
                var cellIdx: Int = n21 + n22 * levelMap15.wid;
                var flag31: Bool;
                if (cellIdx >= levelMap15.fastSpots.length) {
                    flag31 = false;
                } else {
                    var fastSpot11: SpotFlags = levelMap15.fastSpots[cellIdx];
                    if (fastSpot11 != null && (spotK11 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << spotK11 != 0) { flag31 = true; } else { flag31 = false; }
                }
                flag30 = !flag31;
            } else {
                flag30 = false;
            }
            flag29 = !(((flag30 ? levelMap15.collisions[n21 + n22 * levelMap15.wid] & 289 == 1 || levelMap15.collisions[n21 + n22 * levelMap15.wid] & 512 != 0 : true)) : Bool);
        } else {
            flag29 = true;
        }
        var flag32: Bool;
        if (!flag29) {
            var levelMap16: LevelMap = this.level.map;
            var n24: Int = x - 1;
            var n25: Int = y + 1;
            var flag33: Bool;
            if (n24 >= 0 && n24 < levelMap16.wid && n25 >= 0 && n25 < levelMap16.hei) {
                var spotK12: Int = 24;
                var cellIdx: Int = n24 + n25 * levelMap16.wid;
                var flag34: Bool;
                if (cellIdx >= levelMap16.fastSpots.length) {
                    flag34 = false;
                } else {
                    var fastSpot12: SpotFlags = levelMap16.fastSpots[cellIdx];
                    if (fastSpot12 != null && (spotK12 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << spotK12 != 0) { flag34 = true; } else { flag34 = false; }
                }
                flag33 = !flag34;
            } else {
                flag33 = false;
            }
            flag32 = !(((flag33 ? levelMap16.collisions[n24 + n25 * levelMap16.wid] & 289 == 1 || levelMap16.collisions[n24 + n25 * levelMap16.wid] & 512 != 0 : true)) : Bool);
        } else {
            flag32 = true;
        }
        if (flag32) {
            var c = 16769505;
            if (this.waterMarkers.length > 1) {
                var i = 0;
                while (i < this.waterMarkers.length && this.waterMarkers[i].right < x) i++;
                if (i < this.waterMarkers.length) {
                    if (y >= this.waterMarkers[i].cy - 1) {
                        if (this.level.map.getRoomAt(x, y) == null) {
                            return -1;
                        }
                        var levelMap17: LevelMap = this.level.map;
                        var flag35: Bool;
                        var rpNextY = y + 1;
                        if (x >= 0 && x < levelMap17.wid && rpNextY >= 0 && rpNextY < levelMap17.hei && levelMap17.collisions[x + (rpNextY) * levelMap17.wid] & 32 != 0) {
                            var levelMap5: LevelMap = this.level.map;
                            var n27: Int = y - 1;
                            var flag36: Bool;
                            if (x >= 0 && x < levelMap5.wid && n27 >= 0 && n27 < levelMap5.hei) {
                                var spotK13: Int = 24;
                                var cellIdx: Int = x + n27 * levelMap5.wid;
                                var flag37: Bool;
                                if (cellIdx >= levelMap5.fastSpots.length) {
                                    flag37 = false;
                                } else {
                                    var fastSpot13: SpotFlags = levelMap5.fastSpots[cellIdx];
                                    if (fastSpot13 != null && (spotK13 > 31 ? fastSpot13.high : fastSpot13.low) & 1 << spotK13 != 0) { flag37 = true; } else { flag37 = false; }
                                }
                                flag36 = !flag37;
                            } else {
                                flag36 = false;
                            }
                            flag35 = (((flag36 ? levelMap5.collisions[x + n27 * levelMap5.wid] & 289 == 1 || levelMap5.collisions[x + n27 * levelMap5.wid] & 512 != 0 : true)) : Bool);
                        } else {
                            flag35 = false;
                        }
                        var flag38: Bool;
                        if (flag35) {
                            var levelMap18: LevelMap = this.level.map;
                            var n29: Int = x - 1;
                            var n30: Int = y - 1;
                            var flag39: Bool;
                            if (n29 >= 0 && n29 < levelMap18.wid && n30 >= 0 && n30 < levelMap18.hei) {
                                var spotK14: Int = 24;
                                var cellIdx: Int = n29 + n30 * levelMap18.wid;
                                var flag40: Bool;
                                if (cellIdx >= levelMap18.fastSpots.length) {
                                    flag40 = false;
                                } else {
                                    var fastSpot14: SpotFlags = levelMap18.fastSpots[cellIdx];
                                    if (fastSpot14 != null && (spotK14 > 31 ? fastSpot14.high : fastSpot14.low) & 1 << spotK14 != 0) { flag40 = true; } else { flag40 = false; }
                                }
                                flag39 = !flag40;
                            } else {
                                flag39 = false;
                            }
                            flag38 = (((flag39 ? levelMap18.collisions[n29 + n30 * levelMap18.wid] & 289 == 1 || levelMap18.collisions[n29 + n30 * levelMap18.wid] & 512 != 0 : true)) : Bool);
                        } else {
                            flag38 = false;
                        }
                        var flag41: Bool;
                        if (flag38) {
                            var levelMap19: LevelMap = this.level.map;
                            var n32: Int = x + 1;
                            var n33: Int = y - 1;
                            var flag42: Bool;
                            if (n32 >= 0 && n32 < levelMap19.wid && n33 >= 0 && n33 < levelMap19.hei) {
                                var spotK15: Int = 24;
                                var cellIdx: Int = n32 + n33 * levelMap19.wid;
                                var flag43: Bool;
                                if (cellIdx >= levelMap19.fastSpots.length) {
                                    flag43 = false;
                                } else {
                                    var fastSpot15: SpotFlags = levelMap19.fastSpots[cellIdx];
                                    if (fastSpot15 != null && (spotK15 > 31 ? fastSpot15.high : fastSpot15.low) & 1 << spotK15 != 0) { flag43 = true; } else { flag43 = false; }
                                }
                                flag42 = !flag43;
                            } else {
                                flag42 = false;
                            }
                            flag41 = (((flag42 ? levelMap19.collisions[n32 + n33 * levelMap19.wid] & 289 == 1 || levelMap19.collisions[n32 + n33 * levelMap19.wid] & 512 != 0 : true)) : Bool);
                        } else {
                            flag41 = false;
                        }
                        if (flag41) {
                            return -1;
                        }
                    }
                }
            }
            if (this.level.map.id == "Swamp" && this.waterMarkers.length > 0) {
                var firstZone: { var cy: Int; var left: Int; var right: Int; };
                firstZone = this.waterMarkers[0];
                var lastZone: { var cy: Int; var left: Int; var right: Int; };
                lastZone = this.waterMarkers[this.waterMarkers.length - 1];
                var room = this.level.map.getRoomAt(x, y);
                if (lastZone.right + 8 < x && y >= lastZone.cy - 1 || room != null && room.rTemplate == "SwToUpCorridor0" && x < firstZone.left - 10 && y >= firstZone.cy - 1) {
                    return -1;
                }
            }
            return c;
        }
        return -1;
    }

    public function getAltColorFor(x: Int, y: Int): { var alpha: Float; var color: Int; } {
        var levelMap: LevelMap = this.level.map;
        var flag: Bool;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            var cellIdx: Int = x + y * levelMap.wid;
            var flag2: Bool;
            if (cellIdx >= levelMap.fastSpots.length) {
                flag2 = false;
            } else {
                var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
                var spotK16: Int = 24;
                if (fastSpot != null && (spotK16 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK16 != 0) { flag2 = true; } else { flag2 = false; }
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        var flag3: Bool;
        if (flag) {
            if (levelMap.collisions[x + y * levelMap.wid] & 289 != 1) {
                flag3 = levelMap.collisions[x + y * levelMap.wid] & 512 != 0;
            } else {
                flag3 = true;
            }
        } else {
            flag3 = true;
        }
        if (!flag3) {
            var c: Int = 5271796;
            var levelMap2: LevelMap = this.level.map;
            var decoGrid: Int;
            if (x >= 0 && x < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                decoGrid = levelMap2.decoGrid[x + y * levelMap2.wid];
            } else {
                decoGrid = 0;
            }
            var room: Room;
            if (decoGrid & 8 != 0) {
                c = 2769573;
                room = this.level.map.getRoomAt(x, y);
                if (room != null && room.rType == "Boss") {
                    c = 9043968;
                }
            } else {
                var n2: Null<Int> = 0;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.level.map.infos.flagsProps;
                var zzShiftGen: Null<Int> = null;
                var zzShiftLoot: Null<Int> = null;
                var zzShiftGameplay: Null<Int> = null;
                var zzShiftMeta: Null<Int> = null;
                var hasFlag: Bool;
                if (zzShiftGen != null) {
                    hasFlag = infosFlagsProps.genFlags & 1 << cast(zzShiftGen, Int) != 0;
                } else {
                    if (zzShiftLoot != null) {
                        hasFlag = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot, Int) != 0;
                    } else {
                        if (zzShiftGameplay != null) {
                            hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay, Int) != 0;
                        } else {
                            if (zzShiftMeta != null) {
                                hasFlag = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta, Int) != 0;
                            } else {
                                hasFlag = n2 == null || infosFlagsProps.visualFlags & 1 << cast(n2, Int) != 0;
                            }
                        }
                    }
                }
                if (hasFlag && this.waterMarkers.length > 0) {
                    if (this.waterMarkers.length > 1) {
                        var i: Int = 0;
                        while (true) {
                            var waterMarkers: Array<{ var cy: Int; var left: Int; var right: Int; }>;
                            waterMarkers = cast this.waterMarkers;
                            if (i >= this.waterMarkers.length) {
                                break;
                            }
                            if (this.waterMarkers[i].right >= x) {
                                break;
                            }
                            i++;
                        }
                        if (i < this.waterMarkers.length) {
                            if (y >= this.waterMarkers[i].cy - 1) {
                                if (this.level.map.getRoomAt(x, y) == null) {
                                    return null;
                                }
                                var levelMap4: LevelMap = this.level.map;
                                var flag5: Bool;
                                if (x >= 0 && x < levelMap4.wid && y + 1 >= 0 && y + 1 < levelMap4.hei && levelMap4.collisions[x + (y + 1) * levelMap4.wid] & 32 != 0) {
                                    var levelMap3: LevelMap = this.level.map;
                                    var n3: Int = y - 1;
                                    var flag6: Bool;
                                    if (x >= 0 && x < levelMap3.wid && y - 1 >= 0 && y - 1 < levelMap3.hei) {
                                        var cellIdx: Int = x + n3 * levelMap3.wid;
                                        var flag7: Bool;
                                        if (cellIdx >= levelMap3.fastSpots.length) {
                                            flag7 = false;
                                        } else {
                                            var fastSpot2: SpotFlags = levelMap3.fastSpots[cellIdx];
                                            var spotK17: Int = 24;
                                            if (fastSpot2 != null && (spotK17 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK17 != 0) { flag7 = true; } else { flag7 = false; }
                                        }
                                        flag6 = !flag7;
                                    } else {
                                        flag6 = false;
                                    }
                                    flag5 = !flag6 || levelMap3.collisions[x + n3 * levelMap3.wid] & 289 == 1 || levelMap3.collisions[x + n3 * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag5 = false;
                                }
                                var flag8: Bool;
                                if (flag5) {
                                    var levelMap5: LevelMap = this.level.map;
                                    var n5: Int = x - 1;
                                    var n6: Int = y - 1;
                                    var flag9: Bool;
                                    if (n5 >= 0 && n5 < levelMap5.wid && y - 1 >= 0 && y - 1 < levelMap5.hei) {
                                        var cellIdx: Int = n5 + n6 * levelMap5.wid;
                                        var flag10: Bool;
                                        if (cellIdx >= levelMap5.fastSpots.length) {
                                            flag10 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap5.fastSpots[cellIdx];
                                            var spotK18: Int = 24;
                                            if (fastSpot3 != null && (spotK18 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK18 != 0) { flag10 = true; } else { flag10 = false; }
                                        }
                                        flag9 = !flag10;
                                    } else {
                                        flag9 = false;
                                    }
                                    flag8 = !flag9 || levelMap5.collisions[n5 + n6 * levelMap5.wid] & 289 == 1 || levelMap5.collisions[n5 + n6 * levelMap5.wid] & 512 != 0;
                                } else {
                                    flag8 = false;
                                }
                                var flag11: Bool;
                                if (flag8) {
                                    var levelMap6: LevelMap = this.level.map;
                                    var n8: Int = x + 1;
                                    var n9: Int = y - 1;
                                    var flag12: Bool;
                                    if (n8 >= 0 && n8 < levelMap6.wid && y - 1 >= 0 && y - 1 < levelMap6.hei) {
                                        var cellIdx: Int = n8 + n9 * levelMap6.wid;
                                        var flag13: Bool;
                                        if (cellIdx >= levelMap6.fastSpots.length) {
                                            flag13 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap6.fastSpots[cellIdx];
                                            var spotK19: Int = 24;
                                            if (fastSpot4 != null && (spotK19 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK19 != 0) { flag13 = true; } else { flag13 = false; }
                                        }
                                        flag12 = !flag13;
                                    } else {
                                        flag12 = false;
                                    }
                                    flag11 = !flag12 || levelMap6.collisions[n8 + n9 * levelMap6.wid] & 289 == 1 || levelMap6.collisions[n8 + n9 * levelMap6.wid] & 512 != 0;
                                } else {
                                    flag11 = false;
                                }
                                if (flag11) {
                                    return null;
                                }
                            }
                        }
                    }
                    if (this.level.map.id == "Swamp") {
                        var firstZone: { var cy: Int; var left: Int; var right: Int; };
                        firstZone = this.waterMarkers[0];
                        var lastZone: { var cy: Int; var left: Int; var right: Int; };
                        lastZone = this.waterMarkers[this.waterMarkers.length - 1];
                        room = this.level.map.getRoomAt(x, y);
                        if (lastZone.right + 8 < x && y >= lastZone.cy - 1 || room != null && room.rTemplate == "SwToUpCorridor0" && x < firstZone.left - 10 && y >= firstZone.cy - 1) {
                            return null;
                        }
                    }
                }
            }
            return { color: c, alpha: 0.1 };
        }
        var levelMap7: LevelMap = this.level.map;
        var flag14: Bool;
        if (x >= 0 && x < levelMap7.wid && y >= 0 && y < levelMap7.hei) {
            if (levelMap7.collisions[x + y * levelMap7.wid] & 8 != 0) {
                if (levelMap7.hasColl(x, y + 1)) {
                    flag14 = x >= 0 && x < levelMap7.wid && y - 1 >= 0 && y - 1 < levelMap7.hei && levelMap7.collisions[x + (y - 1) * levelMap7.wid] & 512 != 0;
                } else {
                    flag14 = true;
                }
            } else {
                flag14 = false;
            }
        } else {
            flag14 = false;
        }
        var flag15: Bool;
        if (flag14) {
            var levelMap8: LevelMap = this.level.map;
            var cellIdx: Int = x + y * levelMap8.wid;
            var flag16: Bool;
            if (cellIdx >= levelMap8.fastSpots.length) {
                flag16 = false;
            } else {
                var fastSpot5: SpotFlags = levelMap8.fastSpots[cellIdx];
                var spotK20: Int = 24;
                if (fastSpot5 != null && (spotK20 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << spotK20 != 0) { flag16 = true; } else { flag16 = false; }
            }
            flag15 = !flag16;
        } else {
            flag15 = false;
        }
        if (flag15) {
            return { color: 9279725, alpha: 0.25 };
        }
        var flag17: Bool;
        if (this.level.map.id == "Tumulus") {
            var levelMap9: LevelMap = this.level.map;
            var cellIdx: Int = x + y * levelMap9.wid;
            if (cellIdx >= levelMap9.fastSpots.length) {
                flag17 = false;
            } else {
                var fastSpot6: SpotFlags = levelMap9.fastSpots[cellIdx];
                var spotK21: Int = 24;
                if (fastSpot6 != null && (spotK21 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << spotK21 != 0) { flag17 = true; } else { flag17 = false; }
            }
        } else {
            flag17 = false;
        }
        if (flag17) {
            return { color: 5271796, alpha: 0.1 };
        }
        var levelMap10: LevelMap = this.level.map;
        var n13: Int = x + 1;
        var flag18: Bool;
        if (x + 1 >= 0 && x + 1 < levelMap10.wid && y >= 0 && y < levelMap10.hei) {
            var cellIdx: Int = n13 + y * levelMap10.wid;
            var flag19: Bool;
            if (cellIdx >= levelMap10.fastSpots.length) {
                flag19 = false;
            } else {
                var fastSpot7: SpotFlags = levelMap10.fastSpots[cellIdx];
                var spotK22: Int = 24;
                if (fastSpot7 != null && (spotK22 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << spotK22 != 0) { flag19 = true; } else { flag19 = false; }
            }
            flag18 = !flag19;
        } else {
            flag18 = false;
        }
        var flag20: Bool;
        if (flag18) {
            flag20 = levelMap10.collisions[n13 + y * levelMap10.wid] & 289 == 1 || levelMap10.collisions[n13 + y * levelMap10.wid] & 512 != 0;
        } else {
            flag20 = true;
        }
        var flag21: Bool;
        if (flag20) {
            var levelMap11: LevelMap = this.level.map;
            var n15: Int = y + 1;
            var flag22: Bool;
            if (x >= 0 && x < levelMap11.wid && y + 1 >= 0 && y + 1 < levelMap11.hei) {
                var cellIdx: Int = x + n15 * levelMap11.wid;
                var flag23: Bool;
                if (cellIdx >= levelMap11.fastSpots.length) {
                    flag23 = false;
                } else {
                    var fastSpot8: SpotFlags = levelMap11.fastSpots[cellIdx];
                    var spotK23: Int = 24;
                    if (fastSpot8 != null && (spotK23 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << spotK23 != 0) { flag23 = true; } else { flag23 = false; }
                }
                flag22 = !flag23;
            } else {
                flag22 = false;
            }
            var flag24: Bool;
            if (flag22) {
                flag24 = levelMap11.collisions[x + n15 * levelMap11.wid] & 289 == 1 || levelMap11.collisions[x + n15 * levelMap11.wid] & 512 != 0;
            } else {
                flag24 = true;
            }
            flag21 = !flag24;
        } else {
            flag21 = true;
        }
        var flag25: Bool;
        if (!flag21) {
            var levelMap12: LevelMap = this.level.map;
            var n17: Int = x - 1;
            var flag26: Bool;
            if (x - 1 >= 0 && x - 1 < levelMap12.wid && y >= 0 && y < levelMap12.hei) {
                var cellIdx: Int = n17 + y * levelMap12.wid;
                var flag27: Bool;
                if (cellIdx >= levelMap12.fastSpots.length) {
                    flag27 = false;
                } else {
                    var fastSpot9: SpotFlags = levelMap12.fastSpots[cellIdx];
                    var spotK24: Int = 24;
                    if (fastSpot9 != null && (spotK24 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << spotK24 != 0) { flag27 = true; } else { flag27 = false; }
                }
                flag26 = !flag27;
            } else {
                flag26 = false;
            }
            var flag28: Bool;
            if (flag26) {
                flag28 = levelMap12.collisions[n17 + y * levelMap12.wid] & 289 == 1 || levelMap12.collisions[n17 + y * levelMap12.wid] & 512 != 0;
            } else {
                flag28 = true;
            }
            flag25 = !flag28;
        } else {
            flag25 = true;
        }
        var flag29: Bool;
        if (!flag25) {
            var levelMap13: LevelMap = this.level.map;
            var n19: Int = y - 1;
            var flag30: Bool;
            if (x >= 0 && x < levelMap13.wid && y - 1 >= 0 && y - 1 < levelMap13.hei) {
                var cellIdx: Int = x + n19 * levelMap13.wid;
                var flag31: Bool;
                if (cellIdx >= levelMap13.fastSpots.length) {
                    flag31 = false;
                } else {
                    var fastSpot10: SpotFlags = levelMap13.fastSpots[cellIdx];
                    var spotK25: Int = 24;
                    if (fastSpot10 != null && (spotK25 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << spotK25 != 0) { flag31 = true; } else { flag31 = false; }
                }
                flag30 = !flag31;
            } else {
                flag30 = false;
            }
            var flag32: Bool;
            if (flag30) {
                flag32 = levelMap13.collisions[x + n19 * levelMap13.wid] & 289 == 1 || levelMap13.collisions[x + n19 * levelMap13.wid] & 512 != 0;
            } else {
                flag32 = true;
            }
            flag29 = !flag32;
        } else {
            flag29 = true;
        }
        var flag33: Bool;
        if (!flag29) {
            var levelMap14: LevelMap = this.level.map;
            var n21: Int = x + 1;
            var n22: Int = y + 1;
            var flag34: Bool;
            if (n21 >= 0 && n21 < levelMap14.wid && y + 1 >= 0 && y + 1 < levelMap14.hei) {
                var cellIdx: Int = n21 + n22 * levelMap14.wid;
                var flag35: Bool;
                if (cellIdx >= levelMap14.fastSpots.length) {
                    flag35 = false;
                } else {
                    var fastSpot11: SpotFlags = levelMap14.fastSpots[cellIdx];
                    var spotK26: Int = 24;
                    if (fastSpot11 != null && (spotK26 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << spotK26 != 0) { flag35 = true; } else { flag35 = false; }
                }
                flag34 = !flag35;
            } else {
                flag34 = false;
            }
            var flag36: Bool;
            if (flag34) {
                flag36 = levelMap14.collisions[n21 + n22 * levelMap14.wid] & 289 == 1 || levelMap14.collisions[n21 + n22 * levelMap14.wid] & 512 != 0;
            } else {
                flag36 = true;
            }
            flag33 = !flag36;
        } else {
            flag33 = true;
        }
        var flag37: Bool;
        if (!flag33) {
            var levelMap15: LevelMap = this.level.map;
            var n24: Int = x - 1;
            var n25: Int = y - 1;
            var flag38: Bool;
            if (n24 >= 0 && n24 < levelMap15.wid && y - 1 >= 0 && y - 1 < levelMap15.hei) {
                var cellIdx: Int = n24 + n25 * levelMap15.wid;
                var flag39: Bool;
                if (cellIdx >= levelMap15.fastSpots.length) {
                    flag39 = false;
                } else {
                    var fastSpot12: SpotFlags = levelMap15.fastSpots[cellIdx];
                    var spotK27: Int = 24;
                    if (fastSpot12 != null && (spotK27 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << spotK27 != 0) { flag39 = true; } else { flag39 = false; }
                }
                flag38 = !flag39;
            } else {
                flag38 = false;
            }
            var flag40: Bool;
            if (flag38) {
                flag40 = levelMap15.collisions[n24 + n25 * levelMap15.wid] & 289 == 1 || levelMap15.collisions[n24 + n25 * levelMap15.wid] & 512 != 0;
            } else {
                flag40 = true;
            }
            flag37 = !flag40;
        } else {
            flag37 = true;
        }
        var flag41: Bool;
        if (!flag37) {
            var levelMap16: LevelMap = this.level.map;
            var n27: Int = x + 1;
            var n28: Int = y - 1;
            var flag42: Bool;
            if (n27 >= 0 && n27 < levelMap16.wid && y - 1 >= 0 && y - 1 < levelMap16.hei) {
                var cellIdx: Int = n27 + n28 * levelMap16.wid;
                var flag43: Bool;
                if (cellIdx >= levelMap16.fastSpots.length) {
                    flag43 = false;
                } else {
                    var fastSpot13: SpotFlags = levelMap16.fastSpots[cellIdx];
                    var spotK28: Int = 24;
                    if (fastSpot13 != null && (spotK28 > 31 ? fastSpot13.high : fastSpot13.low) & 1 << spotK28 != 0) { flag43 = true; } else { flag43 = false; }
                }
                flag42 = !flag43;
            } else {
                flag42 = false;
            }
            var flag44: Bool;
            if (flag42) {
                flag44 = levelMap16.collisions[n27 + n28 * levelMap16.wid] & 289 == 1 || levelMap16.collisions[n27 + n28 * levelMap16.wid] & 512 != 0;
            } else {
                flag44 = true;
            }
            flag41 = !flag44;
        } else {
            flag41 = true;
        }
        var flag45: Bool;
        if (!flag41) {
            var levelMap17: LevelMap = this.level.map;
            var n30: Int = x - 1;
            var n31: Int = y + 1;
            var flag46: Bool;
            if (n30 >= 0 && n30 < levelMap17.wid && y + 1 >= 0 && y + 1 < levelMap17.hei) {
                var cellIdx: Int = n30 + n31 * levelMap17.wid;
                var flag47: Bool;
                if (cellIdx >= levelMap17.fastSpots.length) {
                    flag47 = false;
                } else {
                    var fastSpot14: SpotFlags = levelMap17.fastSpots[cellIdx];
                    var spotK29: Int = 24;
                    if (fastSpot14 != null && (spotK29 > 31 ? fastSpot14.high : fastSpot14.low) & 1 << spotK29 != 0) { flag47 = true; } else { flag47 = false; }
                }
                flag46 = !flag47;
            } else {
                flag46 = false;
            }
            var flag48: Bool;
            if (flag46) {
                flag48 = levelMap17.collisions[n30 + n31 * levelMap17.wid] & 289 == 1 || levelMap17.collisions[n30 + n31 * levelMap17.wid] & 512 != 0;
            } else {
                flag48 = true;
            }
            flag45 = !flag48;
        } else {
            flag45 = true;
        }
        if (flag45) {
            return { color: 16769505, alpha: cast 1 };
        }
        return null;
    }
}
