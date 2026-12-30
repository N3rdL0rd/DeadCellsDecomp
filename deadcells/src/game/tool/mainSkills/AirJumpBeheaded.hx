// This file has been completely decompiled.
package tool.mainSkills;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.HParticle;

class AirJumpBeheaded extends tool.mainSkills.AirJump {
    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function onStart(): Void {
        var pow_: Float = (super.get_airJumps() == 0 ? 1.0 : 0.6);
        this.holdDoubleJumpLock = 0.2 * pow_;
        super.onStart();
        var self = this;
        this.hero.ignoreGround = null;
        var hero3: en.Hero = this.hero;
        this.hero.fallStartY = (hero3.cy + hero3.yr) * 24.0;
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        this.hero.dy = -cast(this.skillInfos.props.power, Float) * pow_;
        if (this.hero.affects[61].length > 0) {
            var newDy: Float = self.hero.dy - cast((cast Data.item.byId.get("Wings") : Rows.ItemRow2).props.bonus, Float);
            self.hero.dy = newDy;
        }
        if (this.hero.affects[62].length > 0) {
            var newDy: Float = self.hero.dy - cast((cast Data.item.byId.get("CollectorSpin") : Rows.ItemRow2).props.speed2, Float);
            self.hero.dy = newDy;
        }
        if (this.hero.affects[4].length > 0) {
            this.hero.removeAllAffects(4);
        }
        var hero4: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        var p: HParticle = this.hero._level.fx.playAnimOld("fxAirDash", (hero4.cx + hero4.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0, 1, 0.5, cast 1, true);
        if (super.get_airJumps() >= 2) {
            {
                var rtRgbMix: Float = 1.0;
                var rFrom: Float = (((16777215 : UInt) >>> 16) : UInt);
                var rMix: Float = rFrom + ((((65535 : UInt) >>> 16) : UInt) - rFrom) * rtRgbMix;
                p.r = Std.int((rMix > 0.0 ? rMix + 0.5 : (rMix < 0.0 ? rMix - 0.5 : 0.0))) / 255.0;
                var gFrom: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var gMix: Float = gFrom + ((((65535 : UInt) >>> 8 & 255) : UInt) - gFrom) * rtRgbMix;
                p.g = Std.int((gMix > 0.0 ? gMix + 0.5 : (gMix < 0.0 ? gMix - 0.5 : 0.0))) / 255.0;
                var bFrom: Float = (((16777215 : UInt) & 255) : UInt);
                var bMix: Float = bFrom + ((((65535 : UInt) & 255) : UInt) - bFrom) * rtRgbMix;
                p.b = Std.int((bMix > 0.0 ? bMix + 0.5 : (bMix < 0.0 ? bMix - 0.5 : 0.0))) / 255.0;
            }
        }
        p.a = 0.4;
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.7 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.7;
        var consoleCmdId2: String = this.hero.getSkinInfo().consoleCmdId;
        if (consoleCmdId2 == "sklaus") {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/xmas_jump2.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
        }
        var plants: Array<en.ltrap.CarnivorousPlant> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 4550);
        for (plant in plants) {
            var var51: Bool;
            if (plant.cd.fastCheck.exists(201326592) && Math.abs(plant.cx - this.hero.cx) <= 2.0 && plant.cy >= this.hero.cy) {
                var hero5: en.Hero = this.hero;
                var51 = (plant.cy + plant.yr) * 24.0 <= (hero5.cy + hero5.yr) * 24.0 + 48.0;
            } else {
                var51 = false;
            }
            if (var51) {
                plant.bumpEntity(this.hero);
                break;
            }
        }
    }

    public override function startDoubleJumpTutorial(): Void {
        if (Main.ME.options.controlTuto && this.hero._level.game.user.tutorial.tryToStart("doubleJump")) {
            var e: LightTip = this.hero.createTutoTip();
            e.addControl(0);
            e.addText("+", null);
            e.addControl(0);
            e.addText(GetText.inlineL113(Lang.t, "Double saut", null), null);
        }
    }
}
