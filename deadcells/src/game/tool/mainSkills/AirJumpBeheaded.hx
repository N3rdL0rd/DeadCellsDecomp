// This file has been completely decompiled.
package tool.mainSkills;

import tool.GameAction;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.HParticle;

class AirJumpBeheaded extends tool.mainSkills.AirJump {
    public function new(hero: en.Hero, game: pr.Game, skillInfos: Data.Hero_skills) {
        super(hero, game, skillInfos);
    }

    public override function onStart(): Void {
        var pow: Float = (super.get_airJumps() == 0 ? 1.0 : 0.6);
        this.holdDoubleJumpLock = Const.value0("HeroHoldDoubleJumpLock") * pow;
        super.onStart();
        var self = this;
        this.hero.ignoreGround = null;
        this.hero.fallStartY = this.hero.getFootY();
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        this.hero.dy = -cast(this.skillInfos.props.power, Float) * pow;
        if (this.hero.affects[61].length > 0) {
            var newDy: Float = self.hero.dy - cast(Data.item.byId.get("Wings").props.bonus, Float);
            self.hero.dy = newDy;
        }
        if (this.hero.affects[62].length > 0) {
            var newDy: Float = self.hero.dy - cast(Data.item.byId.get("CollectorSpin").props.speed2, Float);
            self.hero.dy = newDy;
        }
        if (this.hero.affects[4].length > 0) {
            this.hero.removeAllAffects(4);
        }
        var p: HParticle = this.hero._level.fx.playAnimOld("fxAirDash", this.hero.getFootX(), this.hero.getFootY(), 1, 0.5, cast 1, true);
        if (super.get_airJumps() >= 2) {
            {
                p.colorize(65535);
            }
        }
        p.a = 0.4;
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.7 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.7;
        var consoleCmdId: String = this.hero.getSkinInfo().consoleCmdId;
        if (consoleCmdId == "sklaus") {
            this.hero._level.lAudio.playEvent(hxd.Res.sfx.hero.xmas_jump2, 0.5, null, null);
        } else {
            this.hero._level.lAudio.playEvent(hxd.Res.sfx.hero.jump, 0.5, null, null);
        }
        var plants: Array<en.ltrap.CarnivorousPlant> = this.hero._level.getEntities(en.ltrap.CarnivorousPlant);
        for (plant in plants) {
            var flag: Bool;
            if (plant.cd.has("open") && Math.abs(plant.cx - this.hero.cx) <= 2.0 && plant.cy >= this.hero.cy) {
                flag = plant.getFootY() <= this.hero.getFootY() + 48.0;
            } else {
                flag = false;
            }
            if (flag) {
                plant.bumpEntity(this.hero);
                break;
            }
        }
    }

    public override function startDoubleJumpTutorial(): Void {
        if (Main.ME.options.controlTuto && this.hero._level.game.user.tutorial.tryToStart("doubleJump")) {
            var e: LightTip = this.hero.createTutoTip();
            e.addControl(GameAction.JUMP);
            e.addText("+", null);
            e.addControl(GameAction.JUMP);
            e.addText(Lang.t._("Double saut"), null);
        }
    }
}
