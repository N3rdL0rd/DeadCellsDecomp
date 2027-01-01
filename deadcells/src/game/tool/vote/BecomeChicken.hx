// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class BecomeChicken extends tool.TwitchVote {
    public var prevNumVoter: Int = 0;

    public function new() {
        super();
        this.onlyChoiceCmd = true;
        this.longVoteLabels = true;
        super.set_keepDisplayNames(true);
        super.setForcedInitS(99999.0);
        super.setDesc(Lang.t._("Voulez-vous être le Poulet sur ce niveau ?"));
        super.addVoteOption("pickme", null, null);
        super.addAlias("pick", "pickme");
        super.addAlias("me", "pickme");
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t._("Voulez-vous être le Poulet sur le niveau \"::level::\" ?",{ level: Lang.t.get(pr.Game.ME.curLevel.map.infos.name, null) }));
        if (this.firstVoter != null) {
            super.send(Lang.t._("::user:: s'est proposé(e) en premier !",{ user: "@" + this.firstVoter }));
        }
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function acceptsVote(m: tool.TwitchMessage): Bool {
        if (super.acceptsVote(m)) {
            return !pr.Game.ME.data.twitchBans.exists(m.user);
        }
        return false;
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var numVoter: Int = 0;
        var k: { function hasNext(): Bool; function next(): String; } = this.userVotes.keys();
        while (k.hasNext()) {
            var k: String = k.next();
            numVoter++;
        }
        if (this.prevNumVoter < numVoter) {
            var text: String = (numVoter == 1 ? Lang.t._("::num:: personne en lice !",{ num: numVoter }) : Lang.t._("::num:: personnes en lice !",{ num: numVoter }));
            this.votes[0].label = text;
            super.onResize();
            this.prevNumVoter = numVoter;
        }
    }

    public override function onExpire(): Void {
        super.onExpire();
        var all: Array<String> = ([] : Array<String>);
        var k: { function hasNext(): Bool; function next(): String; } = this.userVotes.keys();
        while (k.hasNext()) {
            var k2: String;
            k2 = k.next();
            if (pr.Game.ME.data.twitchBossUser != k2) {
                all.push(k2);
            }
        }
        if (all.length > 0) {
            var u: String = all[Std.random(all.length)];
            var displayName: String = (this.userDisplayNames != null && this.userDisplayNames.exists(u) ? this.userDisplayNames.get(u) : "@" + u);
            super.send(Lang.t._("Le Poulet est ::user:: !",{ user: displayName }));
            super.send(Lang.t._("::user:: est le Poulet ! Il peut taper \"::cmdYes::\" pour utiliser 1 charge de potion de soin, \"::cmdNo::\" pour refuser une demande de soin ou \"::cmdResign::\" pour abandonner ce rôle. Enfin, il peut entrer \"@::player:: votre message\" pour faire parler le Poulet en jeu !",{ cmdYes: ["heal", "potion", "life"].join("\", \""), cmdNo: "noheal", cmdResign: "resign", user: displayName, player: pr.Game.ME.twitch.playerUser }));
            pr.Game.ME.log.twitch(Lang.t._("Le Poulet est ::user:: !",{ user: displayName }), null, null, Assets.getItem("Flask1"));
            (new en.tpet.CaptainChicken(pr.Game.ME.curLevel, pr.Game.ME.hero, u, displayName)).init();
            pr.Game.ME.hero.mainSkillsManager.updateHealingTimers();
        }
    }
}
