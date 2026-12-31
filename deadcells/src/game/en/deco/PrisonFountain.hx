// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;

class PrisonFountain extends en.Deco {
    public static var __eclids: Array<Int> = [43515, 56110, 38538];

    public var waters: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>;
    @:s public var waterSurfaceY: Float;

    public function new(lvl: pr.Level, cx: Int, cy: Int, dir: Int, xr: Float, yr: Null<Float> = 0.5) {
        super(lvl, cx, cy);
        this.xr = xr;
        this.yr = cast(yr, Float);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var n: Int = roomAt.y + roomAt.hei;
        for (y in cy...n) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            var n2: Int;
            n2 = cx + y * levelMap2.wid;
            var flag: Bool;
            if (n2 >= levelMap2.fastSpots.length) {
                flag = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = levelMap2.fastSpots[n2];
                var spotK: Int = 5;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
            }
            if (flag) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                this.waterSurfaceY = levelMap3.getWaterSurfaceY(cx, y);
                break;
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var bmp: h2d.Bitmap;
        var waters: Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }> = ([] : Array<{ var bmp: h2d.Bitmap; var off: Float; var spd: Float; }>);
        waters[2] = cast null;
        this.waters = waters;
        for (i in 0...this.waters.length) {
            var t: h2d.Tile;
            t = (cast hxd.Res.get_loader().loadCache("prisonFountainWater.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
            t.dx = -Std.int(0.5 * t.width);
            t.dy = -Std.int(0.0 * t.height);
            t.setSize(t.width, Std.int(this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)));
            bmp = new h2d.Bitmap(t, null);
            bmp.set_tileWrap(true);
            bmp.alpha = (i == 0 ? 0.7 : 0.5);
            this._level.scroller.addChildAt(bmp, Const.DP_ROOM_MAIN);
            this.waters[i] = { bmp: bmp, spd: (this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5) >= 144.0 ? 1.5 : 1.0) * (i == 0 ? 1.5 + Math.random() : 1.5 + Math.random() * 0.5), off: i * 20 + Math.random() * 5.0 * (Std.random(2) * 2 - 1) };
        }
        super.initSprite(this._level.slib, "prisonFountain", cast 0, 1.0, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainFrontWalls");
    }

    public override function postUpdate(): Void {
        var eBmp: h2d.Bitmap;
        var me: pr.Game;
        var ftime3: Float;
        var eBmp2: h2d.Bitmap;
        var me2: pr.Game;
        var ftime2: Float;
        var value: Float;
        var eBmp3: h2d.Bitmap;
        var value2: Float;
        super.postUpdate();
        var i: Int = 0;
        for (e in this.waters) {
            eBmp = e.bmp;
            eBmp.x = (this.cx + this.xr) * 24.0 - this.dir;
            eBmp.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 24.0;
            me = pr.Game.ME;
            ftime3 = me.ftime;
            e.bmp.tile.setPosition(0, Std.int(e.off + me.ftime * -e.spd));
            eBmp2 = e.bmp;
            me2 = pr.Game.ME;
            ftime2 = me2.ftime;
            value = Math.cos(e.off + me2.ftime * 0.1);
            eBmp2.scaleX = 1.0 + 0.18 * value;
            eBmp3 = e.bmp;
            value2 = Math.atan2(this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), -this.dir * 2);
            eBmp3.rotation = -1.57 + value2;
            i++;
        }
        if (!this.cd._hasSetF(411041792, 0.15 * this.cd.baseFps, false)) {
            this._level.fx.waterSmallHit((this.cx + this.xr) * 24.0 - this.dir * 2, this.waterSurfaceY);
            this._level.fx.waterSpout((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 24.0, -this.dir, 12300243);
        }
        if (!this.cd.fastCheck.exists(1124073472) && this.waterSurfaceY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5) >= 144.0) {
            var cd3: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd3._setF(1124073472, (0.15 + Math.random() * 0.25) * checkedCooldown.baseFps, false);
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
        super.dispose();
        for (e in this.waters) {
            var eBmp: h2d.Bitmap;
            eBmp = e.bmp;
            if (eBmp != null && eBmp.parent != null) {
                eBmp.parent.removeChild(eBmp);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd._hasSetF(1126170624, 0.1 * this.cd.baseFps, false)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var flag: Bool;
                if ((e.cy + e.yr) * 24.0 - e.hei * 0.5 >= (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 20.0) {
                    var value: Float;
                    value = e.get_headY() + 5.0;
                    if (this.waterSurfaceY >= value) {
                        var value2: Float;
                        value2 = (this.cx + this.xr) * 24.0 - ((e.cx + e.xr) * 24.0 - e.dir * 3);
                        flag = (value2 < 0.0 ? -value2 : value2) <= 12.0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    this._level.fx.waterShowered((this.cx + this.xr) * 24.0, e.get_headY() + (1.0 + Math.random() * 3.0));
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.PrisonFountain.__eclids;
    }
}
