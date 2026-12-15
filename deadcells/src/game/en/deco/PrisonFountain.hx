// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
class PrisonFountain extends en.Deco {
    public static var __eclids: Array<Int> = [43515, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.PrisonFountain);

    public var waters: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>;
    public var waterSurfaceY: Float;

    public function new(lvl: pr.Level, cx: Int, cy: Int, dir: Int, xr: Float, yr: Null<Float> = 0.5) {
        var var14: Room;
        var var15: LevelMap;
        var var37: LevelMap;
        var var17: Int;
        var var22: Bool;
        var var23: SpotFlags;
        var var43: Int;
        var var20: LevelMap;
        super(lvl, cx, cy);
        this.xr = xr;
        this.yr = cast(yr, Float);
        var var10: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var10) {
            this.onDirChange(var10);
        }
        this.dir = var10;
        if (this._level == null) {
            var14 = null;
        } else {
            if (this._level == null) {
                var15 = null;
            } else {
                var15 = this._level.map;
            }
            var14 = var15.getRoomAt(this.cx, this.cy);
        }
        var var35: Int = var14.y + var14.hei;
        for (y in cy...var35) {
            if (this._level == null) {
                var37 = null;
            } else {
                var37 = this._level.map;
            }
            var17 = cx + y * var37.wid;
            if (var17 >= var37.fastSpots.length) {
                var22 = false;
            } else {
                var23 = var37.fastSpots[var17];
                if (var23 != null) {
                    if (31 < 5) {
                        var43 = var23.high;
                    } else {
                        var43 = var23.low;
                    }
                    var22 = var43 & 1 << 5 != 0;
                } else {
                    var22 = false;
                }
            }
            if (var22) {
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                this.waterSurfaceY = var20.getWaterSurfaceY(cx, y);
                break;
            }
        }
    }

    public override function initGfx(): Void {
        var t: h2d.Tile;
        var tWidth: Int;
        var tHeight: Int;
        var bmp: h2d.Bitmap;
        var waters2: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>;
        var var72: { var bmp: h2d.Bitmap; var off: Float; var spd: Float; };
        var var85: Float;
        var var88: Float;
        super.initGfx();
        var var2: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }> = ([] : Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>);
        var2[2] = null;
        this.waters = var2;
        var watersLength: Int = this.waters.length;
        for (i in 0...watersLength) {
            t = (cast hxd.Res.get_loader().loadCache("prisonFountainWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
            tWidth = t.width;
            t.dx = -Std.int(0.5 * t.width);
            tHeight = t.height;
            t.dy = -Std.int(0.0 * t.height);
            t.setSize(t.width, Std.int(this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)));
            bmp = new h2d.Bitmap(t, null);
            bmp.set_tileWrap(true);
            bmp.alpha = (i == 0 ? 0.7 : 0.5);
            this._level.scroller.addChildAt(bmp, Const.DP_ROOM_MAIN);
            waters2 = cast this.waters;
            var72 = cast {};
            var72.bmp = bmp;
            var85 = (this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5) >= 144.0 ? 1.5 : 1.0);
            if (i == 0) {
                var88 = 1.5 + Math.random();
            } else {
                var88 = 1.5 + Math.random() * 0.5;
            }
            var72.spd = var85 * var88;
            var72.off = i * 20 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
            waters2[i] = var72;
        }
        super.initSprite(this._level.slib, "prisonFountain", cast 0, 1.0, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainFrontWalls");
    }

    public override function postUpdate(): Void {
        var eBmp: h2d.Bitmap;
        var var15: pr.Game;
        var ftime3: Float;
        var eBmp2: h2d.Bitmap;
        var var64: pr.Game;
        var ftime2: Float;
        var var67: Float;
        var eBmp3: h2d.Bitmap;
        var var90: Float;
        var var24: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.postUpdate();
        var i: Int = 0;
        for (e in this.waters) {
            eBmp = e.bmp;
            eBmp.posChanged = true;
            eBmp.x = (this.cx + this.xr) * 24.0 - this.dir;
            eBmp.posChanged = true;
            eBmp.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 24.0;
            var15 = pr.Game.ME;
            ftime3 = var15.ftime;
            e.bmp.tile.setPosition(0, Std.int(e.off + var15.ftime * -e.spd));
            eBmp2 = e.bmp;
            var64 = pr.Game.ME;
            ftime2 = var64.ftime;
            var67 = Math.cos(e.off + var64.ftime * 0.1);
            eBmp2.posChanged = true;
            eBmp2.scaleX = 1.0 + 0.18 * var67;
            eBmp3 = e.bmp;
            var90 = Math.atan2(this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), -this.dir * 2);
            eBmp3.posChanged = true;
            eBmp3.rotation = -1.57 + var90;
            i++;
        }
        var cd2: tool.Cooldown = this.cd;
        var var95: Float = 0.15 * this.cd.baseFps;
        if (cd2.fastCheck.exists(411041792)) {
            var24 = true;
        } else {
            var var102: Float = Math.ffloor(var95 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(411041792);
            if (get2 == null || !(var102 < get2.frames) || !false) {
                if (var102 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var102;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(411041792, var102);
                        cd2.fastCheck.set(411041792, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var24 = false;
        }
        if (!var24) {
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.dir * 2, this.waterSurfaceY);
            this._level.fx.waterSpout((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 24.0, -this.dir, 12300243);
        }
        if (!this.cd.fastCheck.exists(1124073472) && this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5) >= 144.0) {
            var cd3: tool.Cooldown = this.cd;
            var var184: Float = Math.ffloor((0.15 + Math.random() * 0.25) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1124073472);
            if (get3 == null || !(var184 < get3.frames) || !false) {
                if (var184 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var184;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1124073472, var184);
                        cd3.fastCheck.set(1124073472, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0 + Math.random() * 4.0 * (Std.random(2) * 2 - 1) - this.dir * 2, this.waterSurfaceY);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (e in this.waters) {
            e.bmp.set_visible(this.isOnScreen);
        }
    }

    public override function dispose(): Void {
        var eBmp: h2d.Bitmap;
        super.dispose();
        for (e in this.waters) {
            eBmp = e.bmp;
            if (eBmp != null && eBmp.parent != null) {
                eBmp.parent.removeChild(eBmp);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var73: Float;
        var var92: Float;
        var var22: Bool;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1126170624)) {
            var9 = true;
        } else {
            var var28: Float = Math.ffloor(var25 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1126170624);
            if (get2 == null || !(var28 < get2.frames) || !false) {
                if (var28 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var28;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1126170624, var28);
                        cd2.fastCheck.set(1126170624, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if ((e.cy + e.yr) * 24.0 - e.hei * 0.5 >= (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 20.0) {
                    var73 = e.get_headY() + 5.0;
                    if (this.waterSurfaceY >= var73) {
                        var92 = (this.cx + this.xr) * 24.0 - ((e.cx + e.xr) * 24.0 - e.dir * 3);
                        var22 = (var92 < 0.0 ? -var92 : var92) <= 12.0;
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = false;
                }
                if (var22) {
                    this._level.fx.waterShowered((this.cx + this.xr) * 24.0, e.get_headY() + (1.0 + Math.random() * 3.0));
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.PrisonFountain.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.PrisonFountain.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var waterSurfaceY2: Float = this.waterSurfaceY;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), waterSurfaceY2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, waterSurfaceY2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("waterSurfaceY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.PrisonFountain.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.waterSurfaceY = float;
    }
}
