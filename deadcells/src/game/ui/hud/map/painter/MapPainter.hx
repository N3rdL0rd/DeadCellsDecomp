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
    public var currentAltColorGrid: Array<Dynamic>;

    public function new(level_: pr.Level) {
        this.hasHorizonFlag = false;
        this.hasReflectFlag = false;
        this.level = level_;
        var var10: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.level.map.infos.flagsProps;
        var zzShiftGen0: Null<Int> = null;
        var zzShiftLoot0: Null<Int> = null;
        var zzShiftGameplay0: Null<Int> = null;
        var zzShiftMeta0: Null<Int> = null;
        var var27: Bool;
        if (zzShiftGen0 != null) {
            var27 = infosFlagsProps.genFlags & 1 << cast(zzShiftGen0, Int) != 0;
        } else {
            if (zzShiftLoot0 != null) {
                var27 = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot0, Int) != 0;
            } else {
                if (zzShiftGameplay0 != null) {
                    var27 = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay0, Int) != 0;
                } else {
                    if (zzShiftMeta0 != null) {
                        var27 = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta0, Int) != 0;
                    } else {
                        var27 = var10 == null || infosFlagsProps.visualFlags & 1 << cast(var10, Int) != 0;
                    }
                }
            }
        }
        this.hasReflectFlag = var27;
        var var21: Null<Int> = 2;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.level.map.infos.flagsProps;
        var zzShiftGen1: Null<Int> = null;
        var zzShiftLoot1: Null<Int> = null;
        var zzShiftGameplay1: Null<Int> = null;
        var zzShiftMeta1: Null<Int> = null;
        var var62: Bool;
        if (zzShiftGen1 != null) {
            var62 = infosFlagsProps2.genFlags & 1 << cast(zzShiftGen1, Int) != 0;
        } else {
            if (zzShiftLoot1 != null) {
                var62 = infosFlagsProps2.lootFlags & 1 << cast(zzShiftLoot1, Int) != 0;
            } else {
                if (zzShiftGameplay1 != null) {
                    var62 = infosFlagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay1, Int) != 0;
                } else {
                    if (zzShiftMeta1 != null) {
                        var62 = infosFlagsProps2.metaFlags & 1 << cast(zzShiftMeta1, Int) != 0;
                    } else {
                        var62 = var21 == null || infosFlagsProps2.visualFlags & 1 << cast(var21, Int) != 0;
                    }
                }
            }
        }
        this.hasHorizonFlag = var62;
        this.initColorGrids();
    }

    public function initWaterMarkers(): Void {
        var var1: Array<{ var cy: Int; var left: Int; var right: Int; }> = ([] : Array<{ var cy: Int; var left: Int; var right: Int; }>);
        for (r in this.level.map.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "ReflectWater") {
                    var1.push({ left: r.x + m.cx, right: r.x + m.cx + m.width, cy: r.y + m.cy });
                }
            }
        }
        this.waterMarkers = var1;
        var waterMarkers2: Array<{ var cy: Int; var left: Int; var right: Int; }> = cast this.waterMarkers;
        var var20: ((Dynamic, Dynamic) -> Int);
        if (((m1, m2) -> m1.right - m2.right) == null) {
            var20 = null;
        } else {
            var20 = (m1, m2) -> m1.right - m2.right;
        }
        waterMarkers2.sort(var20);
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
            var waterMarkersLength: Int = this.waterMarkers.length;
            for (i in 0...waterMarkersLength) {
                if (i > 0) {
                    var var73: { var cy: Int; var left: Int; var right: Int; };
                    var73 = this.waterMarkers[i];
                    var73.left += 27;
                }
                var var80: { var cy: Int; var left: Int; var right: Int; };
                var80 = this.waterMarkers[i];
                var80.right -= 32;
            }
        }
        if (this.waterMarkers.length > 0) {
            var var92: { var cy: Int; var left: Int; var right: Int; } = this.waterMarkers[0];
            var var106: Int;
            if (this.level.map.id == "Swamp") {
                var106 = this.waterMarkers[0].left + 51;
            } else {
                var106 = 0;
            }
            var92.left = var106;
            var var113: { var cy: Int; var left: Int; var right: Int; } = this.waterMarkers[this.waterMarkers.length - 1];
            var var131: Int;
            if (this.level.map.id == "Swamp") {
                var131 = this.waterMarkers[this.waterMarkers.length - 1].right - 9;
            } else {
                var131 = this.level.map.wid + 1;
            }
            var113.right = var131;
        }
    }

    public function computeHorizon(): Void {
        this.horizonY = this.level.map.hei + 1;
        var var10: Null<Int> = 2;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.level.map.infos.flagsProps;
        var zzShiftGen2: Null<Int> = null;
        var zzShiftLoot2: Null<Int> = null;
        var zzShiftGameplay2: Null<Int> = null;
        var zzShiftMeta2: Null<Int> = null;
        var var13: Bool;
        if (zzShiftGen2 != null) {
            var13 = infosFlagsProps.genFlags & 1 << cast(zzShiftGen2, Int) != 0;
        } else {
            if (zzShiftLoot2 != null) {
                var13 = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot2, Int) != 0;
            } else {
                if (zzShiftGameplay2 != null) {
                    var13 = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay2, Int) != 0;
                } else {
                    if (zzShiftMeta2 != null) {
                        var13 = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta2, Int) != 0;
                    } else {
                        var13 = var10 == null || infosFlagsProps.visualFlags & 1 << cast(var10, Int) != 0;
                    }
                }
            }
        }
        if (var13) {
            var mapId: String = this.level.map.id;
            var entranceRooms: Array<Room>;
            var var78: Int;
            var mapRooms: Array<Room>;
            switch (mapId) {
                case "Greenhouse":
                    entranceRooms = ([] : Array<Room>);
                    var78 = 0;
                    mapRooms = cast this.level.map.rooms;
                    while (true) {
                        if (var78 >= mapRooms.length) {
                            break;
                        }
                        var var22: Room;
                        var22 = mapRooms[var78];
                        var78++;
                        if (var22.name == "start") {
                            entranceRooms.push(var22);
                        }
                    }
                    if (entranceRooms.length > 0) {
                        var entranceRoom: Room;
                        entranceRoom = entranceRooms[0];
                        var entrance: Marker;
                        entrance = entranceRoom.getMarker("SpecialEquipment", null);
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
        var var5: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (mapWid > 0) {
            var5[mapWid - 1] = cast null;
        }
        this.currentColorGrid = var5;
        var mapWid2: Int = this.level.map.wid;
        for (x in 0...mapWid2) {
            var mapHei: Int;
            mapHei = this.level.map.hei;
            var var34: Array<Int>;
            var34 = ([] : Array<Int>);
            if (mapHei > 0) {
                var34[mapHei - 1] = cast(null, Int);
            }
            this.currentColorGrid[x] = var34;
        }
        var mapWid3: Int = this.level.map.wid;
        var var50: Array<Array<Dynamic>> = [];
        if (mapWid3 > 0) {
            var50[mapWid3 - 1] = cast null;
        }
        this.currentAltColorGrid = var50;
        var mapWid4: Int = this.level.map.wid;
        for (x in 0...mapWid4) {
            var mapHei2: Int;
            mapHei2 = this.level.map.hei;
            var var19: Array<{ var alpha: Float; var color: Int; }>;
            var19 = ([] : Array<{ var alpha: Float; var color: Int; }>);
            if (mapHei2 > 0) {
                var19[mapHei2 - 1] = null;
            }
            this.currentAltColorGrid[x] = var19;
        }
    }

    public function getColorGrid(refreshLocaly: Bool = false): Array<Array<Int>> {
        this.initWaterMarkers();
        this.computeHorizon();
        if (refreshLocaly) {
            var var29: Int = this.level.game.hero.cx - 20;
            var mapWid: Int = this.level.map.wid;
            var var10: Int;
            if (var29 < 0) {
                var10 = 0;
            } else {
                if (mapWid < var29) {
                    var10 = mapWid;
                } else {
                    var10 = var29;
                }
            }
            var var36: Int = this.level.game.hero.cx + 20;
            var mapWid2: Int = this.level.map.wid;
            var var13: Int;
            if (var36 < 0) {
                var13 = 0;
            } else {
                if (mapWid2 < var36) {
                    var13 = mapWid2;
                } else {
                    var13 = var36;
                }
            }
            for (x in var10...var13) {
                var levelGame: pr.Game;
                levelGame = this.level.game;
                var hero2: en.Hero;
                hero2 = levelGame.hero;
                var var43: Int;
                var43 = levelGame.hero.cy - 20;
                var mapHei: Int;
                mapHei = this.level.map.hei;
                var var17: Int;
                if (var43 < 0) {
                    var17 = 0;
                } else {
                    if (mapHei < var43) {
                        var17 = mapHei;
                    } else {
                        var17 = var43;
                    }
                }
                var levelGame2: pr.Game;
                levelGame2 = this.level.game;
                var hero3: en.Hero;
                hero3 = levelGame2.hero;
                var var51: Int;
                var51 = levelGame2.hero.cy + 20;
                var mapHei2: Int;
                mapHei2 = this.level.map.hei;
                var var20: Int;
                if (var51 < 0) {
                    var20 = 0;
                } else {
                    if (mapHei2 < var51) {
                        var20 = mapHei2;
                    } else {
                        var20 = var51;
                    }
                }
                for (y in var17...var20) {
                    var var24: Array<Int>;
                    var24 = this.currentColorGrid[x];
                    var24[y] = this.getColorFor(x, y);
                }
            }
        } else {
            var mapWid3: Int = this.level.map.wid;
            for (x in 0...mapWid3) {
                var mapHei3: Int;
                mapHei3 = this.level.map.hei;
                for (y in 0...mapHei3) {
                    var var68: Array<Int>;
                    var68 = this.currentColorGrid[x];
                    var68[y] = this.getColorFor(x, y);
                }
            }
        }
        return this.currentColorGrid;
    }

    public function getAltColorGrid(refreshLocaly: Bool = false): Array<Dynamic> {
        this.initWaterMarkers();
        this.computeHorizon();
        if (refreshLocaly) {
            var var27: Int = this.level.game.hero.cx - 20;
            var mapWid: Int = this.level.map.wid;
            var var10: Int;
            if (var27 < 0) {
                var10 = 0;
            } else {
                if (mapWid < var27) {
                    var10 = mapWid;
                } else {
                    var10 = var27;
                }
            }
            var var34: Int = this.level.game.hero.cx + 20;
            var mapWid2: Int = this.level.map.wid;
            var var13: Int;
            if (var34 < 0) {
                var13 = 0;
            } else {
                if (mapWid2 < var34) {
                    var13 = mapWid2;
                } else {
                    var13 = var34;
                }
            }
            for (x in var10...var13) {
                var levelGame: pr.Game;
                levelGame = this.level.game;
                var hero2: en.Hero;
                hero2 = levelGame.hero;
                var var41: Int;
                var41 = levelGame.hero.cy - 20;
                var mapHei: Int;
                mapHei = this.level.map.hei;
                var var17: Int;
                if (var41 < 0) {
                    var17 = 0;
                } else {
                    if (mapHei < var41) {
                        var17 = mapHei;
                    } else {
                        var17 = var41;
                    }
                }
                var levelGame2: pr.Game;
                levelGame2 = this.level.game;
                var hero3: en.Hero;
                hero3 = levelGame2.hero;
                var var49: Int;
                var49 = levelGame2.hero.cy + 20;
                var mapHei2: Int;
                mapHei2 = this.level.map.hei;
                var var20: Int;
                if (var49 < 0) {
                    var20 = 0;
                } else {
                    if (mapHei2 < var49) {
                        var20 = mapHei2;
                    } else {
                        var20 = var49;
                    }
                }
                for (y in var17...var20) {
                    var var53: Array<Dynamic>;
                    var53 = this.currentAltColorGrid[x];
                    var altColorFor: { var alpha: Float; var color: Int; };
                    altColorFor = this.getAltColorFor(x, y);
                    var53[y] = altColorFor;
                }
            }
        } else {
            var mapWid3: Int = this.level.map.wid;
            for (x in 0...mapWid3) {
                var mapHei3: Int;
                mapHei3 = this.level.map.hei;
                for (y in 0...mapHei3) {
                    var var66: Array<Dynamic>;
                    var66 = this.currentAltColorGrid[x];
                    var altColorFor2: { var alpha: Float; var color: Int; };
                    altColorFor2 = this.getAltColorFor(x, y);
                    var66[y] = altColorFor2;
                }
            }
        }
        return this.currentAltColorGrid;
    }

    public function getColorFor(x: Int, y: Int): Int {
        var levelMap: LevelMap = this.level.map;
        var var71: Bool;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            var var61: Int = x + y * levelMap.wid;
            var var12: Bool;
            if (var61 >= levelMap.fastSpots.length) {
                var12 = false;
            } else {
                var var13: SpotFlags;
                var13 = levelMap.fastSpots[var61];
                if (var13 != null) {
                    var var66: Int;
                    if (31 < 24) {
                        var66 = var13.high;
                    } else {
                        var66 = var13.low;
                    }
                    var12 = var66 & 1 << 24 != 0;
                } else {
                    var12 = false;
                }
            }
            var71 = !var12;
        } else {
            var71 = false;
        }
        var var94: Bool;
        if (var71) {
            if (levelMap.collisions[x + y * levelMap.wid] & 289 != 1) {
                var94 = levelMap.collisions[x + y * levelMap.wid] & 512 != 0;
            } else {
                var94 = true;
            }
        } else {
            var94 = true;
        }
        var var131: Bool;
        if (var94) {
            var levelMap2: LevelMap = this.level.map;
            if (x >= 0 && x < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                if (levelMap2.collisions[x + y * levelMap2.wid] & 512 != 0) {
                    var levelMap3: LevelMap;
                    levelMap3 = this.level.map;
                    var var116: Int;
                    var116 = x + y * levelMap3.wid;
                    var var119: Bool;
                    if (var116 >= levelMap3.fastSpots.length) {
                        var119 = false;
                    } else {
                        var var122: SpotFlags;
                        var122 = levelMap3.fastSpots[var116];
                        if (var122 != null) {
                            var var126: Int;
                            if (31 < 24) {
                                var126 = var122.high;
                            } else {
                                var126 = var122.low;
                            }
                            var119 = var126 & 1 << 24 != 0;
                        } else {
                            var119 = false;
                        }
                    }
                    var131 = !var119;
                } else {
                    var131 = false;
                }
            } else {
                var131 = false;
            }
        } else {
            var131 = true;
        }
        var c: Int;
        var room: Room;
        var i: Int;
        if (var131) {
            c = 5271796;
            room = this.level.map.getRoomAt(x, y);
            var levelMap6: LevelMap = this.level.map;
            var var147: Int;
            if (x >= 0 && x < levelMap6.wid && y >= 0 && y < levelMap6.hei) {
                var147 = levelMap6.decoGrid[x + y * levelMap6.wid];
            } else {
                var147 = 0;
            }
            if (var147 & 8 != 0) {
                c = 2769573;
                if (room != null) {
                    var roomRType: String;
                    roomRType = room.rType;
                    var var27: Null<Int>;
                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    var var219: Bool;
                    var var254: Null<Int>;
                    var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                    var var269: Bool;
                    switch (roomRType) {
                        case "Boss":
                            c = 9043968;
                        case "Collector":
                            c = 6949817;
                        case "BankEntrance", "CursedTreasure", "MultiTreasure", "Treasure":
                            var27 = 0;
                            infosFlagsProps = this.level.map.infos.flagsProps;
                            if (var27 != null) {
                                var219 = infosFlagsProps.genFlags & 1 << cast(var27, Int) != 0;
                            } else {
                                var zzShiftLoot0: Null<Int> = null;
                                var zzShiftGameplay0: Null<Int> = null;
                                var zzShiftMeta0: Null<Int> = null;
                                var zzShiftVisual0: Null<Int> = null;
                                if (zzShiftLoot0 != null) {
                                    var219 = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot0, Int) != 0;
                                } else {
                                    if (zzShiftGameplay0 != null) {
                                        var219 = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay0, Int) != 0;
                                    } else {
                                        if (zzShiftMeta0 != null) {
                                            var219 = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta0, Int) != 0;
                                        } else {
                                            var219 = zzShiftVisual0 == null || infosFlagsProps.visualFlags & 1 << cast(zzShiftVisual0, Int) != 0;
                                        }
                                    }
                                }
                            }
                            if (!var219 || room.x != x && room.x + room.wid != x && room.y != y && room.y + room.hei != y) {
                                c = 12747777;
                            }
                        case "Lore":
                            var254 = 0;
                            infosFlagsProps2 = this.level.map.infos.flagsProps;
                            if (var254 != null) {
                                var269 = infosFlagsProps2.genFlags & 1 << cast(var254, Int) != 0;
                            } else {
                                var zzShiftLoot1: Null<Int> = null;
                                var zzShiftGameplay1: Null<Int> = null;
                                var zzShiftMeta1: Null<Int> = null;
                                var zzShiftVisual1: Null<Int> = null;
                                if (zzShiftLoot1 != null) {
                                    var269 = infosFlagsProps2.lootFlags & 1 << cast(zzShiftLoot1, Int) != 0;
                                } else {
                                    if (zzShiftGameplay1 != null) {
                                        var269 = infosFlagsProps2.gameplayFlags & 1 << cast(zzShiftGameplay1, Int) != 0;
                                    } else {
                                        if (zzShiftMeta1 != null) {
                                            var269 = infosFlagsProps2.metaFlags & 1 << cast(zzShiftMeta1, Int) != 0;
                                        } else {
                                            var269 = zzShiftVisual1 == null || infosFlagsProps2.visualFlags & 1 << cast(zzShiftVisual1, Int) != 0;
                                        }
                                    }
                                }
                            }
                            if (!var269 || room.x != x && room.x + room.wid != x && room.y != y && room.y + room.hei != y) {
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
                    i = 0;
                    while (true) {
                        var waterMarkers2: Array<{ var cy: Int; var left: Int; var right: Int; }>;
                        waterMarkers2 = cast this.waterMarkers;
                        if (i >= this.waterMarkers.length) {
                            break;
                        }
                        if (this.waterMarkers[i].right >= x) {
                            break;
                        }
                        i++;
                    }
                    if (i < this.waterMarkers.length) {
                        var m: { var cy: Int; var left: Int; var right: Int; };
                        if (x >= this.waterMarkers[i].left) {
                            m = this.waterMarkers[i];
                        } else {
                            return -1;
                        }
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
        var var416: Bool;
        if (x >= 0 && x < levelMap7.wid && y >= 0 && y < levelMap7.hei) {
            if (levelMap7.collisions[x + y * levelMap7.wid] & 8 != 0) {
                var var397: Bool;
                if (x >= 0 && x < levelMap7.wid && y + 1 >= 0 && y + 1 < levelMap7.hei) {
                    var397 = levelMap7.collisions[x + (y + 1) * levelMap7.wid] & 1 != 0;
                } else {
                    var397 = true;
                }
                if (var397) {
                    var416 = x >= 0 && x < levelMap7.wid && y - 1 >= 0 && y - 1 < levelMap7.hei && levelMap7.collisions[x + (y - 1) * levelMap7.wid] & 512 != 0;
                } else {
                    var416 = true;
                }
            } else {
                var416 = false;
            }
        } else {
            var416 = false;
        }
        var var436: Bool;
        if (var416) {
            var levelMap8: LevelMap = this.level.map;
            var var422: Int = x + y * levelMap8.wid;
            var var37: Bool;
            if (var422 >= levelMap8.fastSpots.length) {
                var37 = false;
            } else {
                var var427: SpotFlags;
                var427 = levelMap8.fastSpots[var422];
                if (var427 != null) {
                    var var431: Int;
                    if (31 < 24) {
                        var431 = var427.high;
                    } else {
                        var431 = var427.low;
                    }
                    var37 = var431 & 1 << 24 != 0;
                } else {
                    var37 = false;
                }
            }
            var436 = !var37;
        } else {
            var436 = false;
        }
        if (var436) {
            return 9279725;
        }
        var var451: Bool;
        if (this.level.map.id == "Tumulus") {
            var levelMap9: LevelMap = this.level.map;
            var var448: Int = x + y * levelMap9.wid;
            if (var448 >= levelMap9.fastSpots.length) {
                var451 = false;
            } else {
                var var454: SpotFlags;
                var454 = levelMap9.fastSpots[var448];
                if (var454 != null) {
                    var var458: Int;
                    if (31 < 24) {
                        var458 = var454.high;
                    } else {
                        var458 = var454.low;
                    }
                    var451 = var458 & 1 << 24 != 0;
                } else {
                    var451 = false;
                }
            }
        } else {
            var451 = false;
        }
        if (var451) {
            return 5271796;
        }
        var levelMap10: LevelMap = this.level.map;
        var var467: Int = x + 1;
        var var489: Bool;
        if (x + 1 >= 0 && x + 1 < levelMap10.wid && y >= 0 && y < levelMap10.hei) {
            var var475: Int = var467 + y * levelMap10.wid;
            var var39: Bool;
            if (var475 >= levelMap10.fastSpots.length) {
                var39 = false;
            } else {
                var var480: SpotFlags;
                var480 = levelMap10.fastSpots[var475];
                if (var480 != null) {
                    var var484: Int;
                    if (31 < 24) {
                        var484 = var480.high;
                    } else {
                        var484 = var480.low;
                    }
                    var39 = var484 & 1 << 24 != 0;
                } else {
                    var39 = false;
                }
            }
            var489 = !var39;
        } else {
            var489 = false;
        }
        var var515: Bool;
        if (var489) {
            if (levelMap10.collisions[var467 + y * levelMap10.wid] & 289 != 1) {
                var515 = levelMap10.collisions[var467 + y * levelMap10.wid] & 512 != 0;
            } else {
                var515 = true;
            }
        } else {
            var515 = true;
        }
        var var568: Bool;
        if (var515) {
            var levelMap4: LevelMap = this.level.map;
            var var518: Int = y + 1;
            var var540: Bool;
            if (x >= 0 && x < levelMap4.wid && y + 1 >= 0 && y + 1 < levelMap4.hei) {
                var var525: Int;
                var525 = x + var518 * levelMap4.wid;
                var var528: Bool;
                if (var525 >= levelMap4.fastSpots.length) {
                    var528 = false;
                } else {
                    var var531: SpotFlags;
                    var531 = levelMap4.fastSpots[var525];
                    if (var531 != null) {
                        var var535: Int;
                        if (31 < 24) {
                            var535 = var531.high;
                        } else {
                            var535 = var531.low;
                        }
                        var528 = var535 & 1 << 24 != 0;
                    } else {
                        var528 = false;
                    }
                }
                var540 = !var528;
            } else {
                var540 = false;
            }
            var var566: Bool;
            if (var540) {
                var566 = levelMap4.collisions[x + var518 * levelMap4.wid] & 289 == 1 || levelMap4.collisions[x + var518 * levelMap4.wid] & 512 != 0;
            } else {
                var566 = true;
            }
            var568 = !var566;
        } else {
            var568 = true;
        }
        var var624: Bool;
        if (!var568) {
            var levelMap11: LevelMap = this.level.map;
            var var573: Int = x - 1;
            var var596: Bool;
            if (x - 1 >= 0 && x - 1 < levelMap11.wid && y >= 0 && y < levelMap11.hei) {
                var var581: Int;
                var581 = var573 + y * levelMap11.wid;
                var var584: Bool;
                if (var581 >= levelMap11.fastSpots.length) {
                    var584 = false;
                } else {
                    var var587: SpotFlags;
                    var587 = levelMap11.fastSpots[var581];
                    if (var587 != null) {
                        var var591: Int;
                        if (31 < 24) {
                            var591 = var587.high;
                        } else {
                            var591 = var587.low;
                        }
                        var584 = var591 & 1 << 24 != 0;
                    } else {
                        var584 = false;
                    }
                }
                var596 = !var584;
            } else {
                var596 = false;
            }
            var var622: Bool;
            if (var596) {
                var622 = levelMap11.collisions[var573 + y * levelMap11.wid] & 289 == 1 || levelMap11.collisions[var573 + y * levelMap11.wid] & 512 != 0;
            } else {
                var622 = true;
            }
            var624 = !var622;
        } else {
            var624 = true;
        }
        var var680: Bool;
        if (!var624) {
            var levelMap12: LevelMap = this.level.map;
            var var629: Int = y - 1;
            var var652: Bool;
            if (x >= 0 && x < levelMap12.wid && y - 1 >= 0 && y - 1 < levelMap12.hei) {
                var var637: Int;
                var637 = x + var629 * levelMap12.wid;
                var var640: Bool;
                if (var637 >= levelMap12.fastSpots.length) {
                    var640 = false;
                } else {
                    var var643: SpotFlags;
                    var643 = levelMap12.fastSpots[var637];
                    if (var643 != null) {
                        var var647: Int;
                        if (31 < 24) {
                            var647 = var643.high;
                        } else {
                            var647 = var643.low;
                        }
                        var640 = var647 & 1 << 24 != 0;
                    } else {
                        var640 = false;
                    }
                }
                var652 = !var640;
            } else {
                var652 = false;
            }
            var var678: Bool;
            if (var652) {
                var678 = levelMap12.collisions[x + var629 * levelMap12.wid] & 289 == 1 || levelMap12.collisions[x + var629 * levelMap12.wid] & 512 != 0;
            } else {
                var678 = true;
            }
            var680 = !var678;
        } else {
            var680 = true;
        }
        var var737: Bool;
        if (!var680) {
            var levelMap13: LevelMap = this.level.map;
            var var685: Int = x + 1;
            var var687: Int = y + 1;
            var var709: Bool;
            if (var685 >= 0 && var685 < levelMap13.wid && y + 1 >= 0 && y + 1 < levelMap13.hei) {
                var var694: Int;
                var694 = var685 + var687 * levelMap13.wid;
                var var697: Bool;
                if (var694 >= levelMap13.fastSpots.length) {
                    var697 = false;
                } else {
                    var var700: SpotFlags;
                    var700 = levelMap13.fastSpots[var694];
                    if (var700 != null) {
                        var var704: Int;
                        if (31 < 24) {
                            var704 = var700.high;
                        } else {
                            var704 = var700.low;
                        }
                        var697 = var704 & 1 << 24 != 0;
                    } else {
                        var697 = false;
                    }
                }
                var709 = !var697;
            } else {
                var709 = false;
            }
            var var735: Bool;
            if (var709) {
                var735 = levelMap13.collisions[var685 + var687 * levelMap13.wid] & 289 == 1 || levelMap13.collisions[var685 + var687 * levelMap13.wid] & 512 != 0;
            } else {
                var735 = true;
            }
            var737 = !var735;
        } else {
            var737 = true;
        }
        var var795: Bool;
        if (!var737) {
            var levelMap14: LevelMap = this.level.map;
            var var742: Int = x - 1;
            var var744: Int = y - 1;
            var var767: Bool;
            if (var742 >= 0 && var742 < levelMap14.wid && y - 1 >= 0 && y - 1 < levelMap14.hei) {
                var var752: Int;
                var752 = var742 + var744 * levelMap14.wid;
                var var755: Bool;
                if (var752 >= levelMap14.fastSpots.length) {
                    var755 = false;
                } else {
                    var var758: SpotFlags;
                    var758 = levelMap14.fastSpots[var752];
                    if (var758 != null) {
                        var var762: Int;
                        if (31 < 24) {
                            var762 = var758.high;
                        } else {
                            var762 = var758.low;
                        }
                        var755 = var762 & 1 << 24 != 0;
                    } else {
                        var755 = false;
                    }
                }
                var767 = !var755;
            } else {
                var767 = false;
            }
            var var793: Bool;
            if (var767) {
                var793 = levelMap14.collisions[var742 + var744 * levelMap14.wid] & 289 == 1 || levelMap14.collisions[var742 + var744 * levelMap14.wid] & 512 != 0;
            } else {
                var793 = true;
            }
            var795 = !var793;
        } else {
            var795 = true;
        }
        var var853: Bool;
        if (!var795) {
            var levelMap15: LevelMap = this.level.map;
            var var800: Int = x + 1;
            var var802: Int = y - 1;
            var var825: Bool;
            if (var800 >= 0 && var800 < levelMap15.wid && y - 1 >= 0 && y - 1 < levelMap15.hei) {
                var var810: Int;
                var810 = var800 + var802 * levelMap15.wid;
                var var813: Bool;
                if (var810 >= levelMap15.fastSpots.length) {
                    var813 = false;
                } else {
                    var var816: SpotFlags;
                    var816 = levelMap15.fastSpots[var810];
                    if (var816 != null) {
                        var var820: Int;
                        if (31 < 24) {
                            var820 = var816.high;
                        } else {
                            var820 = var816.low;
                        }
                        var813 = var820 & 1 << 24 != 0;
                    } else {
                        var813 = false;
                    }
                }
                var825 = !var813;
            } else {
                var825 = false;
            }
            var var851: Bool;
            if (var825) {
                var851 = levelMap15.collisions[var800 + var802 * levelMap15.wid] & 289 == 1 || levelMap15.collisions[var800 + var802 * levelMap15.wid] & 512 != 0;
            } else {
                var851 = true;
            }
            var853 = !var851;
        } else {
            var853 = true;
        }
        var var911: Bool;
        if (!var853) {
            var levelMap16: LevelMap = this.level.map;
            var var858: Int = x - 1;
            var var860: Int = y + 1;
            var var883: Bool;
            if (var858 >= 0 && var858 < levelMap16.wid && y + 1 >= 0 && y + 1 < levelMap16.hei) {
                var var868: Int;
                var868 = var858 + var860 * levelMap16.wid;
                var var871: Bool;
                if (var868 >= levelMap16.fastSpots.length) {
                    var871 = false;
                } else {
                    var var874: SpotFlags;
                    var874 = levelMap16.fastSpots[var868];
                    if (var874 != null) {
                        var var878: Int;
                        if (31 < 24) {
                            var878 = var874.high;
                        } else {
                            var878 = var874.low;
                        }
                        var871 = var878 & 1 << 24 != 0;
                    } else {
                        var871 = false;
                    }
                }
                var883 = !var871;
            } else {
                var883 = false;
            }
            var var909: Bool;
            if (var883) {
                var909 = levelMap16.collisions[var858 + var860 * levelMap16.wid] & 289 == 1 || levelMap16.collisions[var858 + var860 * levelMap16.wid] & 512 != 0;
            } else {
                var909 = true;
            }
            var911 = !var909;
        } else {
            var911 = true;
        }
        if (var911) {
            c = 16769505;
            if (this.waterMarkers.length > 1) {
                i = 0;
                while (true) {
                    var waterMarkers3: Array<{ var cy: Int; var left: Int; var right: Int; }>;
                    waterMarkers3 = cast this.waterMarkers;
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
                            return -1;
                        }
                        var levelMap17: LevelMap;
                        levelMap17 = this.level.map;
                        var var1007: Bool;
                        if (x >= 0 && x < levelMap17.wid && y + 1 >= 0 && y + 1 < levelMap17.hei && levelMap17.collisions[x + (y + 1) * levelMap17.wid] & 32 != 0) {
                            var levelMap5: LevelMap;
                            levelMap5 = this.level.map;
                            var var959: Int;
                            var959 = y - 1;
                            var var980: Bool;
                            if (x >= 0 && x < levelMap5.wid && y - 1 >= 0 && y - 1 < levelMap5.hei) {
                                var var965: Int;
                                var965 = x + var959 * levelMap5.wid;
                                var var968: Bool;
                                if (var965 >= levelMap5.fastSpots.length) {
                                    var968 = false;
                                } else {
                                    var var971: SpotFlags;
                                    var971 = levelMap5.fastSpots[var965];
                                    if (var971 != null) {
                                        var var975: Int;
                                        if (31 < 24) {
                                            var975 = var971.high;
                                        } else {
                                            var975 = var971.low;
                                        }
                                        var968 = var975 & 1 << 24 != 0;
                                    } else {
                                        var968 = false;
                                    }
                                }
                                var980 = !var968;
                            } else {
                                var980 = false;
                            }
                            var var1006: Bool;
                            if (var980) {
                                var1006 = levelMap5.collisions[x + var959 * levelMap5.wid] & 289 == 1 || levelMap5.collisions[x + var959 * levelMap5.wid] & 512 != 0;
                            } else {
                                var1006 = true;
                            }
                            var1007 = var1006;
                        } else {
                            var1007 = false;
                        }
                        var var1063: Bool;
                        if (var1007) {
                            var levelMap18: LevelMap;
                            levelMap18 = this.level.map;
                            var var1012: Int;
                            var1012 = x - 1;
                            var var1014: Int;
                            var1014 = y - 1;
                            var var1036: Bool;
                            if (var1012 >= 0 && var1012 < levelMap18.wid && y - 1 >= 0 && y - 1 < levelMap18.hei) {
                                var var1021: Int;
                                var1021 = var1012 + var1014 * levelMap18.wid;
                                var var1024: Bool;
                                if (var1021 >= levelMap18.fastSpots.length) {
                                    var1024 = false;
                                } else {
                                    var var1027: SpotFlags;
                                    var1027 = levelMap18.fastSpots[var1021];
                                    if (var1027 != null) {
                                        var var1031: Int;
                                        if (31 < 24) {
                                            var1031 = var1027.high;
                                        } else {
                                            var1031 = var1027.low;
                                        }
                                        var1024 = var1031 & 1 << 24 != 0;
                                    } else {
                                        var1024 = false;
                                    }
                                }
                                var1036 = !var1024;
                            } else {
                                var1036 = false;
                            }
                            var var1062: Bool;
                            if (var1036) {
                                var1062 = levelMap18.collisions[var1012 + var1014 * levelMap18.wid] & 289 == 1 || levelMap18.collisions[var1012 + var1014 * levelMap18.wid] & 512 != 0;
                            } else {
                                var1062 = true;
                            }
                            var1063 = var1062;
                        } else {
                            var1063 = false;
                        }
                        var var1120: Bool;
                        if (var1063) {
                            var levelMap19: LevelMap;
                            levelMap19 = this.level.map;
                            var var1068: Int;
                            var1068 = x + 1;
                            var var1070: Int;
                            var1070 = y - 1;
                            var var1093: Bool;
                            if (var1068 >= 0 && var1068 < levelMap19.wid && y - 1 >= 0 && y - 1 < levelMap19.hei) {
                                var var1078: Int;
                                var1078 = var1068 + var1070 * levelMap19.wid;
                                var var1081: Bool;
                                if (var1078 >= levelMap19.fastSpots.length) {
                                    var1081 = false;
                                } else {
                                    var var1084: SpotFlags;
                                    var1084 = levelMap19.fastSpots[var1078];
                                    if (var1084 != null) {
                                        var var1088: Int;
                                        if (31 < 24) {
                                            var1088 = var1084.high;
                                        } else {
                                            var1088 = var1084.low;
                                        }
                                        var1081 = var1088 & 1 << 24 != 0;
                                    } else {
                                        var1081 = false;
                                    }
                                }
                                var1093 = !var1081;
                            } else {
                                var1093 = false;
                            }
                            var var1119: Bool;
                            if (var1093) {
                                var1119 = levelMap19.collisions[var1068 + var1070 * levelMap19.wid] & 289 == 1 || levelMap19.collisions[var1068 + var1070 * levelMap19.wid] & 512 != 0;
                            } else {
                                var1119 = true;
                            }
                            var1120 = var1119;
                        } else {
                            var1120 = false;
                        }
                        if (var1120) {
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
                room = this.level.map.getRoomAt(x, y);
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
        var var65: Bool;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            var var55: Int = x + y * levelMap.wid;
            var var12: Bool;
            if (var55 >= levelMap.fastSpots.length) {
                var12 = false;
            } else {
                var var13: SpotFlags;
                var13 = levelMap.fastSpots[var55];
                if (var13 != null) {
                    var var60: Int;
                    if (31 < 24) {
                        var60 = var13.high;
                    } else {
                        var60 = var13.low;
                    }
                    var12 = var60 & 1 << 24 != 0;
                } else {
                    var12 = false;
                }
            }
            var65 = !var12;
        } else {
            var65 = false;
        }
        var var88: Bool;
        if (var65) {
            if (levelMap.collisions[x + y * levelMap.wid] & 289 != 1) {
                var88 = levelMap.collisions[x + y * levelMap.wid] & 512 != 0;
            } else {
                var88 = true;
            }
        } else {
            var88 = true;
        }
        if (!var88) {
            var c: Int = 5271796;
            var levelMap2: LevelMap = this.level.map;
            var var99: Int;
            if (x >= 0 && x < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                var99 = levelMap2.decoGrid[x + y * levelMap2.wid];
            } else {
                var99 = 0;
            }
            var room: Room;
            if (var99 & 8 != 0) {
                c = 2769573;
                room = this.level.map.getRoomAt(x, y);
                if (room != null && room.rType == "Boss") {
                    c = 9043968;
                }
            } else {
                var var28: Null<Int>;
                var28 = 0;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.level.map.infos.flagsProps;
                var zzShiftGen3: Null<Int> = null;
                var zzShiftLoot3: Null<Int> = null;
                var zzShiftGameplay3: Null<Int> = null;
                var zzShiftMeta3: Null<Int> = null;
                var var118: Bool;
                if (zzShiftGen3 != null) {
                    var118 = infosFlagsProps.genFlags & 1 << cast(zzShiftGen3, Int) != 0;
                } else {
                    if (zzShiftLoot3 != null) {
                        var118 = infosFlagsProps.lootFlags & 1 << cast(zzShiftLoot3, Int) != 0;
                    } else {
                        if (zzShiftGameplay3 != null) {
                            var118 = infosFlagsProps.gameplayFlags & 1 << cast(zzShiftGameplay3, Int) != 0;
                        } else {
                            if (zzShiftMeta3 != null) {
                                var118 = infosFlagsProps.metaFlags & 1 << cast(zzShiftMeta3, Int) != 0;
                            } else {
                                var118 = var28 == null || infosFlagsProps.visualFlags & 1 << cast(var28, Int) != 0;
                            }
                        }
                    }
                }
                if (var118 && this.waterMarkers.length > 0) {
                    if (this.waterMarkers.length > 1) {
                        var i: Int;
                        i = 0;
                        while (true) {
                            var waterMarkers2: Array<{ var cy: Int; var left: Int; var right: Int; }>;
                            waterMarkers2 = cast this.waterMarkers;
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
                                var levelMap4: LevelMap;
                                levelMap4 = this.level.map;
                                var var236: Bool;
                                if (x >= 0 && x < levelMap4.wid && y + 1 >= 0 && y + 1 < levelMap4.hei && levelMap4.collisions[x + (y + 1) * levelMap4.wid] & 32 != 0) {
                                    var levelMap3: LevelMap;
                                    levelMap3 = this.level.map;
                                    var var188: Int;
                                    var188 = y - 1;
                                    var var209: Bool;
                                    if (x >= 0 && x < levelMap3.wid && y - 1 >= 0 && y - 1 < levelMap3.hei) {
                                        var var194: Int;
                                        var194 = x + var188 * levelMap3.wid;
                                        var var197: Bool;
                                        if (var194 >= levelMap3.fastSpots.length) {
                                            var197 = false;
                                        } else {
                                            var var200: SpotFlags;
                                            var200 = levelMap3.fastSpots[var194];
                                            if (var200 != null) {
                                                var var204: Int;
                                                if (31 < 24) {
                                                    var204 = var200.high;
                                                } else {
                                                    var204 = var200.low;
                                                }
                                                var197 = var204 & 1 << 24 != 0;
                                            } else {
                                                var197 = false;
                                            }
                                        }
                                        var209 = !var197;
                                    } else {
                                        var209 = false;
                                    }
                                    var var235: Bool;
                                    if (var209) {
                                        var235 = levelMap3.collisions[x + var188 * levelMap3.wid] & 289 == 1 || levelMap3.collisions[x + var188 * levelMap3.wid] & 512 != 0;
                                    } else {
                                        var235 = true;
                                    }
                                    var236 = var235;
                                } else {
                                    var236 = false;
                                }
                                var var292: Bool;
                                if (var236) {
                                    var levelMap5: LevelMap;
                                    levelMap5 = this.level.map;
                                    var var241: Int;
                                    var241 = x - 1;
                                    var var243: Int;
                                    var243 = y - 1;
                                    var var265: Bool;
                                    if (var241 >= 0 && var241 < levelMap5.wid && y - 1 >= 0 && y - 1 < levelMap5.hei) {
                                        var var250: Int;
                                        var250 = var241 + var243 * levelMap5.wid;
                                        var var253: Bool;
                                        if (var250 >= levelMap5.fastSpots.length) {
                                            var253 = false;
                                        } else {
                                            var var256: SpotFlags;
                                            var256 = levelMap5.fastSpots[var250];
                                            if (var256 != null) {
                                                var var260: Int;
                                                if (31 < 24) {
                                                    var260 = var256.high;
                                                } else {
                                                    var260 = var256.low;
                                                }
                                                var253 = var260 & 1 << 24 != 0;
                                            } else {
                                                var253 = false;
                                            }
                                        }
                                        var265 = !var253;
                                    } else {
                                        var265 = false;
                                    }
                                    var var291: Bool;
                                    if (var265) {
                                        var291 = levelMap5.collisions[var241 + var243 * levelMap5.wid] & 289 == 1 || levelMap5.collisions[var241 + var243 * levelMap5.wid] & 512 != 0;
                                    } else {
                                        var291 = true;
                                    }
                                    var292 = var291;
                                } else {
                                    var292 = false;
                                }
                                var var349: Bool;
                                if (var292) {
                                    var levelMap6: LevelMap;
                                    levelMap6 = this.level.map;
                                    var var297: Int;
                                    var297 = x + 1;
                                    var var299: Int;
                                    var299 = y - 1;
                                    var var322: Bool;
                                    if (var297 >= 0 && var297 < levelMap6.wid && y - 1 >= 0 && y - 1 < levelMap6.hei) {
                                        var var307: Int;
                                        var307 = var297 + var299 * levelMap6.wid;
                                        var var310: Bool;
                                        if (var307 >= levelMap6.fastSpots.length) {
                                            var310 = false;
                                        } else {
                                            var var313: SpotFlags;
                                            var313 = levelMap6.fastSpots[var307];
                                            if (var313 != null) {
                                                var var317: Int;
                                                if (31 < 24) {
                                                    var317 = var313.high;
                                                } else {
                                                    var317 = var313.low;
                                                }
                                                var310 = var317 & 1 << 24 != 0;
                                            } else {
                                                var310 = false;
                                            }
                                        }
                                        var322 = !var310;
                                    } else {
                                        var322 = false;
                                    }
                                    var var348: Bool;
                                    if (var322) {
                                        var348 = levelMap6.collisions[var297 + var299 * levelMap6.wid] & 289 == 1 || levelMap6.collisions[var297 + var299 * levelMap6.wid] & 512 != 0;
                                    } else {
                                        var348 = true;
                                    }
                                    var349 = var348;
                                } else {
                                    var349 = false;
                                }
                                if (var349) {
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
        var var441: Bool;
        if (x >= 0 && x < levelMap7.wid && y >= 0 && y < levelMap7.hei) {
            if (levelMap7.collisions[x + y * levelMap7.wid] & 8 != 0) {
                if (x < 0 || x >= levelMap7.wid || y + 1 < 0 || y + 1 >= levelMap7.hei || levelMap7.collisions[x + (y + 1) * levelMap7.wid] & 1 != 0) {
                    var441 = x >= 0 && x < levelMap7.wid && y - 1 >= 0 && y - 1 < levelMap7.hei && levelMap7.collisions[x + (y - 1) * levelMap7.wid] & 512 != 0;
                } else {
                    var441 = true;
                }
            } else {
                var441 = false;
            }
        } else {
            var441 = false;
        }
        var var463: Bool;
        if (var441) {
            var levelMap8: LevelMap = this.level.map;
            var var447: Int = x + y * levelMap8.wid;
            var var450: Bool;
            if (var447 >= levelMap8.fastSpots.length) {
                var450 = false;
            } else {
                var var453: SpotFlags;
                var453 = levelMap8.fastSpots[var447];
                if (var453 != null) {
                    var var457: Int;
                    if (31 < 24) {
                        var457 = var453.high;
                    } else {
                        var457 = var453.low;
                    }
                    var450 = var457 & 1 << 24 != 0;
                } else {
                    var450 = false;
                }
            }
            var463 = !var450;
        } else {
            var463 = false;
        }
        if (var463) {
            return { color: 9279725, alpha: 0.25 };
        }
        var var480: Bool;
        if (this.level.map.id == "Tumulus") {
            var levelMap9: LevelMap = this.level.map;
            var var477: Int = x + y * levelMap9.wid;
            if (var477 >= levelMap9.fastSpots.length) {
                var480 = false;
            } else {
                var var483: SpotFlags;
                var483 = levelMap9.fastSpots[var477];
                if (var483 != null) {
                    var var487: Int;
                    if (31 < 24) {
                        var487 = var483.high;
                    } else {
                        var487 = var483.low;
                    }
                    var480 = var487 & 1 << 24 != 0;
                } else {
                    var480 = false;
                }
            }
        } else {
            var480 = false;
        }
        if (var480) {
            return { color: 5271796, alpha: 0.1 };
        }
        var levelMap10: LevelMap = this.level.map;
        var var498: Int = x + 1;
        var var521: Bool;
        if (x + 1 >= 0 && x + 1 < levelMap10.wid && y >= 0 && y < levelMap10.hei) {
            var var506: Int = var498 + y * levelMap10.wid;
            var var509: Bool;
            if (var506 >= levelMap10.fastSpots.length) {
                var509 = false;
            } else {
                var var512: SpotFlags;
                var512 = levelMap10.fastSpots[var506];
                if (var512 != null) {
                    var var516: Int;
                    if (31 < 24) {
                        var516 = var512.high;
                    } else {
                        var516 = var512.low;
                    }
                    var509 = var516 & 1 << 24 != 0;
                } else {
                    var509 = false;
                }
            }
            var521 = !var509;
        } else {
            var521 = false;
        }
        var var547: Bool;
        if (var521) {
            var547 = levelMap10.collisions[var498 + y * levelMap10.wid] & 289 == 1 || levelMap10.collisions[var498 + y * levelMap10.wid] & 512 != 0;
        } else {
            var547 = true;
        }
        var var602: Bool;
        if (var547) {
            var levelMap11: LevelMap = this.level.map;
            var var551: Int = y + 1;
            var var574: Bool;
            if (x >= 0 && x < levelMap11.wid && y + 1 >= 0 && y + 1 < levelMap11.hei) {
                var var559: Int;
                var559 = x + var551 * levelMap11.wid;
                var var562: Bool;
                if (var559 >= levelMap11.fastSpots.length) {
                    var562 = false;
                } else {
                    var var565: SpotFlags;
                    var565 = levelMap11.fastSpots[var559];
                    if (var565 != null) {
                        var var569: Int;
                        if (31 < 24) {
                            var569 = var565.high;
                        } else {
                            var569 = var565.low;
                        }
                        var562 = var569 & 1 << 24 != 0;
                    } else {
                        var562 = false;
                    }
                }
                var574 = !var562;
            } else {
                var574 = false;
            }
            var var600: Bool;
            if (var574) {
                var600 = levelMap11.collisions[x + var551 * levelMap11.wid] & 289 == 1 || levelMap11.collisions[x + var551 * levelMap11.wid] & 512 != 0;
            } else {
                var600 = true;
            }
            var602 = !var600;
        } else {
            var602 = true;
        }
        var var658: Bool;
        if (!var602) {
            var levelMap12: LevelMap = this.level.map;
            var var607: Int = x - 1;
            var var630: Bool;
            if (x - 1 >= 0 && x - 1 < levelMap12.wid && y >= 0 && y < levelMap12.hei) {
                var var615: Int;
                var615 = var607 + y * levelMap12.wid;
                var var618: Bool;
                if (var615 >= levelMap12.fastSpots.length) {
                    var618 = false;
                } else {
                    var var621: SpotFlags;
                    var621 = levelMap12.fastSpots[var615];
                    if (var621 != null) {
                        var var625: Int;
                        if (31 < 24) {
                            var625 = var621.high;
                        } else {
                            var625 = var621.low;
                        }
                        var618 = var625 & 1 << 24 != 0;
                    } else {
                        var618 = false;
                    }
                }
                var630 = !var618;
            } else {
                var630 = false;
            }
            var var656: Bool;
            if (var630) {
                var656 = levelMap12.collisions[var607 + y * levelMap12.wid] & 289 == 1 || levelMap12.collisions[var607 + y * levelMap12.wid] & 512 != 0;
            } else {
                var656 = true;
            }
            var658 = !var656;
        } else {
            var658 = true;
        }
        var var714: Bool;
        if (!var658) {
            var levelMap13: LevelMap = this.level.map;
            var var663: Int = y - 1;
            var var686: Bool;
            if (x >= 0 && x < levelMap13.wid && y - 1 >= 0 && y - 1 < levelMap13.hei) {
                var var671: Int;
                var671 = x + var663 * levelMap13.wid;
                var var674: Bool;
                if (var671 >= levelMap13.fastSpots.length) {
                    var674 = false;
                } else {
                    var var677: SpotFlags;
                    var677 = levelMap13.fastSpots[var671];
                    if (var677 != null) {
                        var var681: Int;
                        if (31 < 24) {
                            var681 = var677.high;
                        } else {
                            var681 = var677.low;
                        }
                        var674 = var681 & 1 << 24 != 0;
                    } else {
                        var674 = false;
                    }
                }
                var686 = !var674;
            } else {
                var686 = false;
            }
            var var712: Bool;
            if (var686) {
                var712 = levelMap13.collisions[x + var663 * levelMap13.wid] & 289 == 1 || levelMap13.collisions[x + var663 * levelMap13.wid] & 512 != 0;
            } else {
                var712 = true;
            }
            var714 = !var712;
        } else {
            var714 = true;
        }
        var var772: Bool;
        if (!var714) {
            var levelMap14: LevelMap = this.level.map;
            var var719: Int = x + 1;
            var var721: Int = y + 1;
            var var744: Bool;
            if (var719 >= 0 && var719 < levelMap14.wid && y + 1 >= 0 && y + 1 < levelMap14.hei) {
                var var729: Int;
                var729 = var719 + var721 * levelMap14.wid;
                var var732: Bool;
                if (var729 >= levelMap14.fastSpots.length) {
                    var732 = false;
                } else {
                    var var735: SpotFlags;
                    var735 = levelMap14.fastSpots[var729];
                    if (var735 != null) {
                        var var739: Int;
                        if (31 < 24) {
                            var739 = var735.high;
                        } else {
                            var739 = var735.low;
                        }
                        var732 = var739 & 1 << 24 != 0;
                    } else {
                        var732 = false;
                    }
                }
                var744 = !var732;
            } else {
                var744 = false;
            }
            var var770: Bool;
            if (var744) {
                var770 = levelMap14.collisions[var719 + var721 * levelMap14.wid] & 289 == 1 || levelMap14.collisions[var719 + var721 * levelMap14.wid] & 512 != 0;
            } else {
                var770 = true;
            }
            var772 = !var770;
        } else {
            var772 = true;
        }
        var var830: Bool;
        if (!var772) {
            var levelMap15: LevelMap = this.level.map;
            var var777: Int = x - 1;
            var var779: Int = y - 1;
            var var802: Bool;
            if (var777 >= 0 && var777 < levelMap15.wid && y - 1 >= 0 && y - 1 < levelMap15.hei) {
                var var787: Int;
                var787 = var777 + var779 * levelMap15.wid;
                var var790: Bool;
                if (var787 >= levelMap15.fastSpots.length) {
                    var790 = false;
                } else {
                    var var793: SpotFlags;
                    var793 = levelMap15.fastSpots[var787];
                    if (var793 != null) {
                        var var797: Int;
                        if (31 < 24) {
                            var797 = var793.high;
                        } else {
                            var797 = var793.low;
                        }
                        var790 = var797 & 1 << 24 != 0;
                    } else {
                        var790 = false;
                    }
                }
                var802 = !var790;
            } else {
                var802 = false;
            }
            var var828: Bool;
            if (var802) {
                var828 = levelMap15.collisions[var777 + var779 * levelMap15.wid] & 289 == 1 || levelMap15.collisions[var777 + var779 * levelMap15.wid] & 512 != 0;
            } else {
                var828 = true;
            }
            var830 = !var828;
        } else {
            var830 = true;
        }
        var var888: Bool;
        if (!var830) {
            var levelMap16: LevelMap = this.level.map;
            var var835: Int = x + 1;
            var var837: Int = y - 1;
            var var860: Bool;
            if (var835 >= 0 && var835 < levelMap16.wid && y - 1 >= 0 && y - 1 < levelMap16.hei) {
                var var845: Int;
                var845 = var835 + var837 * levelMap16.wid;
                var var848: Bool;
                if (var845 >= levelMap16.fastSpots.length) {
                    var848 = false;
                } else {
                    var var851: SpotFlags;
                    var851 = levelMap16.fastSpots[var845];
                    if (var851 != null) {
                        var var855: Int;
                        if (31 < 24) {
                            var855 = var851.high;
                        } else {
                            var855 = var851.low;
                        }
                        var848 = var855 & 1 << 24 != 0;
                    } else {
                        var848 = false;
                    }
                }
                var860 = !var848;
            } else {
                var860 = false;
            }
            var var886: Bool;
            if (var860) {
                var886 = levelMap16.collisions[var835 + var837 * levelMap16.wid] & 289 == 1 || levelMap16.collisions[var835 + var837 * levelMap16.wid] & 512 != 0;
            } else {
                var886 = true;
            }
            var888 = !var886;
        } else {
            var888 = true;
        }
        var var946: Bool;
        if (!var888) {
            var levelMap17: LevelMap = this.level.map;
            var var893: Int = x - 1;
            var var895: Int = y + 1;
            var var918: Bool;
            if (var893 >= 0 && var893 < levelMap17.wid && y + 1 >= 0 && y + 1 < levelMap17.hei) {
                var var903: Int;
                var903 = var893 + var895 * levelMap17.wid;
                var var906: Bool;
                if (var903 >= levelMap17.fastSpots.length) {
                    var906 = false;
                } else {
                    var var909: SpotFlags;
                    var909 = levelMap17.fastSpots[var903];
                    if (var909 != null) {
                        var var913: Int;
                        if (31 < 24) {
                            var913 = var909.high;
                        } else {
                            var913 = var909.low;
                        }
                        var906 = var913 & 1 << 24 != 0;
                    } else {
                        var906 = false;
                    }
                }
                var918 = !var906;
            } else {
                var918 = false;
            }
            var var944: Bool;
            if (var918) {
                var944 = levelMap17.collisions[var893 + var895 * levelMap17.wid] & 289 == 1 || levelMap17.collisions[var893 + var895 * levelMap17.wid] & 512 != 0;
            } else {
                var944 = true;
            }
            var946 = !var944;
        } else {
            var946 = true;
        }
        if (var946) {
            return { color: 16769505, alpha: cast 1 };
        }
        return null;
    }
}
