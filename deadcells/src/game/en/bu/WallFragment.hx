// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class WallFragment extends en.Bullet {
    public static var __eclids: Array<Int> = [25325, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.WallFragment);

    public var color: Int;
    public var dr: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        this.color = c;
        this.radius = 6.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var rtLib:SpriteLib = null;
        var rtRandom = Std.random;
        var lib2: SpriteLib = spr2.lib;
        var rtFrame = 0;
        if (rtFrame < 0 || !lib2.groups.exists("rockStomper") || (lib2.groups.get("rockStomper") : LibGroup).frames.length <= rtFrame) {
            throw "Unknown group " + "rockStomper";
        }
        var var46: Int = (rtRandom == null ? Std.random : rtRandom)((lib2.groups.get("rockStomper") : LibGroup).frames.length);
                spr2.set(rtLib, "rockStomper", var46);
        this.bulletRotation = Math.random() * 6.28;
        var var116: Float = Math.random() * 0.30000000000000004;
        this.sprScaleX = this.sprScaleY = 1.2 + var116;
        this.dr = (0.03 + Math.random() * 0.04000000000000001) * (Std.random(2) * 2 - 1);
    }

    public override function vanish(): Void {
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(2092957696, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.wallFragmentTail((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        }
        this.bulletRotation += this.dr * super.get_tmod();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.WallFragment.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.WallFragment.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.WallFragment.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var8;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.wallFragmentExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 15.0, this.color);
    }
}
