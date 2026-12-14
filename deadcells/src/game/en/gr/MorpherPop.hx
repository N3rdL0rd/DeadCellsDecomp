// This file has been completely decompiled.
package en.gr;

class MorpherPop extends en.Grenade {
    public static var __eclids: Array<Int> = [19281, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.MorpherPop);

    public function new(e: Entity, t: Float) {
        super(e, t);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "egg", null, null, null, null, null, null);
    }

    public override function init(): Void {
        super.init();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.MorpherPop.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.MorpherPop.__clid;
    }
}
