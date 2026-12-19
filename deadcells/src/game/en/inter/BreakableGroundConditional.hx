// This file has been completely decompiled.
package en.inter;

import ui.HUD;

class BreakableGroundConditional extends en.inter.BreakableGround {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BreakableGroundConditional);
    public static var __eclids: Array<Int> = [25070, 32866, 47977, 38538];

    public var unlockItem: String;
    public var trackingIcon: String;
    public var oldUnlocked: Bool;
    public var minimapRevealed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, item: String, trackingIcon: String) {
        super(lvl, x, y, w, h);
        this.unlockItem = item;
        this.trackingIcon = trackingIcon;
    }

    public function get_isUnlocked(): Bool {
        return this._level.game.hero.inventory.hasItem(this.unlockItem);
    }

    public override function minimapTracking(): Void {
        if (this.get_isUnlocked()) {
            HUD.ME.minimap.track(this, 16711680, this.trackingIcon, null, true, null, null, null);
            HUD.ME.minimap.focusOnFullscreen(this);
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public override function postUpdate(): Void {
        if (this.get_isUnlocked()) {
            super.postUpdate();
        }
        this.checkJustUnlocked();
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        this.checkJustUnlocked();
    }

    public function checkJustUnlocked(): Void {
        if (this.oldUnlocked != this.get_isUnlocked()) {
            this.oldUnlocked = this.get_isUnlocked();
            this.minimapTracking();
        }
    }

    public override function getCLID(): Int {
        return en.inter.BreakableGroundConditional.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var unlockItem2: String = this.unlockItem;
        if (unlockItem2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(unlockItem2, null);
            var var18: Int = ofString2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var trackingIcon2: String = this.trackingIcon;
        if (trackingIcon2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(trackingIcon2, null);
            var var66: Int = ofString3.length + 1;
            if (var66 >= 0 && var66 < 128) {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var66;
            } else {
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out8.b);
                var pos7: Int;
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var66);
                @:privateAccess out9.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("unlockItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("trackingIcon");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BreakableGroundConditional.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var11: Int = __ctx.input.get(__ctx.inPos++);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var v0: String;
        if (var11 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var11 - 1, null);
            __ctx.inPos += var11 - 1;
        }
        this.unlockItem = v0;
        var var28: Int = __ctx.input.get(__ctx.inPos++);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: String;
        if (var28 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var28 - 1, null);
            __ctx.inPos += var28 - 1;
        }
        this.trackingIcon = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BreakableGroundConditional.__eclids;
    }
}
