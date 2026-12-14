// This file has been completely decompiled.
package en.bu;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DookuMagmaBall extends en.Bullet {
    public static var __eclids: Array<Int> = [42578, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.DookuMagmaBall);

    public var color: Int;
    public var baseSpd: Float;
    public var speedTween: Tween;
    public var alphaTween: Tween;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        this.baseSpd = spd;
        this.color = c;
        this.radius = 20.4;
        this.noCounterBullet = true;
    }

    public override function init(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1684013056);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1684013056, var18);
                    cd2.fastCheck.set(1684013056, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        super.disableOutline();
    }

    public override function initGfx(): Void {
        var var18: (Void -> Float);
        var var20: ((Float) -> Void);
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku), "dookuMiniFireBall", 0.5, 0.5, null, true, null, null);
        this.spr.get_anim().play("dookuMiniFireBall", null, null).loop(null);
        this.sprScaleX = this.sprScaleY = 1.0;
        var tw2: Tweenie = this.tw;
        var var17: (Void -> Dynamic) = () -> this.spr.alpha;
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
        var20 = var19;
        var _tween: Tween = Tweenie.inlineL357(tw2, var18, var20, cast 0, 1.0, 250.0);
        this.alphaTween = _tween;
        var color2: Int = this.color;
        var var44: Null<Float> = cast 5;
        if (var44 == null) {
            var44 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color2, 1.2 * cast(var44, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        super.disableOutline();
    }

    public override function vanish(): Void {
        this.destroy();
        this._level.fx.magicBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
    }

    public override function onTouchValidTarget(e: Entity): Void {
        if (this.cd.fastCheck.exists(1684013056)) {
            return;
        }
        super.onTouchValidTarget(e);
        if (this.atk.isSuccess()) {
            var var9: Null<Float> = cast 8;
            if (var9 == null) {
                var9 = 1.0;
            }
            super.removeAllLights(true);
            super.createLight(8388608, 1.2 * cast(var9, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/purpleDLC_dookuBeast_phaseAttack_hit.wav", hxd.res.Sound) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, null, null, null);
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.speedTween != null) {
            this.speedTween.endWithoutCallbacks();
        }
        if (this.alphaTween != null) {
            this.alphaTween.endWithoutCallbacks();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuMagmaBall.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.DookuMagmaBall.__clid;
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
        var baseSpd2: Float = this.baseSpd;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), baseSpd2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseSpd2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("baseSpd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.DookuMagmaBall.__clid);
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
        this.baseSpd = float;
    }

    public override dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
        var var3: Int;
        if (e == null) {
            var3 = this.dir;
        } else {
            var3 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var28: Float = Math.abs(this.dx / 5.0);
        e.bump(var3 * (var28 < 0.0 ? 0.0 : (var28 > 1.0 ? 1.0 : var28)), 0.0, null);
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4.800000000000001 * this.baseSpd, null, null);
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * this.baseSpd, this.color);
        this._level.fx.magicBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
    }

    public override dynamic function onCountered(): Void {
        var var6: Int;
        var gameHero: en.Hero = this._level.game.hero;
        var gameHero2: en.Hero = this._level.game.hero;
        if (gameHero2 == null) {
            var6 = this.dir;
        } else {
            var6 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var26: Float = Math.abs(this.dx / 5.0);
        gameHero.bump(var6 * (var26 < 0.0 ? 0.0 : (var26 > 2.0 ? 2.0 : var26)), 0.0, null);
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, this.color);
    }
}
