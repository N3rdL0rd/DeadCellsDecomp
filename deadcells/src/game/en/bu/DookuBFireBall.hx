// This file has been completely decompiled.
package en.bu;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DookuBFireBall extends en.Bullet {
    public static var __eclids: Array<Int> = [41283, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.DookuBFireBall);

    public var color: Int;
    public var speed: Float;
    public var btween: Tween;
    public var tweenVal: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        this.color = c;
        this.radius = 12.0;
        this.maxDist = 840.0;
        this.speed = spd;
        this.tail = en.BulletTail.Line(16737860, 1.0, null);
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        var var18: (Void -> Float);
        var var20: ((Float) -> Void);
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku), "dookuMiniFireBall", 0.5, 0.5, null, true, null, null);
        this.spr.get_anim().play("dookuMiniFireBall", null, null).loop(null);
        var tw2: Tweenie = this.tw;
        var var17: (Void -> Dynamic) = () -> this.tweenVal;
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (_setV) -> this.tweenVal = cast(_setV, Float);
        var20 = var19;
        var _tween: Tween = Tweenie.inlineL357(tw2, var18, var20, 0.6, 1.0, 70.0);
        this.btween = _tween;
        super.disableOutline();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.sprScaleX = this.sprScaleY = this.tweenVal;
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.btween != null) {
            this.btween.endWithoutCallbacks();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuBFireBall.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.DookuBFireBall.__clid;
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
        var speed2: Float = this.speed;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), speed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speed2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.DookuBFireBall.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var9;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35390) : Array<en.inter.FloatingPlatform>)) {
            if (e.cy + e.offsetY == this.cy && this.cx >= e.cx + e.offsetX && e.cx + e.offsetX + e.cwid >= this.cx) {
                e.addForce(this.speed);
            }
        }
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * this.speed, null, null);
        this._level.fx.magicBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0 * this.speed, this.color);
    }
}
