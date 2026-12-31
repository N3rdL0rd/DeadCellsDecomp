// This file has been completely decompiled.
package level.disp;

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
        this.level.scroller.vignetteAmount = 0.3;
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
        if (decoGrid & 64 != 0) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var n3: Int = Std.int(px / 24.0);
        var n4: Int = Std.int(py / 24.0) - 1;
        var decoGrid4: Int = (n3 >= 0 && n3 < lmap3.wid && n4 >= 0 && n4 < lmap3.hei ? lmap3.decoGrid[n3 + n4 * lmap3.wid] : 0);
        if (decoGrid4 & 16384 != 0) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        (new en.VaniaTorch(this.level, px1, py1, customId)).init();
        var lmap4: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var n5: Int = Std.int(px1 / 24) - 1;
        var n6: Int = Std.int(py1 / 24) - 3;
        var ctlLimitvar26 = 5;
        for (i in 0...ctlLimitvar26) {
            var ctlLimitvar29 = 3;
            for (i2 in 0...ctlLimitvar29) {
                var n7: Int;
                n7 = n5 + i2 + (n6 + i) * lmap4.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap4.decoGrid;
                var n8: Int;
                n8 = 1 << Type.enumIndex(wallUsed);
                var ctlCell1385 = decoGrid2[n7];
                decoGrid2[n7] = ctlCell1385 | n8;
            }
        }
        var lmap5: LevelMap = this.lmap;
        var noDeco: DecoFlag = DecoFlag.NoDeco;
        var n9: Int = Std.int(px1 / 24) - 1;
        var n10: Int = Std.int(py1 / 24) - 3;
        var ctlLimitvar113 = 5;
        for (i3 in 0...ctlLimitvar113) {
            var ctlLimitvar116 = 3;
            for (i4 in 0...ctlLimitvar116) {
                var n11: Int;
                n11 = n9 + i4 + (n10 + i3) * lmap5.wid;
                var decoGrid3: Array<Int>;
                decoGrid3 = lmap5.decoGrid;
                var n12: Int;
                n12 = 1 << Type.enumIndex(noDeco);
                var ctlCell2032 = decoGrid3[n11];
                decoGrid3[n11] = ctlCell2032 | n12;
            }
        }
        this.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/torch_loop1.wav", hxd.res.Sound); }) : hxd.res.Sound), px1, py1, 0.1);
    }

    public override function renderCustomDeco(r: Room): Void {
        super.renderCustomDeco(r);
        var m: Marker = null;
        var mcx: Int;
        var mcy: Int;
        for (m_it in r.getMarkersOfType("CustomDeco")) {
            m = m_it;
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
                var z: DecoZone;
                z = new DecoZone(null, null, null, null);
                z.xmin = mcx - 3;
                z.xmax = mcx + 4;
                z.ymin = mcy - 4;
                z.ymax = mcy + 1;
                z.hasGround = true;
                z.fullRect = true;
                z.init(this.lmap);
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var decorated: DecoFlag;
                decorated = DecoFlag.Decorated;
                var zXmin: Int;
                zXmin = z.xmin;
                var zYmin: Int;
                zYmin = z.ymin;
                var n: Int;
                n = z.xmax - z.xmin;
                var n2: Int;
                n2 = z.ymax - z.ymin;
                for (i in 0...n2) {
                    for (i2 in 0...n) {
                        var n3: Int;
                        n3 = zXmin + i2 + (zYmin + i) * lmap2.wid;
                        var decoGrid: Array<Int>;
                        decoGrid = lmap2.decoGrid;
                        var n4: Int;
                        n4 = 1 << Type.enumIndex(decorated);
                        var varrmw: Int;
                        varrmw = decoGrid[n3];
                        decoGrid[n3] = varrmw | n4;
                    }
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var decoGrid3: Int = (mcx >= 0 && mcx < lmap3.wid && mcy >= 0 && mcy < lmap3.hei ? lmap3.decoGrid[mcx + mcy * lmap3.wid] : 0);
                super.addAlcoves(z, decoGrid3 & 16 != 0);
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
                var n: Int;
                n = cx + i2 + (cy + i) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var n2: Int;
                n2 = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int;
                varrmw = decoGrid2[n];
                decoGrid2[n] = varrmw | n2;
            }
        }
        var lmap3: LevelMap = this.lmap;
        var noDeco: DecoFlag = DecoFlag.NoDeco;
        for (i3 in 0...hei) {
            for (i4 in 0...wid) {
                var n3: Int;
                n3 = cx + i4 + (cy + i3) * lmap3.wid;
                var decoGrid3: Array<Int>;
                decoGrid3 = lmap3.decoGrid;
                var n4: Int;
                n4 = 1 << Type.enumIndex(noDeco);
                var varrmw: Int;
                varrmw = decoGrid3[n3];
                decoGrid3[n3] = varrmw | n4;
            }
        }
    }
}
