// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class BecomeBoss extends tool.Cooldown.TwitchVote {
    public static var ALL_COMMANDS: Array<String> = ["zombies", "flies", "bombs", "rain"];

    public var prevNumVoter: Int = 0;

    public function new() {
        super();
        this.longVoteLabels = true;
        super.set_keepDisplayNames(true);
        super.setForcedInitS(99999.0);
        super.setDesc(Lang.t.get("Voulez-vous être le Boss?",null));
        super.addVoteOption("boss", null, null);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t.get("Voulez-vous être le Boss?",null));
        if (this.firstVoter != null) {
            super.send(Lang.t.get("::user:: s'est proposé(e) en premier !",{ _user: "@" + this.firstVoter }));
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
            var k1: String = k.next();
            numVoter++;
        }
        if (this.prevNumVoter < numVoter) {
            var inlineL113: String = (numVoter == 1 ? Lang.t.get("::num:: personne en lice !",{ _num: numVoter }) : Lang.t.get("::num:: personnes en lice !",{ _num: numVoter }));
            this.votes[0].label = inlineL113;
            super.onResize();
            this.prevNumVoter = numVoter;
        }
    }

    public override function onExpire(): Void {
        super.onExpire();
        var all: Array<String> = ([] : Array<String>);
        var k: { function hasNext(): Bool; function next(): String; } = this.userVotes.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            var current: en.tpet.CaptainChicken;
            current = en.tpet.CaptainChicken.getCurrent();
            if (current != null && current.userNick == k1) {
                continue;
            }
            all.push(k1);
        }
        if (all.length > 0) {
            var u: String = all[Std.random(all.length)];
            var displayName: String = (this.userDisplayNames != null && this.userDisplayNames.exists(u)) ? this.userDisplayNames.get(u) : "@" + u;
            super.send(Lang.t.get("Le Boss est ::user:: !",{ _user: displayName }));
            super.send(Lang.t.get("::user:: est le Boss ! Il peut lancer une attaque spéciale toutes les ::t:: secondes (commandes : ::cmds::) !",{ _cmds: "\"" + tool.vote.BecomeBoss.ALL_COMMANDS.join("\", \"") + "\"", _t: (20 : Float), _user: displayName }));
            pr.Game.ME.log.twitch(Lang.t.get("Le Boss est ::user:: !",{ _user: displayName }), null, null, Assets.getItem("Flask1"));
            pr.Game.ME.data.twitchBossUser = u;
            pr.Game.ME.data.twitchBossDisplayName = displayName;
        }
    }
}
