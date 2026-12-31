// This file has been completely decompiled.
package tool.mainSkills;

import ui.HUD;
import libs.data.GetText;
import libs.misc.Color;
import UserStats;

class HealCaptainChicken extends tool.mainSkills.Heal {
    @:s public var healCalls: Int;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
        this.healCalls = 0;
    }

    public override function isEnabled(): Bool {
        return super.isEnabled() && en.tpet.CaptainChicken.getCurrent() != null;
    }

    public override function init(): Void {
        super.init();
        this.hold = true;
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (this.hero.cd.fastCheck.exists(819986432)) {
            this.triggerHeal();
        }
    }

    public override function onStart(): Void {
        super.onStart();
        var healCalls2: Int = this.healCalls++;
        var u: String;
        if (healCalls2 >= 3) {
            var cur = en.tpet.CaptainChicken.getCurrent();
            u = cur == null ? null : cur.userNick;
            var gameTwitch: tool.TwitchIrc = this.hero._level.game.twitch;
            var msg = GetText.inlineL113(Lang.t, "::user:: a été destitué du rôle de Poulet car il ne répondait pas.", { _user: "@" + u });
            gameTwitch.sendMessage(gameTwitch.mainChannel == null ? "__main" : gameTwitch.mainChannel, msg);
            this.hero._level.game.log.twitch(GetText.inlineL113(Lang.t, "Votre poulet ::user:: ne répond pas, un nouveau vote a été lancé.", { _user: "@" + u }), null, 16711680, Assets.getItem("Flask1"));
            this.hero._level.game.banCurrentChicken();
        } else {
            var cur2 = en.tpet.CaptainChicken.getCurrent();
            u = cur2 == null ? null : cur2.userNick;
            this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Soin demandé à ::user:: (tentative ::n::)", { _user: "@" + u, _n: this.healCalls }), 5820824, Assets.getItem("Flask1"), 0.66);
            if (this.hero._level.game.data.twitchNewVoteSystem) {
                this.hero._level.game.sendTwitchExtensionMessage("needHealing", haxe.format.JsonPrinter.print({ count: this.healCalls }, null, null));
            } else {
                var gameTwitch2: tool.TwitchIrc = this.hero._level.game.twitch;
                var msg2 = GetText.inlineL113(Lang.t, "Poulet ::user::, j'ai besoin d'un soin : choisissez \"::cmdYes::\" ou \"::cmdNo::\".", { _user: "@" + u, _cmdYes: ["heal", "potion", "life"].join("\", \""), _cmdNo: "noheal" });
                gameTwitch2.sendMessage(gameTwitch2.mainChannel == null ? "__main" : gameTwitch2.mainChannel, msg2);
            }
        }
    }

    public function triggerHeal(): Void {
        this.hero.cd._unsetK(819986432);
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/use_potion.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        if (this.hero._level.game.user.br_hasInfection() && this.hero._level.game.data.heroInfection > 0.0 && (this.hero._level.game.data.cgData == null || !this.hero._level.game.data.cgData.potionHealInfectionDisabled)) {
            if (!this.cd._hasSetF(1245708288, 1.5 * this.cd.baseFps, false)) {
                this.hero.removeInfection(cast(this.skillInfos.props.count, Int), null, null);
            }
        }
        var pct: Null<Float>;
        if (this.hero.inventory.hasItem("P_Hot")) {
            pct = (cast Data.item.byId.get("P_Hot") : Rows.ItemRow2).props.prct2;
        } else {
            if (this.hero.inventory.hasItem("P_QuickHeal")) {
                pct = (cast Data.item.byId.get("P_QuickHeal") : Rows.ItemRow2).props.prct2;
            } else {
                pct = this.skillInfos.props.power;
            }
        }
        if (this.hero.inventory.hasItem("P_Health")) {
            pct = 0;
        }
        var v: Int = Std.int(cast(pct, Float) * this.hero.maxLife);
        var d: Float = 1.0;
        if (this.hero.inventory.hasItem("P_Hot")) {
            d = cast((cast Data.item.byId.get("P_Hot") : Rows.ItemRow2).props.duration, Float);
        } else {
            if (this.hero.inventory.hasItem("P_QuickHeal")) {
                d = cast((cast Data.item.byId.get("P_QuickHeal") : Rows.ItemRow2).props.duration2, Float);
            }
        }
        new pow.Heal(this.hero, v, d, null);
        (cast this : tool.mainSkills.Heal).set_healings((cast this : tool.mainSkills.Heal).get_healings() - 1);
        this.healCalls = 0;
        HUD.ME.setHealings(super.get_healings(), super.get_maxHealings());
        this.hero._level.game.data.corruptedHealingKillCount = 0;
        var c: Null<Int> = this.skillInfos.props.color;
        var hero3: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, cast(c, Int), 288.0, cast 2, 0.5, null);
        var hero4: en.Hero = this.hero;
        var var210: Int = cast(c, Int);
        var hue2: { var b: Int; var g: Int; var r: Int; } = Color.hue({ r: var210 >> 16 & 255, g: var210 >> 8 & 255, b: var210 & 255 }, 0.2);
        hero4.setHeadMode(tool.HeadMode.Fire(cast(c, Int), hue2.r << 16 | hue2.g << 8 | hue2.b), 0.75, null);
        this.hero._level.fx.multiFlashBangS(cast(c, Int), 0.15, 0.1, 0.6);
        this.hero._level.fx.flaskHeal(this.hero, cast(c, Int));
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.healUsed++;
        super.onEnd();
    }

    public override function prepare(): Bool {
        if (super.get_healings() <= 0) {
            if (!this.cd._hasSetF(1249902592, 0.65 * this.cd.baseFps, false)) {
                this.hero._level.fx.flaskDepleted(this.hero, 16711680);
            }
            return false;
        }
        if (!this.canUse()) {
            this.hero._level.fx.flaskDepleted(this.hero, 16711680);
            this.hero.popError(GetText.inlineL113(Lang.t, "Pas besoin de soin", null), null);
            return false;
        }
        if (this.hero._level.game.data.twitchChicken && !this.cd._hasSetF(1251999744, 5.0 * this.cd.baseFps, false)) {
            super.start();
            return true;
        }
        return false;
    }

    public override function canUse(): Bool {
        if (super.canUse()) {
            var hero2: en.Hero = this.hero;
            if (hero2.life >= hero2.maxLife && !this.hero.inventory.hasItem("P_CorruptedHealing") && (!(0.0 < this.hero._level.game.data.heroInfection) || this.hero._level.game.data.cgData != null && this.hero._level.game.data.cgData.potionHealInfectionDisabled)) {
                return this.hero.inventory.hasEquipedTag("RefillOnFlaskUse");
            }
            return true;
        }
        return false;
    }

    public override function onFountainRefill(): Void {
        super.onFountainRefill();
        if (!this.isEnabled()) {
            return;
        }
        var var7: Bool;
        if (super.get_healings() < super.get_maxHealings()) {
            var hero2: en.Hero = this.hero;
            var7 = hero2.life < hero2.maxLife;
        } else {
            var7 = false;
        }
        if (var7) {
            this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Fiole de soin remplie et PV restaurés", null), 16777215, null, null);
        } else {
            var hero3: en.Hero = this.hero;
            if (hero3.life < hero3.maxLife) {
                this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "PV restaurés", null), 16777215, null, null);
            } else {
                if (super.get_healings() < super.get_maxHealings()) {
                    this.hero._level.game.log.text(GetText.inlineL113(Lang.t, "Fiole de soin remplie", null), 16777215, null, null);
                }
            }
        }
        this.hero._level.fx.flaskHeal(this.hero, 2337619);
    }
}
