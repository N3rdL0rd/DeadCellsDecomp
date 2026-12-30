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
        var var6: Int = Std.int(px / 24.0);
        var var45: Int = Std.int(py / 24.0) - 1;
        var var52: Int = (var6 >= 0 && var6 < lmap2.wid && var45 >= 0 && var45 < lmap2.hei ? lmap2.decoGrid[var6 + var45 * lmap2.wid] : 0);
        if (var52 & 64 != 0) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var var60: Int = Std.int(px / 24.0);
        var var65: Int = Std.int(py / 24.0) - 1;
        var var73: Int = (var60 >= 0 && var60 < lmap3.wid && var65 >= 0 && var65 < lmap3.hei ? lmap3.decoGrid[var60 + var65 * lmap3.wid] : 0);
        if (var73 & 16384 != 0) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        (new en.VaniaTorch(this.level, px1, py1, customId)).init();
        var lmap4: LevelMap = this.lmap;
        var var23: DecoFlag = DecoFlag.WallUsed;
        var var82: Int = Std.int(px1 / 24) - 1;
        var var85: Int = Std.int(py1 / 24) - 3;
        var ctlLimitvar26 = 5;
        for (var26 in 0...ctlLimitvar26) {
            var ctlLimitvar29 = 3;
            for (var29 in 0...ctlLimitvar29) {
                var var88: Int;
                var88 = var82 + var29 + (var85 + var26) * lmap4.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap4.decoGrid;
                var var92: Int;
                var92 = 1 << Type.enumIndex(var23);
                var ctlCell1385 = decoGrid2[var88];
                decoGrid2[var88] = ctlCell1385 | var92;
            }
        }
        var lmap5: LevelMap = this.lmap;
        var var102: DecoFlag = DecoFlag.NoDeco;
        var var106: Int = Std.int(px1 / 24) - 1;
        var var110: Int = Std.int(py1 / 24) - 3;
        var ctlLimitvar113 = 5;
        for (var113 in 0...ctlLimitvar113) {
            var ctlLimitvar116 = 3;
            for (var116 in 0...ctlLimitvar116) {
                var var121: Int;
                var121 = var106 + var116 + (var110 + var113) * lmap5.wid;
                var decoGrid3: Array<Int>;
                decoGrid3 = lmap5.decoGrid;
                var var125: Int;
                var125 = 1 << Type.enumIndex(var102);
                var ctlCell2032 = decoGrid3[var121];
                decoGrid3[var121] = ctlCell2032 | var125;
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
                var var25: DecoFlag;
                var25 = DecoFlag.Decorated;
                var zXmin: Int;
                zXmin = z.xmin;
                var zYmin: Int;
                zYmin = z.ymin;
                var var83: Int;
                var83 = z.xmax - z.xmin;
                var var85: Int;
                var85 = z.ymax - z.ymin;
                for (var86 in 0...var85) {
                    for (var32 in 0...var83) {
                        var var88: Int;
                        var88 = zXmin + var32 + (zYmin + var86) * lmap2.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap2.decoGrid;
                        var var91: Int;
                        var91 = 1 << Type.enumIndex(var25);
                        var varrmw0: Int;
                        varrmw0 = decoGrid2[var88];
                        decoGrid2[var88] = varrmw0 | var91;
                    }
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var109: Int = (mcx >= 0 && mcx < lmap3.wid && mcy >= 0 && mcy < lmap3.hei ? lmap3.decoGrid[mcx + mcy * lmap3.wid] : 0);
                super.addAlcoves(z, var109 & 16 != 0);
            }
        }
    }

    public override function addSmallWindows(z: DecoZone): Void {
    }

    public override function placeWindow(cx: Int, cy: Int, hei: Int, wid: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int, abortFlags: Null<Int>): Void {
        super.placeWindow(cx, cy, hei, wid, nameBot, botHei, nameMid, midHei, nameTop, topHei, abortFlags);
        var lmap2: LevelMap = this.lmap;
        var var21: DecoFlag = DecoFlag.WallUsed;
        for (var15 in 0...hei) {
            for (var18 in 0...wid) {
                var var29: Int;
                var29 = cx + var18 + (cy + var15) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var32: Int;
                var32 = 1 << Type.enumIndex(var21);
                var varrmw0: Int;
                varrmw0 = decoGrid2[var29];
                decoGrid2[var29] = varrmw0 | var32;
            }
        }
        var lmap3: LevelMap = this.lmap;
        var var41: DecoFlag = DecoFlag.NoDeco;
        for (var44 in 0...hei) {
            for (var47 in 0...wid) {
                var var52: Int;
                var52 = cx + var47 + (cy + var44) * lmap3.wid;
                var decoGrid3: Array<Int>;
                decoGrid3 = lmap3.decoGrid;
                var var56: Int;
                var56 = 1 << Type.enumIndex(var41);
                var varrmw0: Int;
                varrmw0 = decoGrid3[var52];
                decoGrid3[var52] = varrmw0 | var56;
            }
        }
    }
}
