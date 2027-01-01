// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class BecomeBoss extends tool.TwitchVote {
    public static var ALL_COMMANDS: Array<String> = ["zombies", "flies", "bombs", "rain"];

    public var prevNumVoter: Int = 0;

    public function new() {
        super();
        this.longVoteLabels = true;
        super.set_keepDisplayNames(true);
        super.setForcedInitS(99999.0);
        super.setDesc(Lang.t._("Voulez-vous être le Boss?"));
        super.addVoteOption("boss", null, null);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t._("Voulez-vous être le Boss?"));
        if (this.firstVoter != null) {
            super.send(Lang.t._("::user:: s'est proposé(e) en premier !",{ user: "@" + this.firstVoter }));
        }
        super.sendChoices();
        super.setExpireS(15.0);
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
            var k2: String = k.next();
            var current: en.tpet.CaptainChicken = en.tpet.CaptainChicken.getCurrent();
            if (current != null && current.userNick == k2) {
                continue;
            }
            all.push(k2);
        }
        if (all.length > 0) {
            var u: String = all[Std.random(all.length)];
            var displayName: String = (this.userDisplayNames != null && this.userDisplayNames.exists(u)) ? this.userDisplayNames.get(u) : "@" + u;
            super.send(Lang.t._("Le Boss est ::user:: !",{ user: displayName }));
            super.send(Lang.t._("::user:: est le Boss ! Il peut lancer une attaque spéciale toutes les ::t:: secondes (commandes : ::cmds::) !",{ cmds: "\"" + tool.vote.BecomeBoss.ALL_COMMANDS.join("\", \"") + "\"", t: (Const.value0("TwitchBossActionCooldown") : Float), user: displayName }));
            pr.Game.ME.log.twitch(Lang.t._("Le Boss est ::user:: !",{ user: displayName }), null, null, Assets.getItem("Flask1"));
            pr.Game.ME.data.twitchBossUser = u;
            pr.Game.ME.data.twitchBossDisplayName = displayName;
        }
    }
}
