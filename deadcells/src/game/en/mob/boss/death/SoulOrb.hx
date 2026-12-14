// This file has been completely decompiled.
package en.mob.boss.death;

import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class SoulOrb extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.death.SoulOrb);
    public static var __eclids: Array<Int> = [23627, 38538];

    public var angOffset: Float;
    public var speed: Float;
    public var curDist: Float;
    public var initPos: Bool;
    public var startX: Float;
    public var startY: Float;
    public var initPosRatio: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, death: en.mob.boss.death.Death, offset: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.initPosRatio = 0.0;
        this.initPos = true;
        this.curDist = 3.0;
        this.speed = 0.05;
        super(lvl, x, y);
        this.parent = death;
        this.angOffset = offset;
        super.disableAllPhysics(true);
        var cd2: tool.Cooldown = this.cd;
        var var29: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(757071872);
        if (get2 == null || var29 >= get2.frames || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(757071872, var29);
                    cd2.fastCheck.set(757071872, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function get_parentDeath(): en.mob.boss.death.Death {
        return (cast this.parent : en.mob.boss.death.Death);
    }

    public override function init(): Void {
        var var7: Int;
        var var16: (Void -> Float);
        var var18: ((Float) -> Void);
        super.init();
        if (this.initPos) {
            var gameHero: en.Hero = this._level.game.hero;
            var parent2: Entity = this.parent;
            if (parent2 == null) {
                var7 = gameHero.dir;
            } else {
                var7 = ((parent2.cx + parent2.xr) * 24.0 < (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var var38: Int = (var7 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var38) {
                this.onDirChange(var38);
            }
            this.dir = var38;
            this.startX = this._level.game.hero.get_headX();
            this.startY = this._level.game.hero.get_headY() + 18.0;
            this.setPosPixel(this.startX, this.startY);
            super.updateLastSprPos();
            var tw2: Tweenie = this.tw;
            var var15: (Void -> Dynamic) = () -> this.initPosRatio;
            if (var15 == null) {
                var16 = null;
            } else {
                var16 = () -> cast(var15(), Float);
            }
            var var17: ((Dynamic) -> Void) = (_setV) -> this.initPosRatio = cast(_setV, Float);
            var18 = var17;
            var _tween: Tween = tw2.create_(var16, var18, null, 1.0, TType.TEase, 1500.0);
            var initTw: Tween = _tween;
            _tween.onEnd = function() {
        this.initPos = false;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        this.spr.get_anim().play("soulShard", null, null).loop(null);
    };
        } else {
            var curAng: Float = pr.Game.ME.ftime * this.speed + this.angOffset;
            var parentDeath: en.mob.boss.death.Death = this.get_parentDeath();
            var destX: Float = (parentDeath.cx + parentDeath.xr) * 24.0 + Math.cos(curAng) * this.curDist * 24.0;
            var parentDeath2: en.mob.boss.death.Death = this.get_parentDeath();
            var destY: Float = (parentDeath2.cy + parentDeath2.yr) * 24.0 - parentDeath2.hei * 0.5 + Math.sin(curAng) * this.curDist * 24.0;
            this.setPosPixel(destX, destY);
            super.updateLastSprPos();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "soulShard", 0.5, 1.0, null, false, null, null);
        this.spr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.8);
        if (this.initPos) {
            this.spr.get_anim().play("FXAtkDrain", null, null).play("FXAtkDrain_loop", 99999, true);
        } else {
            this.spr.get_anim().play("soulShard", null, null).loop(null);
        }
        super.set_easeSpritePos(true);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1604321280)) {
            return;
        }
        var curAng: Float = pr.Game.ME.ftime * this.speed + this.angOffset;
        var var26: Float = 1.0 - this.curDist / 3.0;
        var spiralLerpRatio: Float = (var26 > 0.0 ? var26 : 0.0);
        var parentDeath: en.mob.boss.death.Death = this.get_parentDeath();
        var var32: Float = (parentDeath.cx + parentDeath.xr) * 24.0;
        var destX: Float = var32 + (this.get_parentDeath().coreX() - var32) * spiralLerpRatio + Math.cos(curAng) * this.curDist * 24.0;
        var parentDeath2: en.mob.boss.death.Death = this.get_parentDeath();
        var var49: Float = (parentDeath2.cy + parentDeath2.yr) * 24.0 - parentDeath2.hei * 0.5;
        var destY: Float = var49 + (this.get_parentDeath().coreY() - var49) * spiralLerpRatio + Math.sin(curAng) * this.curDist * 24.0;
        if (this.initPos) {
            this.setPosPixel(this.startX + (destX - this.startX) * this.initPosRatio, this.startY + (destY - this.startY) * this.initPosRatio);
        } else {
            this.setPosPixel(destX, destY);
        }
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        var spr2: HSprite = this.spr;
        var targetSprPosX: Float = super.get_targetSprPosX();
        var targetSprPosY: Float = super.get_targetSprPosY();
        spr2.posChanged = true;
        spr2.x = targetSprPosX;
        spr2.posChanged = true;
        spr2.y = targetSprPosY;
    }

    public function startSpiral(duration: Float): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var5: (Void -> Dynamic) = () -> this.curDist;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (_setV) -> this.curDist = cast(_setV, Float);
        var8 = var7;
        var _tween: Tween = tw2.create_(var6, var8, null, 0.0, TType.TElasticEnd, duration * 1000.0);
    }

    public override function getCLID(): Int {
        return en.mob.boss.death.SoulOrb.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var angOffset2: Float = this.angOffset;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), angOffset2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, angOffset2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var speed2: Float = this.speed;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), speed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, speed2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var curDist2: Float = this.curDist;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), curDist2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, curDist2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var var85: Int = (this.initPos ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out5.b);
        var pos2: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos2 + 1;
        b2[pos2] = var85;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("angOffset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("initPos");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.death.SoulOrb.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.speed = 0.05;
        this.curDist = 3.0;
        this.initPos = true;
        this.initPosRatio = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.angOffset = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curDist = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.initPos = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.SoulOrb.__eclids;
    }
}
