// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;

class Tornado extends Power {
    @:s public var dir: Int;
    @:s public var dx: Float;
    @:s public var curX: Float;
    @:s public var curY: Float;
    @:s public var onGround: Bool;
    @:s public var speed: Float;
    @:s public var tickRate: Float;
    @:s public var sharknado: Bool = false;
    public var area: tool.Area;

    public function new(e: Entity, i: tool.InventItem) {
        super(e, i);
        this.onGround = true;
        this.curX = this.owner.getFootX();
        this.curY = this.owner.getFootY();
        this.dir = this.owner.dir;
        this.dx = 0.0;
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var itemData3: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            itemData = (this.item.getItemData());
        }
        super.setDurationS(cast(itemData.props.duration, Float));
        if (this.item == null) {
            itemData2 = null;
        } else {
            itemData2 = (this.item.getItemData());
        }
        this.speed = cast(itemData2.props.speed, Float);
        if (this.item == null) {
            itemData3 = null;
        } else {
            itemData3 = (this.item.getItemData());
        }
        this.tickRate = cast(itemData3.props.tick, Float);
        if (this.item.hasAffix("DoubleSpeed")) {
            this.speed *= 2.0;
            this.tickRate *= 0.5;
        }
    }

    public function updateSoundPosition(c: hxd.snd.Channel): Void {
        var s: hxd.snd.effect.Spatialization = (cast c.getEffect(hxd.snd.effect.Spatialization) : hxd.snd.effect.Spatialization);
        s.position.x = this.curX / 24.0;
        s.position.y = this.curY / 24.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var viewport: Viewport = this.owner._level.viewport;
        var dx: Float = this.curX - viewport.x;
        var flag: Bool;
        if (((viewport.wid >> 1) + 200 : Float) >= (dx < 0.0 ? -dx : dx)) {
            var dy: Float = this.curY - viewport.y;
            flag = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + 200 : Float);
        } else {
            flag = false;
        }
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 0.03 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.has("fxTornado")) {
                flag2 = true;
            } else {
                cd2.setF("fxTornado", frames, false);
                flag2 = false;
            }
            if (!flag2) {
                if (this.sharknado) {
                    var fx2: Fx = this.owner._level.fx;
                    var curX2: Float = this.curX;
                    var curY2: Float = this.curY;
                    var itemData: Data.Item;
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        var item3: tool.InventItem = this.item;
                        itemData = (item3.getItemData());
                    }
                    var widthPx: Float = 24.0 * cast(itemData.props.width, Float);
                    var itemData2: Data.Item;
                    if (this.item == null) {
                        itemData2 = null;
                    } else {
                        var item4: tool.InventItem = this.item;
                        itemData2 = (item4.getItemData());
                    }
                    fx2.tornado(curX2, curY2, widthPx, 24.0 * cast(itemData2.props.height, Float), this.dx, 3594456, 3048661);
                } else {
                    var fx3: Fx = this.owner._level.fx;
                    var curX3: Float = this.curX;
                    var curY3: Float = this.curY;
                    var itemData3: Data.Item;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        itemData3 = (item5.getItemData());
                    }
                    var widthPx: Float = 24.0 * cast(itemData3.props.width, Float);
                    var itemData4: Data.Item;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item6: tool.InventItem = this.item;
                        itemData4 = (item6.getItemData());
                    }
                    fx3.tornado(curX3, curY3, widthPx, 24.0 * cast(itemData4.props.height, Float), this.dx, 12075813, 8078903);
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var frames2: Float = 0.06 * this.cd.baseFps;
            var flag3: Bool;
            if (cd3.has("groundDirt")) {
                flag3 = true;
            } else {
                cd3.setF("groundDirt", frames2, false);
                flag3 = false;
            }
            var flag4: Bool;
            if (!flag3) {
                var levelMap: LevelMap = this.owner._level.map;
                var cellX: Int = Std.int(this.curX / 24.0);
                var cy: Int = Std.int((this.curY - 5.0) / 24.0) - 2;
                flag4 = levelMap.getGroundY(cellX, cy) - cy <= 4;
            } else {
                flag4 = false;
            }
            if (flag4) {
                if (this.sharknado) {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 3594456, 3279611);
                } else {
                    this.owner._level.fx.tornadoGroundDirt(this.curX, (this.owner._level.map.getGroundY(Std.int(this.curX / 24.0), Std.int((this.curY - 5.0) / 24.0) - 2) + 1) * 24, 14179133, 10377799);
                }
            }
            var flag5: Bool;
            if (this.sharknado && !this.cd.has("waitForShark")) {
                var cd4: tool.Cooldown = this.cd;
                var frames: Float = 0.7 * this.cd.baseFps;
                var flag6: Bool;
                if (cd4.has("sharknado")) {
                    flag6 = true;
                } else {
                    cd4.setF("sharknado", frames, false);
                    flag6 = false;
                }
                flag5 = !flag6;
            } else {
                flag5 = false;
            }
            if (flag5) {
                var hero: en.Hero = (cast this.owner : en.Hero);
                var sharkW: tool.Weapon = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    var i: Int = 0;
                    var n3: Int = Std.int((1.0 - (1.0 - this.cd.getRatio("duration"))) * cast(Data.truelle.byId.get("SharkTornado").value0[1], Float)) + 1;
                    while (i < n3) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.area == null) {
            var itemData: Data.Item;
            if (this.item == null) {
                itemData = null;
            } else {
                itemData = (this.item.getItemData());
            }
            var widthPx: Float = cast(itemData.props.width, Float) * 24.0;
            var itemData2: Data.Item;
            if (this.item == null) {
                itemData2 = null;
            } else {
                itemData2 = (this.item.getItemData());
            }
            this.area = new tool.Area(widthPx, cast(itemData2.props.height, Float) * 24.0);
            var sfx: Event = this.owner._level.lAudio.playEventAt(hxd.Res.sfx.active.active_tornado, this.curX, this.curY, 0.4, null, null);
            sfx.holdWhile(() -> !this.destroyed, true, 0.2, this.updateSoundPosition);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var owner2: Entity = this.owner;
        var cellX: Float = Std.int(this.curX / 24.0);
        var value2: Float = Std.int((this.curY - 5.0) / 24.0) - 2;
        var ownerCellX: Float = owner2.cx + owner2.xr;
        var ownerCenterY: Float = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei;
        var value5: Float = cellX + 0.5;
        var y = value2 + 0.5;
        var dist: Float = Math.sqrt((ownerCellX - value5) * (ownerCellX - value5) + (ownerCenterY - y) * (ownerCenterY - y));
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (item3.getItemData());
        }
        if (cast(itemData.props.width, Float) * 0.5 >= dist) {
            (cast this.owner : en.Hero).pushScarf(Math.random() * 2.0 * (Std.random(2) * 2 - 1));
        }
        var levelMap: LevelMap = this.owner._level.map;
        var cellX2: Int = Std.int(this.curX / 24.0);
        var n2: Int = Std.int((this.curY - 5.0) / 24.0) + 1;
        var hasCollBit: Bool = (cellX2 >= 0 && cellX2 < levelMap.wid && n2 >= 0 && n2 < levelMap.hei ? levelMap.collisions[cellX2 + n2 * levelMap.wid] & 1 != 0 : true);
        if (!hasCollBit) {
            this.onGround = false;
        }
        if (!this.onGround) {
            this.curY += 10.0;
            var levelMap: LevelMap = this.owner._level.map;
            var cellX: Int = Std.int(this.curX / 24.0);
            var cy: Int = Std.int((this.curY - 5.0) / 24.0);
            if (levelMap.hasColl(cellX, cy)) {
                this.onGround = true;
                var curY: Int;
                curY = Std.int((this.curY - 5.0) / 24.0) * 24 - 1;
                this.curY = curY;
            }
        }
        if (this.onGround) {
            var hasColl: Bool;
            if (this.dir == 1) {
                var levelMap: LevelMap = this.owner._level.map;
                var cellX: Int = Std.int(this.curX / 24.0);
                var itemData2: Data.Item;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    itemData2 = (item4.getItemData());
                }
                var cx: Int = cellX + Std.int(cast(itemData2.props.width, Float) * 0.5);
                var cy: Int = Std.int((this.curY - 5.0) / 24.0) + -1;
                hasColl = levelMap.hasColl(cx, cy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                this.dir = -1;
            } else {
                var hasColl2: Bool;
                if (this.dir == -1) {
                    var levelMap: LevelMap = this.owner._level.map;
                    var cellX: Int = Std.int(this.curX / 24.0);
                    var itemData3: Data.Item;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        itemData3 = (item5.getItemData());
                    }
                    var cx: Int = cellX - Std.int(cast(itemData3.props.width, Float) * 0.5);
                    var cy: Int = Std.int((this.curY - 5.0) / 24.0) + -1;
                    hasColl2 = levelMap.hasColl(cx, cy);
                } else {
                    hasColl2 = false;
                }
                if (hasColl2) {
                    this.dir = 1;
                }
            }
            {
                var hasColl3: Bool;
                if (this.dir == 1) {
                    var levelMap: LevelMap = this.owner._level.map;
                    var cellX: Int = Std.int(this.curX / 24.0);
                    var itemData4: Data.Item;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item6: tool.InventItem = this.item;
                        itemData4 = (item6.getItemData());
                    }
                    var cx: Int = cellX + Std.int(cast(itemData4.props.width, Float) * 0.5);
                    var cy: Int = Std.int((this.curY - 5.0) / 24.0);
                    hasColl3 = levelMap.hasColl(cx, cy);
                } else {
                    hasColl3 = false;
                }
                if (hasColl3) {
                    this.dir = -1;
                } else {
                    var hasColl4: Bool;
                    if (this.dir == -1) {
                        var levelMap: LevelMap = this.owner._level.map;
                        var cellX: Int = Std.int(this.curX / 24.0);
                        var itemData5: Data.Item;
                        if (this.item == null) {
                            itemData5 = null;
                        } else {
                            var item7: tool.InventItem = this.item;
                            itemData5 = (item7.getItemData());
                        }
                        var cx: Int = cellX - Std.int(cast(itemData5.props.width, Float) * 0.5);
                        var cy: Int = Std.int((this.curY - 5.0) / 24.0);
                        hasColl4 = levelMap.hasColl(cx, cy);
                    } else {
                        hasColl4 = false;
                    }
                    if (hasColl4) {
                        this.dir = 1;
                    }
                }
            }
            var noColl: Bool;
            if (this.dir == 1) {
                var levelMap: LevelMap = this.owner._level.map;
                var cx: Int = Std.int(this.curX / 24.0) + this.dir;
                var cy: Int = Std.int((this.curY - 5.0) / 24.0) + 1;
                noColl = !(levelMap.hasColl(cx, cy));
            } else {
                noColl = false;
            }
            if (noColl) {
                this.dir = -1;
            }
            if (this.dir == -1) {
                var levelMap: LevelMap = this.owner._level.map;
                var cx: Int = Std.int(this.curX / 24.0) + this.dir;
                var cy: Int = Std.int((this.curY - 5.0) / 24.0) + 1;
                noColl = !(levelMap.hasColl(cx, cy));
            } else {
                noColl = false;
            }
            if (noColl) {
                this.dir = 1;
            }
            this.dx += this.dir * this.speed;
            this.curX += this.dx;
            var self = this;
            var dx2: Float = self.dx;
            var itemData6: Data.Item;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item8: tool.InventItem = this.item;
                itemData6 = (item8.getItemData());
            }
            self.dx = dx2 * cast(itemData6.props.frict, Float);
            this.area.setAbsolutePos(this.curX, this.curY - this.area.heiPx * 0.5);
        }
        for (e in this.owner._level.getEntities(en.Bullet)) {
            var area2: tool.Area = this.area;
            var flag3: Bool;
            if (e.life <= 0 || e.destroyed) {
                flag3 = false;
            } else {
                if (e.useRectHitbox) {
                    if (area2.isCircle) {
                        var hit: Float;
                        if (area2.relativeTo == null) {
                            hit = area2.x;
                        } else {
                            var hit0Relativeto: Entity = area2.relativeTo;
                            hit = hit0Relativeto.getFootX() + area2.x * area2.relativeTo.dir;
                        }
                        var hit2: Bool;
                        if (hit >= e.getFootX() - e.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var hit3: Float;
                            if (area2.relativeTo == null) {
                                hit3 = area2.x;
                            } else {
                                var hit0Relativeto2: Entity = area2.relativeTo;
                                hit3 = hit0Relativeto2.getFootX() + area2.x * area2.relativeTo.dir;
                            }
                            hit2 = hit3 < e.getFootX() + e.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            hit2 = false;
                        }
                        var hit4: Bool;
                        if (hit2) {
                            var hit5: Float;
                            if (area2.relativeTo == null) {
                                hit5 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto3: Entity = area2.relativeTo;
                                    hit5 = hit0Relativeto3.getFootY() - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var hit0Relativeto4: Entity = area2.relativeTo;
                                    hit5 = hit0Relativeto4.getCenterY() + area2.y;
                                }
                            }
                            hit4 = hit5 >= e.getCenterY() - e.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            hit4 = false;
                        }
                        if (hit4) {
                            var hit6: Float;
                            if (area2.relativeTo == null) {
                                hit6 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto5: Entity = area2.relativeTo;
                                    hit6 = hit0Relativeto5.getFootY() - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var hit0Relativeto6: Entity = area2.relativeTo;
                                    hit6 = hit0Relativeto6.getCenterY() + area2.y;
                                }
                            }
                            flag3 = hit6 < e.getCenterY() + e.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                    } else {
                        var hit7: Float;
                        if (area2.relativeTo == null) {
                            hit7 = area2.x;
                        } else {
                            var hit0Relativeto7: Entity = area2.relativeTo;
                            hit7 = hit0Relativeto7.getFootX() + area2.x * area2.relativeTo.dir;
                        }
                        var hit8: Bool;
                        if (hit7 >= e.getFootX() - e.radius - area2.widPx * 0.5) {
                            var hit9: Float;
                            if (area2.relativeTo == null) {
                                hit9 = area2.x;
                            } else {
                                var hit0Relativeto8: Entity = area2.relativeTo;
                                hit9 = hit0Relativeto8.getFootX() + area2.x * area2.relativeTo.dir;
                            }
                            hit8 = hit9 < e.getFootX() + e.radius + area2.widPx * 0.5;
                        } else {
                            hit8 = false;
                        }
                        var hit10: Bool;
                        if (hit8) {
                            var hit11: Float;
                            if (area2.relativeTo == null) {
                                hit11 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto9: Entity = area2.relativeTo;
                                    hit11 = hit0Relativeto9.getFootY() - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var hit0Relativeto10: Entity = area2.relativeTo;
                                    hit11 = hit0Relativeto10.getCenterY() + area2.y;
                                }
                            }
                            hit10 = hit11 >= e.getCenterY() - e.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            hit10 = false;
                        }
                        if (hit10) {
                            var hit12: Float;
                            if (area2.relativeTo == null) {
                                hit12 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto11: Entity = area2.relativeTo;
                                    hit12 = hit0Relativeto11.getFootY() - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var hit0Relativeto12: Entity = area2.relativeTo;
                                    hit12 = hit0Relativeto12.getCenterY() + area2.y;
                                }
                            }
                            flag3 = hit12 < e.getCenterY() + e.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            flag3 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var hit13: Float;
                        if (area2.relativeTo == null) {
                            hit13 = area2.x;
                        } else {
                            var hit0Relativeto13: Entity = area2.relativeTo;
                            hit13 = hit0Relativeto13.getFootX() + area2.x * area2.relativeTo.dir;
                        }
                        var hit14: Float;
                        if (area2.relativeTo == null) {
                            hit14 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var hit0Relativeto14: Entity = area2.relativeTo;
                                hit14 = hit0Relativeto14.getFootY() - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var hit0Relativeto15: Entity = area2.relativeTo;
                                hit14 = hit0Relativeto15.getCenterY() + area2.y;
                            }
                        }
                        var hit15: Float = e.getFootX();
                        var hit16: Float = e.getCenterY();
                        flag3 = (hit13 - hit15) * (hit13 - hit15) + (hit14 - hit16) * (hit14 - hit16) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var hit17: Float;
                        if (area2.relativeTo == null) {
                            hit17 = area2.x;
                        } else {
                            var hit0Relativeto16: Entity = area2.relativeTo;
                            hit17 = hit0Relativeto16.getFootX() + area2.x * area2.relativeTo.dir;
                        }
                        var hit18: Bool;
                        if (e.getFootX() >= hit17 - area2.widPx * 0.5 - e.radius * 0.75) {
                            var hit19: Float;
                            if (area2.relativeTo == null) {
                                hit19 = area2.x;
                            } else {
                                var hit0Relativeto17: Entity = area2.relativeTo;
                                hit19 = hit0Relativeto17.getFootX() + area2.x * area2.relativeTo.dir;
                            }
                            hit18 = e.getFootX() < hit19 + area2.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            hit18 = false;
                        }
                        var hit20: Bool;
                        if (hit18) {
                            var hit21: Float;
                            if (area2.relativeTo == null) {
                                hit21 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto18: Entity = area2.relativeTo;
                                    hit21 = hit0Relativeto18.getFootY() - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var hit0Relativeto19: Entity = area2.relativeTo;
                                    hit21 = hit0Relativeto19.getCenterY() + area2.y;
                                }
                            }
                            hit20 = e.getCenterY() >= hit21 - area2.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            hit20 = false;
                        }
                        if (hit20) {
                            var hit22: Float;
                            if (area2.relativeTo == null) {
                                hit22 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto20: Entity = area2.relativeTo;
                                    hit22 = hit0Relativeto20.getFootY() - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var hit0Relativeto21: Entity = area2.relativeTo;
                                    hit22 = hit0Relativeto21.getCenterY() + area2.y;
                                }
                            }
                            flag3 = e.getCenterY() < hit22 + area2.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag3 = false;
                        }
                    }
                }
            }
            if (flag3 && Std.is(e, en.bu.Shark) && (cast e : en.bu.Shark).sharknadoed == false) {
                this.sharknado = true;
                var hero: en.Hero = (cast this.owner : en.Hero);
                var shark: en.bu.Shark = (cast e : en.bu.Shark);
                shark.sharknadoed = true;
                var sharkW: tool.Weapon = hero.weaponsManager.findInMain(tool.weap.Shark);
                if (sharkW != null) {
                    var cd2 = this.cd;
                    cd2.setF("waitForShark", 0.8 * this.cd.baseFps, false);
                    var i: Int = 0;
                    var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                    var get3: Dynamic = dataTruelle.byId.get("SharkTornado");
                    var get2: Data.Truelle = get3;
                    var dyn: Dynamic = get2.value0[0];
                    var dyn2: Int = cast(dyn, Int);
                    while (i < dyn2) {
                        i++;
                        this.spawnShark(sharkW);
                    }
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var frames: Float = this.tickRate * this.cd.baseFps;
        var flag4: Bool;
        if (cd4.has("tick")) {
            flag4 = true;
        } else {
            cd4.setF("tick", frames, false);
            flag4 = false;
        }
        if (!flag4) {
            var owner5: Entity = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner5._team == null) {
                e = null;
            } else {
                var team: tool.Team = owner5._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity = e.next();
                var flag5: Bool;
                if (e2.canBeHitBy(this.owner)) {
                    var area3: tool.Area = this.area;
                    if (e2.life <= 0 || e2.destroyed) {
                        flag5 = false;
                    } else {
                        if (e2.useRectHitbox) {
                            if (area3.isCircle) {
                                var hit23: Float;
                                if (area3.relativeTo == null) {
                                    hit23 = area3.x;
                                } else {
                                    var hit1Relativeto: Entity = area3.relativeTo;
                                    hit23 = hit1Relativeto.getFootX() + area3.x * area3.relativeTo.dir;
                                }
                                var hit24: Bool;
                                if (hit23 >= e2.getFootX() - e2.radius - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var hit25: Float;
                                    if (area3.relativeTo == null) {
                                        hit25 = area3.x;
                                    } else {
                                        var hit1Relativeto2: Entity = area3.relativeTo;
                                        hit25 = hit1Relativeto2.getFootX() + area3.x * area3.relativeTo.dir;
                                    }
                                    hit24 = hit25 < e2.getFootX() + e2.radius + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit24 = false;
                                }
                                var hit26: Bool;
                                if (hit24) {
                                    var hit27: Float;
                                    if (area3.relativeTo == null) {
                                        hit27 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto3: Entity = area3.relativeTo;
                                            hit27 = hit1Relativeto3.getFootY() - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var hit1Relativeto4: Entity = area3.relativeTo;
                                            hit27 = hit1Relativeto4.getCenterY() + area3.y;
                                        }
                                    }
                                    hit26 = hit27 >= e2.getCenterY() - e2.hei * 0.5 - area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit26 = false;
                                }
                                if (hit26) {
                                    var hit28: Float;
                                    if (area3.relativeTo == null) {
                                        hit28 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto5: Entity = area3.relativeTo;
                                            hit28 = hit1Relativeto5.getFootY() - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var hit1Relativeto6: Entity = area3.relativeTo;
                                            hit28 = hit1Relativeto6.getCenterY() + area3.y;
                                        }
                                    }
                                    flag5 = hit28 < e2.getCenterY() + e2.hei * 0.5 + area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                var hit29: Float;
                                if (area3.relativeTo == null) {
                                    hit29 = area3.x;
                                } else {
                                    var hit1Relativeto7: Entity = area3.relativeTo;
                                    hit29 = hit1Relativeto7.getFootX() + area3.x * area3.relativeTo.dir;
                                }
                                var hit30: Bool;
                                if (hit29 >= e2.getFootX() - e2.radius - area3.widPx * 0.5) {
                                    var hit31: Float;
                                    if (area3.relativeTo == null) {
                                        hit31 = area3.x;
                                    } else {
                                        var hit1Relativeto8: Entity = area3.relativeTo;
                                        hit31 = hit1Relativeto8.getFootX() + area3.x * area3.relativeTo.dir;
                                    }
                                    hit30 = hit31 < e2.getFootX() + e2.radius + area3.widPx * 0.5;
                                } else {
                                    hit30 = false;
                                }
                                var hit32: Bool;
                                if (hit30) {
                                    var hit33: Float;
                                    if (area3.relativeTo == null) {
                                        hit33 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto9: Entity = area3.relativeTo;
                                            hit33 = hit1Relativeto9.getFootY() - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var hit1Relativeto10: Entity = area3.relativeTo;
                                            hit33 = hit1Relativeto10.getCenterY() + area3.y;
                                        }
                                    }
                                    hit32 = hit33 >= e2.getCenterY() - e2.hei * 0.5 - area3.heiPx * 0.5;
                                } else {
                                    hit32 = false;
                                }
                                if (hit32) {
                                    var hit34: Float;
                                    if (area3.relativeTo == null) {
                                        hit34 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto11: Entity = area3.relativeTo;
                                            hit34 = hit1Relativeto11.getFootY() - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var hit1Relativeto12: Entity = area3.relativeTo;
                                            hit34 = hit1Relativeto12.getCenterY() + area3.y;
                                        }
                                    }
                                    flag5 = hit34 < e2.getCenterY() + e2.hei * 0.5 + area3.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                            }
                        } else {
                            if (area3.isCircle) {
                                var hit35: Float;
                                if (area3.relativeTo == null) {
                                    hit35 = area3.x;
                                } else {
                                    var hit1Relativeto13: Entity = area3.relativeTo;
                                    hit35 = hit1Relativeto13.getFootX() + area3.x * area3.relativeTo.dir;
                                }
                                var hit36: Float;
                                if (area3.relativeTo == null) {
                                    hit36 = area3.y;
                                } else {
                                    if (area3.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto14: Entity = area3.relativeTo;
                                        hit36 = hit1Relativeto14.getFootY() - area3.relativeTo.hei * 0.5 + area3.y;
                                    } else {
                                        var hit1Relativeto15: Entity = area3.relativeTo;
                                        hit36 = hit1Relativeto15.getCenterY() + area3.y;
                                    }
                                }
                                var hit37: Float = e2.getFootX();
                                var hit38: Float = e2.getCenterY();
                                flag5 = (hit35 - hit37) * (hit35 - hit37) + (hit36 - hit38) * (hit36 - hit38) <= (area3.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (area3.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                            } else {
                                var hit39: Float;
                                if (area3.relativeTo == null) {
                                    hit39 = area3.x;
                                } else {
                                    var hit1Relativeto16: Entity = area3.relativeTo;
                                    hit39 = hit1Relativeto16.getFootX() + area3.x * area3.relativeTo.dir;
                                }
                                var hit40: Bool;
                                if (e2.getFootX() >= hit39 - area3.widPx * 0.5 - e2.radius * 0.75) {
                                    var hit41: Float;
                                    if (area3.relativeTo == null) {
                                        hit41 = area3.x;
                                    } else {
                                        var hit1Relativeto17: Entity = area3.relativeTo;
                                        hit41 = hit1Relativeto17.getFootX() + area3.x * area3.relativeTo.dir;
                                    }
                                    hit40 = e2.getFootX() < hit41 + area3.widPx * 0.5 + e2.radius * 0.75;
                                } else {
                                    hit40 = false;
                                }
                                var hit42: Bool;
                                if (hit40) {
                                    var hit43: Float;
                                    if (area3.relativeTo == null) {
                                        hit43 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto18: Entity = area3.relativeTo;
                                            hit43 = hit1Relativeto18.getFootY() - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var hit1Relativeto19: Entity = area3.relativeTo;
                                            hit43 = hit1Relativeto19.getCenterY() + area3.y;
                                        }
                                    }
                                    hit42 = e2.getCenterY() >= hit43 - area3.heiPx * 0.5 - e2.radius * 0.75;
                                } else {
                                    hit42 = false;
                                }
                                if (hit42) {
                                    var hit44: Float;
                                    if (area3.relativeTo == null) {
                                        hit44 = area3.y;
                                    } else {
                                        if (area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto20: Entity = area3.relativeTo;
                                            hit44 = hit1Relativeto20.getFootY() - area3.relativeTo.hei * 0.5 + area3.y;
                                        } else {
                                            var hit1Relativeto21: Entity = area3.relativeTo;
                                            hit44 = hit1Relativeto21.getCenterY() + area3.y;
                                        }
                                    }
                                    flag5 = e2.getCenterY() < hit44 + area3.heiPx * 0.5 + e2.radius * 0.75;
                                } else {
                                    flag5 = false;
                                }
                            }
                        }
                    }
                } else {
                    flag5 = false;
                }
                var hasColl4: Bool;
                if (flag5) {
                    var cellX: Int = Std.int(this.curX / 24.0);
                    hasColl4 = e2.sightCheckCase(cellX, Std.int((this.curY - 5.0) / 24.0) - 2, (null:Null<Int>));
                } else {
                    hasColl4 = false;
                }
                if (hasColl4) {
                    var owner6: Entity = this.owner;
                    var item9: tool.InventItem = this.item;
                    var itemData7: Data.Item;
                    if (this.item == null) {
                        itemData7 = null;
                    } else {
                        var item10: tool.InventItem = this.item;
                        itemData7 = (item10.getItemData());
                    }
                    var propsDps: Dynamic = itemData7.props.dps;
                    var propsDps2: Float = Const.toFloat(propsDps);
                    var itemData8: Data.Item;
                    if (this.item == null) {
                        itemData8 = null;
                    } else {
                        var item11: tool.InventItem = this.item;
                        itemData8 = (item11.getItemData());
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, propsDps2 * cast(itemData8.props.tick, Float));
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e2);
                    if (a.isSuccess()) {
                        this.dx *= 0.4;
                        var dir: Int;
                        dir = this.dir;
                        var itemData9: Data.Item;
                        if (this.item == null) {
                            itemData9 = null;
                        } else {
                            var item12: tool.InventItem = this.item;
                            itemData9 = (item12.getItemData());
                        }
                        var dir3: Float = dir;
                        var propsBump: Float = cast(itemData9.props.bump, Float);
                        e2.bump(dir3 * propsBump * (0.75 + Math.random() * 0.25), 0.0, null);
                    }
                }
            }
        }
        var cd5: tool.Cooldown = this.cd;
        var frames2: Float = this.tickRate * 2.0 * this.cd.baseFps;
        var flag7: Bool;
        if (cd5.has("tickRepel")) {
            flag7 = true;
        } else {
            cd5.setF("tickRepel", frames2, false);
            flag7 = false;
        }
        if (!flag7) {
            for (e in this.owner._level.getEntities(en.Bullet)) {
                var area4: tool.Area = this.area;
                var flag8: Bool;
                if (e.life <= 0 || e.destroyed) {
                    flag8 = false;
                } else {
                    if (e.useRectHitbox) {
                        if (area4.isCircle) {
                            var hit45: Float;
                            if (area4.relativeTo == null) {
                                hit45 = area4.x;
                            } else {
                                var hit2Relativeto: Entity = area4.relativeTo;
                                hit45 = hit2Relativeto.getFootX() + area4.x * area4.relativeTo.dir;
                            }
                            var hit46: Bool;
                            if (hit45 >= e.getFootX() - e.radius - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var hit47: Float;
                                if (area4.relativeTo == null) {
                                    hit47 = area4.x;
                                } else {
                                    var hit2Relativeto2: Entity = area4.relativeTo;
                                    hit47 = hit2Relativeto2.getFootX() + area4.x * area4.relativeTo.dir;
                                }
                                hit46 = hit47 < e.getFootX() + e.radius + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit46 = false;
                            }
                            var hit48: Bool;
                            if (hit46) {
                                var hit49: Float;
                                if (area4.relativeTo == null) {
                                    hit49 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto3: Entity = area4.relativeTo;
                                        hit49 = hit2Relativeto3.getFootY() - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var hit2Relativeto4: Entity = area4.relativeTo;
                                        hit49 = hit2Relativeto4.getCenterY() + area4.y;
                                    }
                                }
                                hit48 = hit49 >= e.getCenterY() - e.hei * 0.5 - area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit48 = false;
                            }
                            if (hit48) {
                                var hit50: Float;
                                if (area4.relativeTo == null) {
                                    hit50 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto5: Entity = area4.relativeTo;
                                        hit50 = hit2Relativeto5.getFootY() - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var hit2Relativeto6: Entity = area4.relativeTo;
                                        hit50 = hit2Relativeto6.getCenterY() + area4.y;
                                    }
                                }
                                flag8 = hit50 < e.getCenterY() + e.hei * 0.5 + area4.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag8 = false;
                            }
                        } else {
                            var hit51: Float;
                            if (area4.relativeTo == null) {
                                hit51 = area4.x;
                            } else {
                                var hit2Relativeto7: Entity = area4.relativeTo;
                                hit51 = hit2Relativeto7.getFootX() + area4.x * area4.relativeTo.dir;
                            }
                            var hit52: Bool;
                            if (hit51 >= e.getFootX() - e.radius - area4.widPx * 0.5) {
                                var hit53: Float;
                                if (area4.relativeTo == null) {
                                    hit53 = area4.x;
                                } else {
                                    var hit2Relativeto8: Entity = area4.relativeTo;
                                    hit53 = hit2Relativeto8.getFootX() + area4.x * area4.relativeTo.dir;
                                }
                                hit52 = hit53 < e.getFootX() + e.radius + area4.widPx * 0.5;
                            } else {
                                hit52 = false;
                            }
                            var hit54: Bool;
                            if (hit52) {
                                var hit55: Float;
                                if (area4.relativeTo == null) {
                                    hit55 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto9: Entity = area4.relativeTo;
                                        hit55 = hit2Relativeto9.getFootY() - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var hit2Relativeto10: Entity = area4.relativeTo;
                                        hit55 = hit2Relativeto10.getCenterY() + area4.y;
                                    }
                                }
                                hit54 = hit55 >= e.getCenterY() - e.hei * 0.5 - area4.heiPx * 0.5;
                            } else {
                                hit54 = false;
                            }
                            if (hit54) {
                                var hit56: Float;
                                if (area4.relativeTo == null) {
                                    hit56 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto11: Entity = area4.relativeTo;
                                        hit56 = hit2Relativeto11.getFootY() - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var hit2Relativeto12: Entity = area4.relativeTo;
                                        hit56 = hit2Relativeto12.getCenterY() + area4.y;
                                    }
                                }
                                flag8 = hit56 < e.getCenterY() + e.hei * 0.5 + area4.heiPx * 0.5;
                            } else {
                                flag8 = false;
                            }
                        }
                    } else {
                        if (area4.isCircle) {
                            var hit57: Float;
                            if (area4.relativeTo == null) {
                                hit57 = area4.x;
                            } else {
                                var hit2Relativeto13: Entity = area4.relativeTo;
                                hit57 = hit2Relativeto13.getFootX() + area4.x * area4.relativeTo.dir;
                            }
                            var hit58: Float;
                            if (area4.relativeTo == null) {
                                hit58 = area4.y;
                            } else {
                                if (area4.relativeTo.affects[0].length > 0) {
                                    var hit2Relativeto14: Entity = area4.relativeTo;
                                    hit58 = hit2Relativeto14.getFootY() - area4.relativeTo.hei * 0.5 + area4.y;
                                } else {
                                    var hit2Relativeto15: Entity = area4.relativeTo;
                                    hit58 = hit2Relativeto15.getCenterY() + area4.y;
                                }
                            }
                            var hit59: Float = e.getFootX();
                            var hit60: Float = e.getCenterY();
                            flag8 = (hit57 - hit59) * (hit57 - hit59) + (hit58 - hit60) * (hit58 - hit60) <= (area4.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area4.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var hit61: Float;
                            if (area4.relativeTo == null) {
                                hit61 = area4.x;
                            } else {
                                var hit2Relativeto16: Entity = area4.relativeTo;
                                hit61 = hit2Relativeto16.getFootX() + area4.x * area4.relativeTo.dir;
                            }
                            var hit62: Bool;
                            if (e.getFootX() >= hit61 - area4.widPx * 0.5 - e.radius * 0.75) {
                                var hit63: Float;
                                if (area4.relativeTo == null) {
                                    hit63 = area4.x;
                                } else {
                                    var hit2Relativeto17: Entity = area4.relativeTo;
                                    hit63 = hit2Relativeto17.getFootX() + area4.x * area4.relativeTo.dir;
                                }
                                hit62 = e.getFootX() < hit63 + area4.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                hit62 = false;
                            }
                            var hit64: Bool;
                            if (hit62) {
                                var hit65: Float;
                                if (area4.relativeTo == null) {
                                    hit65 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto18: Entity = area4.relativeTo;
                                        hit65 = hit2Relativeto18.getFootY() - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var hit2Relativeto19: Entity = area4.relativeTo;
                                        hit65 = hit2Relativeto19.getCenterY() + area4.y;
                                    }
                                }
                                hit64 = e.getCenterY() >= hit65 - area4.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                hit64 = false;
                            }
                            if (hit64) {
                                var hit66: Float;
                                if (area4.relativeTo == null) {
                                    hit66 = area4.y;
                                } else {
                                    if (area4.relativeTo.affects[0].length > 0) {
                                        var hit2Relativeto20: Entity = area4.relativeTo;
                                        hit66 = hit2Relativeto20.getFootY() - area4.relativeTo.hei * 0.5 + area4.y;
                                    } else {
                                        var hit2Relativeto21: Entity = area4.relativeTo;
                                        hit66 = hit2Relativeto21.getCenterY() + area4.y;
                                    }
                                }
                                flag8 = e.getCenterY() < hit66 + area4.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                        }
                    }
                }
                if (flag8 && this.owner.isOpponent(e)) {
                    e.block(true);
                }
            }
            for (e2 in this.owner._level.getEntities(en.Grenade)) {
                var area5: tool.Area = this.area;
                var flag9: Bool;
                if (e2.life <= 0 || e2.destroyed) {
                    flag9 = false;
                } else {
                    if (e2.useRectHitbox) {
                        if (area5.isCircle) {
                            var hit67: Float;
                            if (area5.relativeTo == null) {
                                hit67 = area5.x;
                            } else {
                                var hit3Relativeto: Entity = area5.relativeTo;
                                hit67 = hit3Relativeto.getFootX() + area5.x * area5.relativeTo.dir;
                            }
                            var hit68: Bool;
                            if (hit67 >= e2.getFootX() - e2.radius - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var hit69: Float;
                                if (area5.relativeTo == null) {
                                    hit69 = area5.x;
                                } else {
                                    var hit3Relativeto2: Entity = area5.relativeTo;
                                    hit69 = hit3Relativeto2.getFootX() + area5.x * area5.relativeTo.dir;
                                }
                                hit68 = hit69 < e2.getFootX() + e2.radius + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit68 = false;
                            }
                            var hit70: Bool;
                            if (hit68) {
                                var hit71: Float;
                                if (area5.relativeTo == null) {
                                    hit71 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var hit3Relativeto3: Entity = area5.relativeTo;
                                        hit71 = hit3Relativeto3.getFootY() - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var hit3Relativeto4: Entity = area5.relativeTo;
                                        hit71 = hit3Relativeto4.getCenterY() + area5.y;
                                    }
                                }
                                hit70 = hit71 >= e2.getCenterY() - e2.hei * 0.5 - area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit70 = false;
                            }
                            if (hit70) {
                                var hit72: Float;
                                if (area5.relativeTo == null) {
                                    hit72 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var hit3Relativeto5: Entity = area5.relativeTo;
                                        hit72 = hit3Relativeto5.getFootY() - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var hit3Relativeto6: Entity = area5.relativeTo;
                                        hit72 = hit3Relativeto6.getCenterY() + area5.y;
                                    }
                                }
                                flag9 = hit72 < e2.getCenterY() + e2.hei * 0.5 + area5.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                        } else {
                            var hit73: Float;
                            if (area5.relativeTo == null) {
                                hit73 = area5.x;
                            } else {
                                var hit3Relativeto7: Entity = area5.relativeTo;
                                hit73 = hit3Relativeto7.getFootX() + area5.x * area5.relativeTo.dir;
                            }
                            var hit74: Bool;
                            if (hit73 >= e2.getFootX() - e2.radius - area5.widPx * 0.5) {
                                var hit75: Float;
                                if (area5.relativeTo == null) {
                                    hit75 = area5.x;
                                } else {
                                    var hit3Relativeto8: Entity = area5.relativeTo;
                                    hit75 = hit3Relativeto8.getFootX() + area5.x * area5.relativeTo.dir;
                                }
                                hit74 = hit75 < e2.getFootX() + e2.radius + area5.widPx * 0.5;
                            } else {
                                hit74 = false;
                            }
                            var hit76: Bool;
                            if (hit74) {
                                var hit77: Float;
                                if (area5.relativeTo == null) {
                                    hit77 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var hit3Relativeto9: Entity = area5.relativeTo;
                                        hit77 = hit3Relativeto9.getFootY() - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var hit3Relativeto10: Entity = area5.relativeTo;
                                        hit77 = hit3Relativeto10.getCenterY() + area5.y;
                                    }
                                }
                                hit76 = hit77 >= e2.getCenterY() - e2.hei * 0.5 - area5.heiPx * 0.5;
                            } else {
                                hit76 = false;
                            }
                            if (hit76) {
                                var hit78: Float;
                                if (area5.relativeTo == null) {
                                    hit78 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var hit3Relativeto11: Entity = area5.relativeTo;
                                        hit78 = hit3Relativeto11.getFootY() - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var hit3Relativeto12: Entity = area5.relativeTo;
                                        hit78 = hit3Relativeto12.getCenterY() + area5.y;
                                    }
                                }
                                flag9 = hit78 < e2.getCenterY() + e2.hei * 0.5 + area5.heiPx * 0.5;
                            } else {
                                flag9 = false;
                            }
                        }
                    } else {
                        if (area5.isCircle) {
                            var hit79: Float;
                            if (area5.relativeTo == null) {
                                hit79 = area5.x;
                            } else {
                                var hit3Relativeto13: Entity = area5.relativeTo;
                                hit79 = hit3Relativeto13.getFootX() + area5.x * area5.relativeTo.dir;
                            }
                            var hit80: Float;
                            if (area5.relativeTo == null) {
                                hit80 = area5.y;
                            } else {
                                if (area5.relativeTo.affects[0].length > 0) {
                                    var hit3Relativeto14: Entity = area5.relativeTo;
                                    hit80 = hit3Relativeto14.getFootY() - area5.relativeTo.hei * 0.5 + area5.y;
                                } else {
                                    var hit3Relativeto15: Entity = area5.relativeTo;
                                    hit80 = hit3Relativeto15.getCenterY() + area5.y;
                                }
                            }
                            var hit81: Float = e2.getFootX();
                            var hit82: Float = e2.getCenterY();
                            flag9 = (hit79 - hit81) * (hit79 - hit81) + (hit80 - hit82) * (hit80 - hit82) <= (area5.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (area5.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                        } else {
                            var hit83: Float;
                            if (area5.relativeTo == null) {
                                hit83 = area5.x;
                            } else {
                                var hit3Relativeto16: Entity = area5.relativeTo;
                                hit83 = hit3Relativeto16.getFootX() + area5.x * area5.relativeTo.dir;
                            }
                            var hit84: Bool;
                            if (e2.getFootX() >= hit83 - area5.widPx * 0.5 - e2.radius * 0.75) {
                                var hit85: Float;
                                if (area5.relativeTo == null) {
                                    hit85 = area5.x;
                                } else {
                                    var hit3Relativeto17: Entity = area5.relativeTo;
                                    hit85 = hit3Relativeto17.getFootX() + area5.x * area5.relativeTo.dir;
                                }
                                hit84 = e2.getFootX() < hit85 + area5.widPx * 0.5 + e2.radius * 0.75;
                            } else {
                                hit84 = false;
                            }
                            var hit86: Bool;
                            if (hit84) {
                                var hit87: Float;
                                if (area5.relativeTo == null) {
                                    hit87 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var hit3Relativeto18: Entity = area5.relativeTo;
                                        hit87 = hit3Relativeto18.getFootY() - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var hit3Relativeto19: Entity = area5.relativeTo;
                                        hit87 = hit3Relativeto19.getCenterY() + area5.y;
                                    }
                                }
                                hit86 = e2.getCenterY() >= hit87 - area5.heiPx * 0.5 - e2.radius * 0.75;
                            } else {
                                hit86 = false;
                            }
                            if (hit86) {
                                var hit88: Float;
                                if (area5.relativeTo == null) {
                                    hit88 = area5.y;
                                } else {
                                    if (area5.relativeTo.affects[0].length > 0) {
                                        var hit3Relativeto20: Entity = area5.relativeTo;
                                        hit88 = hit3Relativeto20.getFootY() - area5.relativeTo.hei * 0.5 + area5.y;
                                    } else {
                                        var hit3Relativeto21: Entity = area5.relativeTo;
                                        hit88 = hit3Relativeto21.getCenterY() + area5.y;
                                    }
                                }
                                flag9 = e2.getCenterY() < hit88 + area5.heiPx * 0.5 + e2.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                        }
                    }
                }
                if (flag9 && this.owner.isOpponent(e2)) {
                    e2.counter(this.item, this.tier, false);
                }
            }
        }
    }

    public function spawnShark(sharkW: tool.Weapon): en.bu.Shark {
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(sharkW, null);
        var inf: Data.Item = (sharkW.item.getItemData());
        var sharknadoInf = Data.truelle.byId.get("SharkTornado");
        var owner: Entity = this.owner;
        var value: Float = -Math.PI / 3.0;
        var value2: Float = -Math.PI + Math.PI / 3.0;
        var ang: Float = value + Math.random() * (value2 - value);
        var dyn: Float = cast(sharknadoInf.value1[0], Float);
        var dyn2: Float = cast(sharknadoInf.value1[1], Float);
        var b: en.bu.Shark = new en.bu.Shark(owner, atk, ang, dyn + Math.random() * (dyn2 - dyn));
        b.init();
        b.sharknadoed = true;
        b.setPosPixel(this.curX + (-48.0 + Math.random() * 96.0), this.curY - (50.0 + Math.random() * 100.0));
        return b;
    }
}
