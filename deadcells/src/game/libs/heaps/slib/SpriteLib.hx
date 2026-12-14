// This file has been completely decompiled.
package libs.heaps.slib;

class FrameData {
    public var page: Int;
    public var x: Int;
    public var y: Int;
    public var wid: Int;
    public var hei: Int;
    public var realX: Int;
    public var realY: Int;
    public var realWid: Int;
    public var realHei: Int;
    public var tile: h2d.Tile;

    public function new(var1: Int, var2: Int, var3: Int, var4: Int, var5: Int, var6: Int, var7: Int, var8: Int, var9: Int, var10: h2d.Tile) {
        this.page = var1;
        this.x = var2;
        this.y = var3;
        this.wid = var4;
        this.hei = var5;
        this.realX = var6;
        this.realY = var7;
        this.realWid = var8;
        this.realHei = var9;
        this.tile = var10;
    }
}

class LibGroup {
    public var id: String;
    public var page: Int;
    public var maxWid: Int;
    public var maxHei: Int;
    public var frames: Array<libs.heaps.slib.SpriteLib.FrameData>;
    public var anim: Array<Int>;

    public function new(var1: String, var2: Int, var3: Int, var4: Int, var5: Array<libs.heaps.slib.SpriteLib.FrameData>, var6: Array<Int>) {
        this.id = var1;
        this.page = var2;
        this.maxWid = var3;
        this.maxHei = var4;
        this.frames = var5;
        this.anim = var6;
    }
}
