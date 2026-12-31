// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.HSprite;

class BossSign extends en.Deco {
    public static var __eclids: Array<Int> = [47274, 56110, 38538];

    @:s public var direction: Direction;

    public function new(lvl: pr.Level, x: Int, y: Int, direction: Direction) {
        switch (direction) {
            case Up, Down:
                x++;
            case Left, Right:
                y -= 2;
        }
        super(lvl, x, y);
        this.direction = direction;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var t = switch (this.direction) {
            case Up: "dailyRunBossUp";
            case Down: "dailyRunBossDown";
            case Left: "dailyRunBossLeft";
            case Right: "dailyRunBossRight";
        };
        super.initSprite(Assets.gameElements, t, 0.5, 0.5, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Add;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var enumIndex: Int = Type.enumIndex(this.direction);
        switch (enumIndex) {
            case 0, 1:
                var spr2: HSprite = this.spr;
                var y: Float = spr2.y + Math.cos(Std.int(pr.Game.ME.ftime) * 0.2);
                spr2.y = y;
            case 2, 3:
                var spr3: HSprite = this.spr;
                var x: Float = spr3.x + Math.cos(Std.int(pr.Game.ME.ftime) * 0.2);
                spr3.x = x;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossSign.__eclids;
    }
}
