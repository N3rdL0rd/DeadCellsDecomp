// This file has been completely decompiled.
package en.ltrap;

import shader.GlowKey;
class RetractableSpikesChallenge extends en.ltrap.RetractableSpikes {
    public static var __eclids: Array<Int> = [47022, 19444, 22462, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.RetractableSpikesChallenge);

    public function new(l: pr.Level, x: Int, y: Int, ang: Float = 0.0, spikeDirection: Int, natural: Null<Bool> = false, variable: String, tIn: Float = -1.0, tOut: Float = -1.0) {
        super(l, x, y, ang, spikeDirection, natural, variable, tIn, tOut);
    }

    public override function get_normalSprite(): String {
        return "spikesBank";
    }

    public override function get_bloodySprite(): String {
        return "spikesBloodBank";
    }

    public override function initGfx(): Void {
        super.initGfx();
        var var3: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var3[0] = cast { inner: 6619114 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var3);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.spr.addShader(glowShader) : GlowKey);
    }

    public override function onHitHero(): Void {
        super.onHitHero();
        var challengeRoom: en.MIChallengeRoom = (pr.Level.inlineL41(this._level.entitiesByClass, 37352) : Array<en.MIChallengeRoom>)[0];
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(952107008, 0.25 * this.cd.baseFps, false);
        if (challengeRoom != null) {
            challengeRoom.endChallenge();
        }
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        super.goOut(instant, ignoreOnOut);
        this._level.fx.lightningWall((this.cx + this.xr) * 24.0 - 12.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + 12.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.0, 0.0, (this.cd.fastCheck.exists(952107008) ? 16776960 : 54015), (this.cd.fastCheck.exists(952107008) ? 16721408 : 10114219), true, true);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var49: Bool;
        if (!this.cd.fastCheck.exists(165675008) && this.inGround) {
            var49 = false;
        } else {
            var cd2: tool.Cooldown = this.cd;
            var var27: Float = 0.03 * this.cd.baseFps;
            var var9: Bool;
            if (cd2.fastCheck.exists(954204160)) {
                var9 = true;
            } else {
                cd2._setF(954204160, var27, false);
                var9 = false;
            }
            var49 = !var9;
        }
        if (var49) {
            this._level.fx.lightningWall((this.cx + this.xr) * 24.0 - 12.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + 12.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.0, 0.0, (this.cd.fastCheck.exists(952107008) ? 16776960 : 54015), (this.cd.fastCheck.exists(952107008) ? 16721408 : 10114219), true, true);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RetractableSpikesChallenge.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.RetractableSpikesChallenge.__clid;
    }
}
