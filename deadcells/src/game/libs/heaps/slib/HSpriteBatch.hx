// This file has been completely decompiled.
package libs.heaps.slib;

import libs.heaps.slib.HSpriteBE;

class HSpriteBatch extends h2d.SpriteBatch {
    public var syncOnlyIfVisible: Bool;

    public function new(t: h2d.Tile, parent: h2d.Object<Dynamic>) {
        super(t, parent);
        this.syncOnlyIfVisible = true;
    }

    public override function onAdd(): Void {
        super.onAdd();
        var c: h2d.SpriteBatch.BatchElement = this.first;
        while (c != null) {
            var is2: Bool;
            is2 = Std.is(c, HSpriteBE);
            if (is2) {
                (cast c : HSpriteBE).onAdd();
            }
            c = c.next;
        }
    }

    public override function onRemove(): Void {
        super.onRemove();
        var c: h2d.SpriteBatch.BatchElement = this.first;
        while (c != null) {
            var is2: Bool;
            is2 = Std.is(c, HSpriteBE);
            if (is2) {
                (cast c : HSpriteBE).onRemove();
            }
            c = c.next;
        }
    }

    public override function add(e: h2d.SpriteBatch.BatchElement, before: Bool = false): h2d.SpriteBatch.BatchElement {
        e = super.add(e, before);
        if (this.allocated && Std.is(e, HSpriteBE)) {
            (cast e : HSpriteBE).onAdd();
        }
        return e;
    }

    public override function delete(e: h2d.SpriteBatch.BatchElement): Void {
        super.delete(e);
        if (this.allocated && Std.is(e, HSpriteBE)) {
            (cast e : HSpriteBE).onRemove();
        }
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (this.syncOnlyIfVisible && !this.visible) {
            return;
        }
        super.sync(ctx);
    }
}
