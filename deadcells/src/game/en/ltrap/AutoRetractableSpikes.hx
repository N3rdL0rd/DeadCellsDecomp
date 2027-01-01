// This file has been completely decompiled.
package en.ltrap;

import level.LevelAudio.Event;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class AutoRetractableSpikes extends en.ltrap.Spikes {
    @:generated public static var __eclids: Array<Int> = [42135, 22462, 41441, 38538];

    @:s public var tIn: Float;
    @:s public var tOut: Float;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float, spikeDirection: Int, natural: Null<Bool> = false, variant: String, tIn: Float = -1.0, tOut: Float = -1.0) {
        super(l, x, y, ang, spikeDirection, natural, true, variant);
        var tIn2: Float = (tIn != -1.0 ? tIn : cast Const.value0("TrapARSpikesStayIn"));
        this.tIn = tIn2;
        this.tOut = (tOut != -1.0 ? tOut : Const.value0("TrapARSpikesStayOut"));
    }

    public override function goIn(instant: Bool): Void {
        super.goIn(instant);
        var cd2: tool.Cooldown = this.cd;
        var tIn: Float = this.tIn;
        var value: Float = (Main.ME.options.assistMode.easyTrap ? this.tIn / 2.0 : 0.0);
        var frames: Float = (tIn + value) * this.cd.baseFps;
        cd2.setF("goOut", frames, false);
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        if (instant) {
            this.sprScaleY = 1.0;
        } else {
            this.tw.createMs(this.sprScaleY, 1.0, TType.TElasticEnd, 50.0);
        }
        this.inGround = false;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("goIn", (this.tOut + (Main.ME.options.assistMode.easyTrap ? this.tOut / 2.0 : 0.0)) * this.cd.baseFps, false);
        var e: Event = this._level.lAudio.playEventAt(hxd.Res.sfx.env.trap_spike, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
        e.holdWhile(function(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }, false, 0.25, function(chan: hxd.snd.Channel) {
        var dist: Float;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            dist = 99999.0;
        } else {
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var gameHeroX: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var gameHeroCenterY: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
            dist = Math.sqrt((xPx - gameHeroX) * (xPx - gameHeroX) + (centerY - gameHeroCenterY) * (centerY - gameHeroCenterY));
        }
        var value6: Float = dist / 240.0;
        chan.set_volume(1.0 - (value6 < 0.0 ? 0.0 : (value6 > 1.0 ? 1.0 : value6)));
    });
        if (!ignoreOnOut && this.onOut != null) {
            this.onOut();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.AutoRetractableSpikes.__eclids;
    }
}
