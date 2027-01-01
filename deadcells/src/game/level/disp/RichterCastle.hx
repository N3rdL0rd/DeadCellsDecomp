// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoFlags;
import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.DookuCastle;

class RichterCastle extends DookuCastle {
    public function new(p: pr.Level, map: LevelMap) {
        super(p, map);
        Assets.loadAtlas(DynamicLoadAtlas.FxMedusa);
        this.level.scroller.vignetteAmount = Const.value0("RichterModeVignettingPower");
        this.level.scroller.vignetteIsAnimated = true;
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxMedusa);
        this.level.scroller.vignetteAmount = 0.0;
        this.level.scroller.vignetteIsAnimated = false;
    }

    public override function addTorch(px: Float, py: Float, back: h2d.Tile, checkWallUsed: Bool = true): Void {
    }

    public function addVaniaTorch(px: Float, py: Float, customId: String): Void {
        var lmap2: LevelMap = this.lmap;
        var n: Int = Std.int(px / 24.0);
        var n2: Int = Std.int(py / 24.0) - 1;
        var decoGrid: Int = (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei ? lmap2.decoGrid[n + n2 * lmap2.wid] : 0);
        if (DecoFlags.has(decoGrid, Collision)) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var n3: Int = Std.int(px / 24.0);
        var n4: Int = Std.int(py / 24.0) - 1;
        var decoGrid4: Int = (n3 >= 0 && n3 < lmap3.wid && n4 >= 0 && n4 < lmap3.hei ? lmap3.decoGrid[n3 + n4 * lmap3.wid] : 0);
        if (DecoFlags.has(decoGrid4, Ladder)) {
            return;
        }
        var px2: Int = Std.int(px);
        var py2: Int = Std.int(py);
        (new en.VaniaTorch(this.level, px2, py2, customId)).init();
        var lmap4: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var n5: Int = Std.int(px2 / 24) - 1;
        var n6: Int = Std.int(py2 / 24) - 3;
        var ctlLimitvar26 = 5;
        for (i in 0...ctlLimitvar26) {
            var ctlLimitvar29 = 3;
            for (i2 in 0...ctlLimitvar29) {
                var idx: Int = n5 + i2 + (n6 + i) * lmap4.wid;
                var decoGrid2: Array<Int> = lmap4.decoGrid;
                var n8: Int = 1 << Type.enumIndex(wallUsed);
                var ctlCell1385 = decoGrid2[idx];
                decoGrid2[idx] = ctlCell1385 | n8;
            }
        }
        var lmap5: LevelMap = this.lmap;
        var noDeco: DecoFlag = DecoFlag.NoDeco;
        var n9: Int = Std.int(px2 / 24) - 1;
        var n10: Int = Std.int(py2 / 24) - 3;
        var ctlLimitvar113 = 5;
        for (i3 in 0...ctlLimitvar113) {
            var ctlLimitvar116 = 3;
            for (i4 in 0...ctlLimitvar116) {
                var idx: Int = n9 + i4 + (n10 + i3) * lmap5.wid;
                var decoGrid3: Array<Int> = lmap5.decoGrid;
                var n12: Int = 1 << Type.enumIndex(noDeco);
                var ctlCell2032 = decoGrid3[idx];
                decoGrid3[idx] = ctlCell2032 | n12;
            }
        }
        this.level.lAudio.addAmbientPoint(hxd.Res.sfx.env.torch_loop1, px2, py2, 0.1);
    }

    public override function renderCustomDeco(r: Room): Void {
        super.renderCustomDeco(r);
        var m: Marker = null;
        var mcx: Int;
        var mcy: Int;
        for (m2 in r.getMarkersOfType("CustomDeco")) {
            m = m2;
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            if (StringTools.startsWith(m.customId, "torch")) {
                this.addVaniaTorch(Std.int((mcx + m.xr) * 24.0), Std.int((mcy + m.yr + 2.0) * 24.0), m.customId);
            }
        }
        for (m in r.getMarkersOfType("ForcedMob")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            if (m.mobId == "HauntedArmor") {
                var z: DecoZone = new DecoZone(null, null, null, null);
                z.xmin = mcx - 3;
                z.xmax = mcx + 4;
                z.ymin = mcy - 4;
                z.ymax = mcy + 1;
                z.hasGround = true;
                z.fullRect = true;
                z.init(this.lmap);
                var lmap2: LevelMap = this.lmap;
                var decorated: DecoFlag = DecoFlag.Decorated;
                var zXmin: Int = z.xmin;
                var zYmin: Int = z.ymin;
                var diff: Int = z.xmax - z.xmin;
                var diff2: Int = z.ymax - z.ymin;
                for (i in 0...diff2) {
                    for (i2 in 0...diff) {
                        var idx: Int = zXmin + i2 + (zYmin + i) * lmap2.wid;
                        var decoGrid: Array<Int>;
                        decoGrid = lmap2.decoGrid;
                        var n4: Int = 1 << Type.enumIndex(decorated);
                        var varrmw: Int = decoGrid[idx];
                        decoGrid[idx] = varrmw | n4;
                    }
                }
                var lmap3: LevelMap = this.lmap;
                var decoGrid3: Int = (mcx >= 0 && mcx < lmap3.wid && mcy >= 0 && mcy < lmap3.hei ? lmap3.decoGrid[mcx + mcy * lmap3.wid] : 0);
                super.addAlcoves(z, DecoFlags.has(decoGrid3, BgWallHole));
            }
        }
    }

    public override function addSmallWindows(z: DecoZone): Void {
    }

    public override function placeWindow(cx: Int, cy: Int, hei: Int, wid: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int, abortFlags: Null<Int>): Void {
        super.placeWindow(cx, cy, hei, wid, nameBot, botHei, nameMid, midHei, nameTop, topHei, abortFlags);
        var lmap2: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        for (i in 0...hei) {
            for (i2 in 0...wid) {
                var idx: Int = cx + i2 + (cy + i) * lmap2.wid;
                var decoGrid2: Array<Int> = lmap2.decoGrid;
                var n2: Int = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int = decoGrid2[idx];
                decoGrid2[idx] = varrmw | n2;
            }
        }
        var lmap3: LevelMap = this.lmap;
        var noDeco: DecoFlag = DecoFlag.NoDeco;
        for (i3 in 0...hei) {
            for (i4 in 0...wid) {
                var idx: Int = cx + i4 + (cy + i3) * lmap3.wid;
                var decoGrid3: Array<Int> = lmap3.decoGrid;
                var n4: Int = 1 << Type.enumIndex(noDeco);
                var varrmw: Int = decoGrid3[idx];
                decoGrid3[idx] = varrmw | n4;
            }
        }
    }
}
