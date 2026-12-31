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
        var tIn2: Float = (tIn != -1.0 ? tIn : cast 1);
        this.tIn = tIn2;
        this.tOut = (tOut != -1.0 ? tOut : 0.5);
    }

    public override function goIn(instant: Bool): Void {
        super.goIn(instant);
        var cd2: tool.Cooldown = this.cd;
        var tIn: Float = this.tIn;
        var value: Float = (Main.ME.options.assistMode.easyTrap ? this.tIn / 2.0 : 0.0);
        var value2: Float = (tIn + value) * this.cd.baseFps;
        cd2._setF(167772160, value2, false);
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        if (instant) {
            this.sprScaleY = 1.0;
        } else {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.sprScaleY; }, function(_setV: Dynamic): Void { this.sprScaleY = cast(_setV, Float); }, null, 1.0, TType.TElasticEnd, 50.0);
        }
        this.inGround = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(165675008, (this.tOut + (Main.ME.options.assistMode.easyTrap ? this.tOut / 2.0 : 0.0)) * this.cd.baseFps, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_spike.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
        e.holdWhile(function(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }, false, 0.25, function(chan: hxd.snd.Channel) {
        var value: Float;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float = (this.cx + this.xr) * 24.0;
            var value3: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value4: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var value5: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
            value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
        }
        var value6: Float = value / 240.0;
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
