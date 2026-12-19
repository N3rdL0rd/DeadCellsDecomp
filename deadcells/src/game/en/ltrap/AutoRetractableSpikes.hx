// This file has been completely decompiled.
package en.ltrap;

import level.LevelAudio.Event;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class AutoRetractableSpikes extends en.ltrap.Spikes {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.AutoRetractableSpikes);
    public static var __eclids: Array<Int> = [42135, 22462, 41441, 38538];

    public var tIn: Float;
    public var tOut: Float;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float, spikeDirection: Int, natural: Null<Bool> = false, variant: String, tIn: Float = -1.0, tOut: Float = -1.0) {
        super(l, x, y, ang, spikeDirection, natural, true, variant);
        var var15: Float;
        if (tIn != -1.0) {
            var15 = tIn;
        } else {
            var15 = cast 1;
        }
        this.tIn = var15;
        this.tOut = (tOut != -1.0 ? tOut : 0.5);
    }

    public override function goIn(instant: Bool): Void {
        super.goIn(instant);
        var cd2: tool.Cooldown = this.cd;
        var tIn2: Float = this.tIn;
        var var19: Float;
        if (Main.ME.options.assistMode.easyTrap) {
            var19 = this.tIn / 2.0;
        } else {
            var19 = 0.0;
        }
        var var22: Float = (tIn2 + var19) * this.cd.baseFps;
        cd2._setF(167772160, var22, false);
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        if (instant) {
            this.sprScaleY = 1.0;
        } else {
            var tw2: Tweenie = this.tw;
            var var9: (Void -> Dynamic) = () -> this.sprScaleY;
            var var10: (Void -> Float);
            if (var9 == null) {
                var10 = null;
            } else {
                var10 = () -> cast(var9(), Float);
            }
            var var11: ((Dynamic) -> Void) = (_setV) -> this.sprScaleY = cast(_setV, Float);
            var var12: ((Float) -> Void);
            var12 = var11;
            var _tween: Tween = tw2.create_(var10, var12, null, 1.0, TType.TElasticEnd, 50.0);
        }
        this.inGround = false;
        var cd2: tool.Cooldown = this.cd;
        var var6: Float = this.tOut;
        var var44: Float;
        if (Main.ME.options.assistMode.easyTrap) {
            var44 = this.tOut / 2.0;
        } else {
            var44 = 0.0;
        }
        var6 += var44;
        var6 *= this.cd.baseFps;
        cd2._setF(165675008, var6, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_spike.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
        e.holdWhile(function(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }, false, 0.25, function(chan: hxd.snd.Channel) {
        var var6: Float;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var6 = 99999.0;
        } else {
            var var18: Float = (this.cx + this.xr) * 24.0;
            var var26: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var32: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var var40: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
            var6 = Math.sqrt((var18 - var32) * (var18 - var32) + (var26 - var40) * (var26 - var40));
        }
        var var49: Float = var6 / 240.0;
        chan.set_volume(1.0 - (var49 < 0.0 ? 0.0 : (var49 > 1.0 ? 1.0 : var49)));
    });
        if (!ignoreOnOut && this.onOut != null) {
            this.onOut();
        }
    }

    public override function getCLID(): Int {
        return en.ltrap.AutoRetractableSpikes.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var tIn2: Float = this.tIn;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), tIn2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tIn2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var tOut2: Float = this.tOut;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), tOut2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, tOut2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("tIn");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tOut");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.AutoRetractableSpikes.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tIn = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tOut = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.AutoRetractableSpikes.__eclids;
    }
}
