// This file has been completely decompiled.
package level.gen;

import level.ColType;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.RoomLink;
import level.LevelTypes.RoomRect;
import level.Room;
import level.RoomFlag;
import level.RoomLinkType;
import level.RoomNode;
import level.RoomTemplate.RndBlock;
import level.RoomTemplate.RoomTemplateLink;
import libs.Rand;

class MapBuilder {
    public var user: User;
    public var infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
    public var seed: Int;
    public var genMapData: { var lastError: RoomNode; var placed: Array<Dynamic>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; };
    public var rnd: Rand;
    public var roomNodes: Array<RoomNode>;

    public function new(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<Dynamic>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        this.user = user;
        this.infos = infos;
        this.seed = seed;
        this.genMapData = genMapData;
        this.rnd = rnd;
    }

    public function initRoomNodes(): Void {
        this.roomNodes = ([] : Array<RoomNode>);
        var id: Int = 0;
        var stack: Array<RoomNode> = [this.genMapData.root];
        while (stack.length > 0) {
            var r: RoomNode = stack.pop();
            var var24: Int = id;
            id++;
            r.id = var24;
            for (c in r.children) {
                stack.push(c);
            }
            this.roomNodes.push(r);
        }
        var placed: Array<Dynamic> = this.genMapData.placed;
        if (placed.length < this.roomNodes.length) {
            var var38: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var42 in this.roomNodes) {
                var var17: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; };
                var17 = placed;
                var var18: ((RoomNode) -> Bool);
                var18 = (var1) -> var1 == var42;
                var var19: ((Dynamic) -> Bool);
                var19 = var18;
                if (Lambda.exists(var17, var19)) {
                    var38.push(var42);
                }
            }
            this.roomNodes = var38;
        }
    }

    public function buildMap(): LevelMap {
        this.initRoomNodes();
        var root: RoomNode = this.genMapData.root;
        var xmin: Int = root.x;
        var ymin: Int = root.y;
        var xmax: Int = xmin + root.template.wid;
        var ymax: Int = ymin + root.template.hei;
        var r1001: RoomNode = null;
        for (r1001_it in this.roomNodes) {
            r1001 = r1001_it;
            if (r1001.x < xmin) {
                xmin = r1001.x;
            }
            if (r1001.y < ymin) {
                ymin = r1001.y;
            }
            if (r1001.template != null) {
                if (xmax < r1001.x + r1001.template.wid) {
                    xmax = r1001.x + r1001.template.wid;
                }
                if (ymax < r1001.y + r1001.template.hei) {
                    ymax = r1001.y + r1001.template.hei;
                }
            }
        }
        var pad: Int = 15;
        for (r1001 in this.roomNodes) {
            r1001.x -= xmin - pad;
            r1001.y -= ymin - pad;
        }
        if (this.genMapData.rects != null) {
            var var21 = (@:privateAccess this.genMapData.rects.h);
            while (var21 != null) {
                var item2: Dynamic;
                item2 = var21.item;
                var r1: RoomRect;
                r1 = var21.item;
                var next2: Dynamic;
                next2 = var21.next;
                var21 = var21.next;
                r1.x -= xmin - pad;
                r1.y -= ymin - pad;
            }
        }
        var dat: LevelMap = new LevelMap(this.user, this.infos, xmax - xmin + pad * 2, ymax - ymin + pad * 2);
        if (root.genData.specificBiome != null) {
            dat.forcedBiome = root.genData.specificBiome;
        }
        dat.seed = this.seed;
        var var29: Null<Int> = 1;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.infos.flagsProps;
        var var35: Bool;
        if (var29 != null) {
            var35 = infosFlagsProps.genFlags & 1 << cast(var29, Int) != 0;
        } else {
            if (null != null) {
                var35 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var35 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var35 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var35 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var35 && !root.isZRoot) {
            var datWid: Int = dat.wid;
            for (cx in 0...datWid) {
                var datHei: Int;
                datHei = dat.hei;
                for (cy in 0...datHei) {
                    dat.setCell(cx, cy, ColType.Invisible);
                }
            }
        }
        var hasError: Bool = false;
        var drooms: Array<Room> = ([] : Array<Room>);
        var roomNodesLength: Int = this.roomNodes.length;
        var rn: RoomNode;
        var rd: Room;
        for (i in 0...roomNodesLength) {
            rn = this.roomNodes[i];
            if (rn.template == null) {
                hasError = true;
            } else {
                rd = new Room(dat, rn.id, rn.template.dat.id, rn.rType, rn.group);
                rd.isZChild = rn.isZRoot;
                drooms[rn.id] = rd;
                if (rn.rType == "Lore") {
                    this.user.story.markLoreRoomAsGenerated(this.infos, rn.template.dat.id);
                }
            }
        }
        var var172: Int = dat.wid * dat.hei;
        var var176: Array<Bool> = [];
        if (var172 > 0) {
            var176[var172 - 1] = cast(null, Bool);
        }
        var inRoomCells: Array<Bool> = var176;
        var inRoomCellsLength: Int = inRoomCells.length;
        for (i in 0...inRoomCellsLength) {
            inRoomCells[i] = false;
        }
        var roomNodesLength2: Int = this.roomNodes.length;
        for (i in 0...roomNodesLength2) {
            rn = this.roomNodes[i];
            if (rn.template == null) {
                continue;
            }
            var rnId: Int;
            rnId = rn.id;
            rd = drooms[rn.id];
            this.fillRoomData(rn, rd, dat, inRoomCells, drooms);
        }
        dat.computeCollisionMarkers();
        var r: Room = null;
        for (r_it in drooms) {
            r = r_it;
            if (r == null) {
                continue;
            }
            for (m in r.markers) {
                if (m.kind != "Door") {
                    continue;
                }
                for (r2 in drooms) {
                    if (r != r2 && r2 != null) {
                        for (m2 in r2.markers) {
                            if (m2.kind != "Door" || r.x + m.cx != r2.x + m2.cx || r.y + m.cy != r2.y + m2.cy) {
                                continue;
                            }
                            r.markers.remove(m);
                            break;
                        }
                    }
                }
            }
        }
        var roomNodesLength3: Int = this.roomNodes.length;
        for (i in 0...roomNodesLength3) {
            rn = this.roomNodes[i];
            if (rn.template == null) {
                continue;
            }
            var rnId2: Int;
            rnId2 = rn.id;
            rd = drooms[rn.id];
            if (rn.parent != null && !rn.isZRoot) {
                rd.parent = drooms[rn.parent.id];
            }
            rd.children = ([] : Array<Room>);
            for (cn in rn.children) {
                var cnId: Int;
                cnId = cn.id;
                rd.children.push(drooms[cn.id]);
            }
        }
        this.removeCollisionOutOfRooms(dat, drooms, inRoomCells, hasError);
        if (!hasError) {
            dat.viewportRect = { xMin: 0, yMin: 0, xMax: dat.wid, yMax: dat.hei };
            for (r in drooms) {
                if (r == null) {
                    continue;
                }
                for (m in r.markers) {
                    if (m.kind != "ViewportLimit") {
                        continue;
                    }
                    if (m.width == r.wid) {
                        if (m.cy > 0 && m.customId != "up") {
                            var viewportRectYMax: Int;
                            viewportRectYMax = dat.viewportRect.yMax;
                            var var298: Int;
                            var298 = r.y + m.cy;
                            var datViewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            datViewportRect = dat.viewportRect;
                            var var300: Int;
                            if (var298 < viewportRectYMax) {
                                var300 = var298;
                            } else {
                                var300 = viewportRectYMax;
                            }
                            datViewportRect.yMax = var300;
                        } else {
                            var viewportRectYMin: Int;
                            viewportRectYMin = dat.viewportRect.yMin;
                            var var305: Int;
                            var305 = r.y + m.cy;
                            var datViewportRect2: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            datViewportRect2 = dat.viewportRect;
                            var var307: Int;
                            if (viewportRectYMin < var305) {
                                var307 = var305;
                            } else {
                                var307 = viewportRectYMin;
                            }
                            datViewportRect2.yMin = var307;
                        }
                    } else {
                        if (m.height == r.hei) {
                            if (m.cx > 0 && m.customId != "left") {
                                var viewportRectXMax: Int;
                                viewportRectXMax = dat.viewportRect.xMax;
                                var var318: Int;
                                var318 = r.x + m.cx;
                                var datViewportRect3: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                                datViewportRect3 = dat.viewportRect;
                                var var320: Int;
                                if (var318 < viewportRectXMax) {
                                    var320 = var318;
                                } else {
                                    var320 = viewportRectXMax;
                                }
                                datViewportRect3.xMax = var320;
                            } else {
                                var viewportRectXMin: Int;
                                viewportRectXMin = dat.viewportRect.xMin;
                                var var325: Int;
                                var325 = r.x + m.cx;
                                var datViewportRect4: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                                datViewportRect4 = dat.viewportRect;
                                var var327: Int;
                                if (viewportRectXMin < var325) {
                                    var327 = var325;
                                } else {
                                    var327 = viewportRectXMin;
                                }
                                datViewportRect4.xMin = var327;
                            }
                        } else {
                            throw "Invalid ViewportLimit marker";
                        }
                    }
                }
            }
        }
        return dat;
    }

    public function afterLevelMapInitProcess(levelMap: LevelMap): LevelMap {
        return levelMap;
    }

    public function removeCollisionOutOfRooms(dat: LevelMap, drooms: Array<Room>, inRoomCells: Array<Bool>, hasError: Bool): Void {
        var var14: Bool;
        var var23: Bool;
        var var139: Int;
        var rrX: Int;
        var cy: Int;
        var lrY: Int;
        var var162: Int;
        var datCollisions: Array<Int>;
        var lrX2: Int;
        var var40: Int;
        var c1: Int;
        var var170: Null<Int>;
        var infosFlagsProps4: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var182: Bool;
        var t: ColType;
        var var24: Null<Int>;
        var infosFlagsProps3: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var215: Bool;
        var var240: ColType;
        var lrX3: Int;
        var rrY: Int;
        var var265: Int;
        var datCollisions2: Array<Int>;
        var var271: Int;
        var var272: Int;
        var var281: Null<Int>;
        var infosFlagsProps5: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var294: Bool;
        var datWid: Int;
        var rd: Room;
        var var349: Int;
        var var366: Null<Int>;
        var infosFlagsProps6: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var53: Bool;
        var rdY: Int;
        var var54: Bool;
        var var420: Bool;
        var rdY2: Int;
        var var456: Bool;
        var var55: Bool;
        var rdY3: Int;
        var invisible: Bool;
        var rdY4: Int;
        var var44: ColType;
        var var502: Null<Int>;
        var infosFlagsProps7: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var plain: Bool;
        var rdY5: Int;
        var var544: Int;
        var var569: ColType;
        var var572: Int;
        var var593: Null<Int>;
        var infosFlagsProps8: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var606: Bool;
        var var635: Int;
        var var652: Bool;
        var var653: Bool;
        var var658: Int;
        var var693: Bool;
        var var712: Bool;
        var datHei3: Int;
        var var7: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.infos.flagsProps;
        if (var7 != null) {
            var14 = infosFlagsProps.genFlags & 1 << cast(var7, Int) != 0;
        } else {
            if (null != null) {
                var14 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var14 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var14 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var14 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var14) {
            var var15: Null<Int> = 15;
            var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.infos.flagsProps;
            if (var15 != null) {
                var23 = infosFlagsProps2.genFlags & 1 << cast(var15, Int) != 0;
            } else {
                if (null != null) {
                    var23 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var23 = infosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var23 = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var23 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var23 = true;
        }
        if (var23 || hasError) {
            return;
        }
        var lr: Room = drooms[0];
        var rr: Room = drooms[0];
        var s: Array<Room> = [lr];
        while (s.length > 0) {
            var r: Room = s.shift();
            var var133: Int = r.x + r.wid;
            var lrX: Int = lr.x;
            if (var133 < lrX + lr.wid) {
                lr = r;
            }
            var139 = r.x + r.wid;
            rrX = rr.x;
            if (rrX + rr.wid < var139) {
                rr = r;
            }
            for (c in r.children) {
                if (c == null || c.flags.value & 8 == 0) {
                    continue;
                }
                s.push(c);
            }
        }
        if (lr.flags.value & 8 != 0) {
            var datHei: Int = dat.hei;
            for (cy in 0...datHei) {
                lrY = lr.y;
                var162 = lr.y + lr.hei - 1;
                datCollisions = dat.collisions;
                lrX2 = lr.x;
                if (cy < lrY) {
                    var40 = lrY;
                } else {
                    if (var162 < cy) {
                        var40 = var162;
                    } else {
                        var40 = cy;
                    }
                }
                c1 = datCollisions[lrX2 + var40 * dat.wid];
                var170 = 9;
                infosFlagsProps4 = this.infos.flagsProps;
                if (var170 != null) {
                    var182 = infosFlagsProps4.genFlags & 1 << cast(var170, Int) != 0;
                } else {
                    if (null != null) {
                        var182 = infosFlagsProps4.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var182 = infosFlagsProps4.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var182 = infosFlagsProps4.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var182 = null == null || infosFlagsProps4.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (var182) {
                    t = ColType.Empty;
                } else {
                    var24 = 8;
                    infosFlagsProps3 = this.infos.flagsProps;
                    if (var24 != null) {
                        var215 = infosFlagsProps3.genFlags & 1 << cast(var24, Int) != 0;
                    } else {
                        if (null != null) {
                            var215 = infosFlagsProps3.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var215 = infosFlagsProps3.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var215 = infosFlagsProps3.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var215 = null == null || infosFlagsProps3.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (var215) {
                        var240 = ColType.Plain;
                    } else {
                        if (c1 & 32 != 0) {
                            var240 = ColType.Invisible;
                        } else {
                            if (c1 & 1 != 0) {
                                var240 = ColType.Plain;
                            } else {
                                var240 = ColType.Empty;
                            }
                        }
                    }
                    t = var240;
                }
                lrX3 = lr.x;
                for (cx in 0...lrX3) {
                    if (inRoomCells[cx + cy * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx, cy, t);
                }
            }
        }
        if (rr.flags.value & 8 != 0) {
            var datHei2: Int = dat.hei;
            for (cy in 0...datHei2) {
                rrY = rr.y;
                var265 = rr.y + rr.hei - 1;
                datCollisions2 = dat.collisions;
                var271 = rr.x + rr.wid - 1;
                if (cy < rrY) {
                    var272 = rrY;
                } else {
                    if (var265 < cy) {
                        var272 = var265;
                    } else {
                        var272 = cy;
                    }
                }
                c1 = datCollisions2[var271 + var272 * dat.wid];
                var281 = 9;
                infosFlagsProps5 = this.infos.flagsProps;
                if (var281 != null) {
                    var294 = infosFlagsProps5.genFlags & 1 << cast(var281, Int) != 0;
                } else {
                    if (null != null) {
                        var294 = infosFlagsProps5.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var294 = infosFlagsProps5.gameplayFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var294 = infosFlagsProps5.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var294 = null == null || infosFlagsProps5.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (var294) {
                    t = ColType.Empty;
                } else {
                    if (c1 & 32 != 0) {
                        t = ColType.Invisible;
                    } else {
                        if (c1 & 1 != 0) {
                            t = ColType.Plain;
                        } else {
                            t = ColType.Empty;
                        }
                    }
                }
                datWid = dat.wid;
                for (cx in rr.x + rr.wid...datWid) {
                    if (inRoomCells[cx + cy * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx, cy, t);
                }
            }
        }
        var droomsLength: Int = drooms.length;
        for (i in 0...droomsLength) {
            rd = drooms[i];
            if (rd == null || rd.flags.value & 8 == 0) {
                continue;
            }
            var349 = rd.x + rd.wid;
            for (cx in rd.x...var349) {
                if (!inRoomCells[cx + (rd.y - 1) * dat.wid]) {
                    if (rd.flags.value & 64 == 0) {
                        var366 = 2;
                        infosFlagsProps6 = this.infos.flagsProps;
                        if (var366 != null) {
                            var53 = infosFlagsProps6.genFlags & 1 << cast(var366, Int) != 0;
                        } else {
                            if (null != null) {
                                var53 = infosFlagsProps6.lootFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var53 = infosFlagsProps6.gameplayFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (null != null) {
                                        var53 = infosFlagsProps6.metaFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        var53 = null == null || infosFlagsProps6.visualFlags & 1 << cast(null, Int) != 0;
                                    }
                                }
                            }
                        }
                    } else {
                        var53 = false;
                    }
                    if (!var53) {
                        rdY = rd.y;
                        if (cx >= 0 && cx < dat.wid && rdY >= 0 && rdY < dat.hei) {
                            var54 = dat.collisions[cx + rdY * dat.wid] & 225 == 1;
                        } else {
                            var54 = true;
                        }
                        var420 = !var54;
                    } else {
                        var420 = true;
                    }
                    if (!var420) {
                        rdY2 = rd.y;
                        if (cx >= 0 && cx < dat.wid && rdY2 >= 0 && rdY2 < dat.hei) {
                            if (dat.collisions[cx + rdY2 * dat.wid] & 8 != 0) {
                                if (cx >= 0 && cx < dat.wid && rdY2 + 1 >= 0 && rdY2 + 1 < dat.hei) {
                                    var456 = dat.collisions[cx + (rdY2 + 1) * dat.wid] & 1 != 0;
                                } else {
                                    var456 = true;
                                }
                                if (var456) {
                                    if (cx >= 0 && cx < dat.wid && rdY2 - 1 >= 0 && rdY2 - 1 < dat.hei) {
                                        var55 = dat.collisions[cx + (rdY2 - 1) * dat.wid] & 512 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                var55 = false;
                            }
                        } else {
                            var55 = false;
                        }
                    } else {
                        var55 = true;
                    }
                    if (var55) {
                        rdY3 = rd.y;
                        if (cx >= 0 && cx < dat.wid && rdY3 >= 0 && rdY3 < dat.hei) {
                            invisible = dat.collisions[cx + rdY3 * dat.wid] & 32 != 0;
                        } else {
                            invisible = false;
                        }
                        rdY4 = rd.y;
                        for (dy in 0...rdY4) {
                            cy = rd.y - 1 - dy;
                            if (inRoomCells[cx + cy * dat.wid]) {
                                break;
                            }
                            if (invisible) {
                                var44 = ColType.Invisible;
                            } else {
                                var44 = ColType.Empty;
                            }
                            dat.setCell(cx, cy, var44);
                        }
                    } else {
                        var502 = 7;
                        infosFlagsProps7 = this.infos.flagsProps;
                        if (var502 != null) {
                            plain = infosFlagsProps7.genFlags & 1 << cast(var502, Int) != 0;
                        } else {
                            if (null != null) {
                                plain = infosFlagsProps7.lootFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    plain = infosFlagsProps7.gameplayFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (null != null) {
                                        plain = infosFlagsProps7.metaFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        plain = null == null || infosFlagsProps7.visualFlags & 1 << cast(null, Int) != 0;
                                    }
                                }
                            }
                        }
                        rdY5 = rd.y;
                        for (dy in 0...rdY5) {
                            var544 = rd.y - 1 - dy;
                            if (inRoomCells[cx + var544 * dat.wid]) {
                                if (cx < 0 || cx >= dat.wid || var544 < 0 || var544 >= dat.hei || dat.collisions[cx + var544 * dat.wid] & 1 != 0) {
                                    break;
                                }
                            }
                            if (plain) {
                                var569 = ColType.Plain;
                            } else {
                                var569 = ColType.Invisible;
                            }
                            dat.setCell(cx, var544, var569);
                            var572 = cx + var544 * dat.wid;
                            inRoomCells[var572] = true;
                        }
                    }
                }
                if (!inRoomCells[cx + (rd.y + rd.hei) * dat.wid]) {
                    if (rd.flags.value & 128 == 0) {
                        var593 = 3;
                        infosFlagsProps8 = this.infos.flagsProps;
                        if (var593 != null) {
                            var606 = infosFlagsProps8.genFlags & 1 << cast(var593, Int) != 0;
                        } else {
                            if (null != null) {
                                var606 = infosFlagsProps8.lootFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var606 = infosFlagsProps8.gameplayFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    if (null != null) {
                                        var606 = infosFlagsProps8.metaFlags & 1 << cast(null, Int) != 0;
                                    } else {
                                        var606 = null == null || infosFlagsProps8.visualFlags & 1 << cast(null, Int) != 0;
                                    }
                                }
                            }
                        }
                    } else {
                        var606 = false;
                    }
                    if (!var606) {
                        var635 = rd.y + rd.hei - 1;
                        if (cx >= 0 && cx < dat.wid && var635 >= 0 && var635 < dat.hei) {
                            var652 = dat.collisions[cx + var635 * dat.wid] & 225 == 1;
                        } else {
                            var652 = true;
                        }
                        var653 = !var652;
                    } else {
                        var653 = true;
                    }
                    if (!var653) {
                        var658 = rd.y + rd.hei - 1;
                        if (cx >= 0 && cx < dat.wid && var658 >= 0 && var658 < dat.hei) {
                            if (dat.collisions[cx + var658 * dat.wid] & 8 != 0) {
                                if (cx >= 0 && cx < dat.wid && var658 + 1 >= 0 && var658 + 1 < dat.hei) {
                                    var693 = dat.collisions[cx + (var658 + 1) * dat.wid] & 1 != 0;
                                } else {
                                    var693 = true;
                                }
                                if (var693) {
                                    if (cx >= 0 && cx < dat.wid && var658 - 1 >= 0 && var658 - 1 < dat.hei) {
                                        var712 = dat.collisions[cx + (var658 - 1) * dat.wid] & 512 != 0;
                                    } else {
                                        var712 = false;
                                    }
                                } else {
                                    var712 = true;
                                }
                            } else {
                                var712 = false;
                            }
                        } else {
                            var712 = false;
                        }
                    } else {
                        var712 = true;
                    }
                    if (var712) {
                        datHei3 = dat.hei;
                        for (cy in rd.y + rd.hei...datHei3) {
                            if (inRoomCells[cx + cy * dat.wid]) {
                                break;
                            }
                            dat.setCell(cx, cy, ColType.Empty);
                        }
                    }
                }
            }
        }
    }

    public function fillRoomData(rn: RoomNode, rd: Room, dat: LevelMap, inRoomCells: Array<Bool>, drooms: Array<Room>): Void {
        var var39: ColType = cast null;
        var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var t: RoomLinkType;
        var peerNode: RoomNode;
        var idx: Int;
        var var204: Bool;
        var lnkVert: Bool;
        var dir: Direction;
        var lnkDoorX: Int;
        var lnkDoorY: Int;
        var peerNodeId: Int;
        var var230: Int;
        var var391: ColType;
        var cellValue: ColType;
        var dataRoomMarker2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        if (rn.subTeleportTo != null) {
            rn.addGenData({ subTeleportTo: rn.subTeleportTo.id });
        }
        rd.genData = rn.genData;
        rd.x = rn.x;
        rd.y = rn.y;
        rd.wid = rn.template.wid;
        rd.hei = rn.template.hei;
        rd.tplName = rn.template.name;
        rd.name = rn.uid;
        rd.flags = new hxbit.EnumFlagsProxy.EnumFlagsData(rn.flags);
        rd.exitLevel = rn.exitLevel;
        rd.exitName = rn.exitName;
        rd.exitColor = rn.exitColor;
        if (rn.template.flip) {
            var rdFlags: hxbit.EnumFlagsProxy.EnumFlagsData = rd.flags;
            var var21: RoomFlag = RoomFlag.TemplateFlip;
            var var72: Int = rdFlags.value & 1 << Type.enumIndex(var21);
            if (var72 == 0) {
                if (rdFlags.obj != null) {
                    rdFlags.obj.networkSetBit(rdFlags.bit);
                }
                rdFlags.value = rdFlags.value | 1 << Type.enumIndex(var21);
            }
        }
        if (rn.template.dat.flags & 1 << 3 != 0) {
            var rdFlags2: hxbit.EnumFlagsProxy.EnumFlagsData = rd.flags;
            var var89: RoomFlag = RoomFlag.Holes;
            var var94: Int = rdFlags2.value & 1 << Type.enumIndex(var89);
            if (var94 == 0) {
                if (rdFlags2.obj != null) {
                    rdFlags2.obj.networkSetBit(rdFlags2.bit);
                }
                rdFlags2.value = rdFlags2.value | 1 << Type.enumIndex(var89);
            }
        }
        rd.spawnDistance = rn.spawnDistance;
        rd.npcs = rn.npcs;
        dat.rooms[rd.id] = rd;
        var n: RoomNode = rn.parent;
        while (n != null) {
            var nRType: String = n.rType;
            switch (nRType) {
                case "BreakableGroundGate":
                    rd.metaGates.push("BreakableGroundKey");
                case "LadderGate":
                    rd.metaGates.push("LadderKey");
                case "TeleportGate":
                    rd.metaGates.push("TeleportKey");
                case "WallJumpGate":
                    rd.metaGates.push("WallJumpKey");
            }
            n = n.parent;
        }
        this.fillRoomCollisions(rn, dat, inRoomCells);
        var m: Marker = null;
        for (m_it in rn.template.markers) {
            m = m_it;
            rd.markers.push(m);
        }
        var lnk: RoomTemplateLink = null;
        for (lnk_it in rn.template.links) {
            lnk = lnk_it;
            if (lnk != rn.parentLink && rn.childrenLinks.indexOf(lnk, null) < 0) {
                for (p in (cast lnk.cells : Array<tool.CPoint>)) {
                    var var169: Int;
                    var169 = rn.x + p.cx;
                    var var171: Int;
                    var171 = rn.y + p.cy;
                    var39 = ColType.Plain;
                    dat.setCell(var169, var171, var39);
                    for (m in rd.markers.copy()) {
                        dataRoomMarker = Data.roomMarker;
                        byId2 = dataRoomMarker.byId;
                        if (!(cast dataRoomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                            rd.markers.remove(m);
                        }
                    }
                }
            }
        }
        for (lnk in rn.template.links) {
            t = null;
            peerNode = null;
            if (lnk == rn.parentLink) {
                t = RoomLinkType.Enter;
                peerNode = rn.parent;
            } else {
                idx = rn.childrenLinks.indexOf(lnk, null);
                if (idx < 0) {
                    continue;
                }
                t = RoomLinkType.Exit;
                peerNode = rn.children[idx];
            }
            if (lnk.vert) {
                var204 = lnk.doorY == 0;
            } else {
                var204 = lnk.doorX == 0;
            }
            lnkVert = lnk.vert;
            switch (t) {
                case Enter:
                    if (lnkVert) {
                        if (var204) {
                            dir = Direction.Down;
                        } else {
                            dir = Direction.Up;
                        }
                    } else {
                        if (var204) {
                            dir = Direction.Right;
                        } else {
                            dir = Direction.Left;
                        }
                    }
                case Exit:
                    if (lnkVert) {
                        if (var204) {
                            dir = Direction.Up;
                        } else {
                            dir = Direction.Down;
                        }
                    } else {
                        if (var204) {
                            dir = Direction.Left;
                        } else {
                            dir = Direction.Right;
                        }
                    }
                default:
                    dir = null;
            }
            lnkDoorX = lnk.doorX;
            lnkDoorY = lnk.doorY;
            peerNodeId = peerNode.id;
            rd.links.push(new RoomLink(lnkDoorX, lnkDoorY, t, drooms[peerNode.id], dir));
        }
        for (m1 in rn.template.mobs) {
            rd.mobs.push(m1);
        }
        var blocks: Array<RndBlock> = rn.template.getVariant(this.rnd);
        for (b in blocks) {
            var230 = Type.enumIndex(b.type);
            switch (var230) {
                case 0:
                    cellValue = ColType.Plain;
                    var391 = cellValue;
                case 1:
                    cellValue = ColType.Empty;
                    var391 = cellValue;
                default:
                    var391 = var39;
            }
            for (p in b.cells) {
                dat.setCell(rn.x + p.cx, rn.y + p.cy, var391);
                for (m in rd.markers.copy()) {
                    dataRoomMarker2 = Data.roomMarker;
                    byId3 = dataRoomMarker2.byId;
                    if (!(cast dataRoomMarker2.byId.get(m.kind) : { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                        rd.markers.remove(m);
                    }
                }
            }
        }
    }

    public function fillRoomCollisions(rn: RoomNode, dat: LevelMap, inRoomCells: Array<Bool>): Void {
        for (ty in 0...rn.template.hei) {
            for (tx in 0...rn.template.wid) {
                var ctype = rn.template.cols[tx + ty * rn.template.wid];
                var idx = rn.x + tx + (rn.y + ty) * dat.wid;
                if (inRoomCells[idx]) {
                    var oldCol = dat.collisions[rn.x + tx + (rn.y + ty) * dat.wid];
                    if (oldCol & 1 != 0 && (oldCol & 32 == 0 || ctype != ColType.Plain)) {
                        continue;
                    }
                }
                dat.setCell(rn.x + tx, rn.y + ty, ctype);
                inRoomCells[idx] = true;
            }
        }
    }
}
