// This file has been completely decompiled.
package en.inter.exit;

import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class JumpDoor extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.JumpDoor);
    public static var __eclids: Array<Int> = [12689, 52268, 47977, 38538];

    public var fxLockFactor: Float;
    public var lockFactor: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 120.0;
    }

    public override function close(delayMs: Int = 600, offsetMs: Int = 0): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        this.lockFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> this.fxLockFactor;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = (_setV) -> this.fxLockFactor = cast(_setV, Float);
        var12 = var11;
        var _tween: Tween = tw2.create_(var10, var12, null, this.lockFactor, TType.TElasticEnd, (delayMs : Float));
        var closeTw: Tween = _tween;
        _tween.delayMs(offsetMs);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.fxLockFactor = this.lockFactor;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.destColor != null) {
            this._level.fx.exitDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.destColor, Int));
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function getCLID(): Int {
        return en.inter.exit.JumpDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var lockFactor2: Float = this.lockFactor;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), lockFactor2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, lockFactor2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("lockFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.exit.JumpDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lockFactor = float;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.JumpDoor.__eclids;
    }
}
