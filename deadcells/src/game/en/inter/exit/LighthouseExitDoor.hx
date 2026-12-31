// This file has been completely decompiled.
package en.inter.exit;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class LighthouseExitDoor extends en.inter.exit.RockDoor {
    public static var __eclids: Array<Int> = [16205, 11313, 52268, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>, shouldServeAsTp: Null<Bool> = false) {
        super(lvl, x, y, destLevel, _destName, _destColor, shouldServeAsTp, null);
        this.locked = false;
    }

    public override function init(): Void {
        super.init();
        if (this.locked) {
            this.initRockGfx();
            this.grid.setFrame(this.grid.group.frames.length - 1);
        }
    }

    public override function initGfx(): Void {
        var dest: Rows.LevelRow2;
        if (this.destLevel == null) {
            dest = null;
        } else {
            var get2: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var lvl2: Data.Level = cast get2;
            var var14: Rows.LevelRow2 = (lvl2.transitionTo != null ? (cast lvl2.transitionTo) : get2);
            dest = var14;
        }
        if (dest != null && this.destColor == null) {
            this.destColor = dest.props.doorColor;
        }
        if (this.destColor == null) {
            this.destColor = (cast Data.level.byId.get("Lighthouse") : Rows.LevelRow2).props.doorColor;
        }
        super.initGfx();
    }

    public override function close(delayMs: Int = 1200, offsetMs: Int = 0): Void {
        super.close();
        this.initRockGfx();
        this.locked = true;
        this.gadd.remove();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(901775360, 99999.0 * this.cd.baseFps, false);
    }

    public function initRockGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var var2: Null<Float> = 0.5;
        var var5: Null<Float> = cast 1;
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "lighthouseDoorFx", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var2, Float);
        pivot2.centerFactorY = cast(var5, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.grid = hSprite;
        this._level.scroller.addChildAt(this.grid, Const.DP_ROOM_WALLS);
        this.grid.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.grid, "MainBackWalls");
        (cast this.grid.addShader(new NormalMap(this._level.norm)) : NormalMap);
    }

    public override function getDoorName(): String {
        return "exitDoor";
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.LighthouseExitDoor.__eclids;
    }
}
