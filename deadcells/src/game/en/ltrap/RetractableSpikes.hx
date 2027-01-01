// This file has been completely decompiled.
package en.ltrap;
class RetractableSpikes extends en.ltrap.Spikes {
    @:generated public static var __eclids: Array<Int> = [19444, 22462, 41441, 38538];

    @:s public var tIn: Float;
    @:s public var tOut: Float;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float = 0.0, spikeDirection: Int, natural: Null<Bool> = false, variant: String, tIn: Float = -1.0, tOut: Float = -1.0) {
        super(l, x, y, ang, spikeDirection, natural, true, variant);
        var tIn2: Float = (tIn != -1.0 ? tIn : cast Const.value0("TrapRSpikesGoIn"));
        this.tIn = tIn2;
        this.tOut = (tOut != -1.0 ? tOut : Const.value0("TrapRSpikesGoOut"));
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        super.goOut(instant, ignoreOnOut);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("goIn", this.tIn * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.inGround && this.checkHeroPositionInCase() && !this.cd.has("goOut")) {
            this._level.fx.prepareRSpikes(this, 0.3, 16777215);
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("goOut", (this.tOut + (Main.ME.options.assistMode.easyTrap ? 0.3 : 0.0)) * this.cd.baseFps, false);
        }
    }

    public function checkHeroPositionInCase(): Bool {
        if (this.ang == 0.0) {
            var hero2:en.Hero = pr.Game.ME.hero;
            return hero2.cx == this.cx && hero2.cy == this.cy && pr.Game.ME.hero.yr >= 0.6;
        }
        if (this.ang == -Math.PI) {
            return Std.int(pr.Game.ME.hero.get_headX() * 0.041666666666666664) == this.cx && Std.int(pr.Game.ME.hero.get_headY() * 0.041666666666666664) == this.cy && pr.Game.ME.hero.yr <= 0.4;
        }
        if (this.ang == Math.PI * 0.5) {
            var hero3:en.Hero = pr.Game.ME.hero;
            var flag:Bool;
            if (Std.int((hero3.cx + hero3.xr) * 24.0 * 0.041666666666666664) == this.cx) {
                var hero4:en.Hero = pr.Game.ME.hero;
                flag = Std.int(((hero4.cy + hero4.yr) * 24.0 - hero4.hei * 0.5) * 0.041666666666666664) == this.cy;
            } else {
                flag = false;
            }
            return flag && pr.Game.ME.hero.xr >= 0.4;
        }
        if (this.ang == -Math.PI * 0.5) {
            var hero5:en.Hero = pr.Game.ME.hero;
            var flag2:Bool;
            if (Std.int((hero5.cx + hero5.xr) * 24.0 * 0.041666666666666664) == this.cx) {
                var hero6:en.Hero = pr.Game.ME.hero;
                flag2 = Std.int(((hero6.cy + hero6.yr) * 24.0 - hero6.hei * 0.5) * 0.041666666666666664) == this.cy;
            } else {
                flag2 = false;
            }
            return flag2 && pr.Game.ME.hero.xr <= 0.6;
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RetractableSpikes.__eclids;
    }
}
