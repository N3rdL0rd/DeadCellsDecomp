// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DancingGhosts extends en.Interactive {
    public static var __eclids: Array<Int> = [4251, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.DancingGhosts);

    public var hero: en.Hero;
    public var yOffsetToRoomCenter: Float;
    public var yOffset: Float;
    public var xOffset: Float;
    public var baseY: Float;
    public var mobius: Bool;
    public var mobiusTime: Float;
    public var canTrigger: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.canTrigger = true;
        this.mobiusTime = 0.0;
        this.mobius = false;
        this.xOffset = 120.0;
        this.yOffset = 48.0;
        this.yOffsetToRoomCenter = 72.0;
        super(lvl, x, y);
        this.hasEntityTouchChecks = false;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.lDisp.level.slib, "dancingGhosts", 0.5, 0.5, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        var loop2: AnimManager = this.spr.get_anim().play("dancingGhosts", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.1;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.mobius) {
            var newSprX: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.mobiusTime + Math.PI / 2.0) * this.xOffset;
            var newSprY: Float = (this.cy + this.yr) * 24.0 + Math.sin(this.mobiusTime / 2.0) * this.yOffset;
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.x = newSprX;
            spr2.posChanged = true;
            spr2.y = newSprY;
            this.mobiusTime += super.get_tmod() / 60.0;
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Regarder", null), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.canTrigger;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.canTrigger = false;
        this.hero = by;
        this.baseY = (this.cy + this.yr) * 24.0;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> by.cancelVelocities(), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 - this.dir * 6 * 24 * 0.5, -this.dir, 2.0, null), 0, null);
        gc.cm.__add(__anon_23597, 0, "walk");
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(__anon_23599, 500, null);
        gc.cm.__add(() -> by.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true), 0, null);
        gc.cm.__add(__anon_23601, 2500, null);
        gc.cm.__add(() -> by.spr.get_anim().play("remainIdle", null, null), 0, null);
        gc.cm.__add(__anon_23603, 500, null);
        gc.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("ghost_dance", null), null, 1.5), 0, null);
        gc.cm.__add(() -> by.spr.get_anim().play("sit", null, null).stopOnLastFrame(), 0, null);
        gc.cm.__add(__anon_23606, 2000, null);
        gc.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> (this.cy + this.yr) * 24.0;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.setPosPixel((this.cx + this.xr) * 24.0, cast(_setV, Float));
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, this.baseY - this.yOffsetToRoomCenter, TType.TEase, cast 3000);
    }, 0, null);
        gc.cm.__add(() -> this._level.fx.surprise(by, null), 0, null);
        gc.cm.__add(__anon_23611, 4000, null);
        gc.cm.__add(() -> this.mobius = true, 0, null);
        gc.cm.__add(__anon_23613, 2500, null);
        gc.cm.__add(__anon_23614, 0, "");
        gc.cm.__add(__anon_23615, 250, null);
        gc.cm.__add(() -> by.spr.get_anim().play("sit", null, null).reverse(), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(by, null), 0, null);
        gc.cm.__add(__anon_23618, 1000, null);
        gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(() -> this.onEndCinematic(gc), 0, null);
        gc.onSkip = () -> this.onEndCinematic(gc);
    }

    public function onEndCinematic(gc: GameCinematic): Void {
        Audio.ME.stopOverrideMusic(1.5);
        super.setPosPixel((this.cx + this.xr) * 24.0, this.baseY - this.yOffsetToRoomCenter);
        this.mobius = true;
        this.hero.spr.get_anim().stopWithStateAnims();
        this._level.viewport.track(this.hero, null);
        gc.destroyed = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DancingGhosts.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.DancingGhosts.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.mobius ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var mobiusTime2: Float = this.mobiusTime;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), mobiusTime2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, mobiusTime2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var41: Int = (this.canTrigger ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var41;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mobius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("mobiusTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("canTrigger");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.DancingGhosts.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.yOffsetToRoomCenter = 72.0;
        this.yOffset = 48.0;
        this.xOffset = 120.0;
        this.mobius = false;
        this.mobiusTime = 0.0;
        this.canTrigger = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.mobius = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.mobiusTime = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.canTrigger = input3.get(inPos3) != 0;
    }

    public static function __anon_23597(): Void {
    }

    public static function __anon_23599(): Void {
    }

    public static function __anon_23601(): Void {
    }

    public static function __anon_23603(): Void {
    }

    public static function __anon_23606(): Void {
    }

    public static function __anon_23611(): Void {
    }

    public static function __anon_23613(): Void {
    }

    public static function __anon_23614(): Void {
    }

    public static function __anon_23615(): Void {
    }

    public static function __anon_23618(): Void {
    }
}
