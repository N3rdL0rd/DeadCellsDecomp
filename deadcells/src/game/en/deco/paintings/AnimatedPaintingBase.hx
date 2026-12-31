// This file has been completely decompiled.
package en.deco.paintings;

class AnimatedPaintingBase extends en.Deco {
    public static var __eclids: Array<Int> = [19924, 56110, 38538];

    @:s public var speed: Float;
    @:s public var group: String;
    @:s public var hasNorm: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, _group: String, _speed: Float, _hasNorm: Bool = false) {
        super(lvl, x, y);
        this.group = _group;
        this.speed = _speed;
        this.hasNorm = _hasNorm;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.hasNorm) {
            super.initSprite(this._level.slib, this.group, 0.5, 0.5, Const.DP_ROOM_WALLS, true, null, this._level.norm);
        } else {
            super.initSprite(this._level.slib, this.group, 0.5, 0.5, Const.DP_ROOM_WALLS, null, null, null);
        }
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.AnimatedPaintingBase.__eclids;
    }
}
