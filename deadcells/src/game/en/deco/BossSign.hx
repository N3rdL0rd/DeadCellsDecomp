// This file has been completely decompiled.
package en.deco;

import libs.heaps.slib.HSprite;

class BossSign extends en.Deco {
    public static var __eclids: Array<Int> = [47274, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.BossSign);

    public var direction: Direction;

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
        var t: String = "";
        super.initGfx();
        var var2: Int = Type.enumIndex(this.direction);
        switch (var2) {
            case 0:
                t = "dailyRunBossUp";
            case 1:
                t = "dailyRunBossDown";
            case 2:
                t = "dailyRunBossLeft";
            case 3:
                t = "dailyRunBossRight";
        }
        super.initSprite(Assets.gameElements, t, 0.5, 0.5, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Add;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var2: Int = Type.enumIndex(this.direction);
        switch (var2) {
            case 0, 1:
                var spr2: HSprite = this.spr;
                var var15: Float = spr2.y + Math.cos(Std.int(pr.Game.ME.ftime) * 0.2);
                spr2.posChanged = true;
                spr2.y = var15;
            case 2, 3:
                var spr3: HSprite = this.spr;
                var var26: Float = spr3.x + Math.cos(Std.int(pr.Game.ME.ftime) * 0.2);
                spr3.posChanged = true;
                spr3.x = var26;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.BossSign.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.BossSign.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        hxbit.enumSer.Macros.Direction.doSerialize(__ctx, this.direction);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("direction");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("Direction"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.BossSign.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var __e: Direction = hxbit.enumSer.Macros.Direction.doUnserialize(__ctx);
        this.direction = __e;
    }
}
