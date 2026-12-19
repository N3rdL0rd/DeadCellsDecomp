// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class BecomeBoss extends tool.Cooldown.TwitchVote {
    public static var ALL_COMMANDS: Array<Dynamic> = ["zombies", "flies", "bombs", "rain"];
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.BecomeBoss);

    public var prevNumVoter: Int;

    public function new() {
        this.prevNumVoter = 0;
        super();
        this.longVoteLabels = true;
        super.set_keepDisplayNames(true);
        super.setForcedInitS(99999.0);
        super.setDesc(GetText.inlineL113(Lang.t, "Voulez-vous être le Boss?", null));
        super.addVoteOption("boss", null, null);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(GetText.inlineL113(Lang.t, "Voulez-vous être le Boss?", null));
        if (this.firstVoter != null) {
            super.send(GetText.inlineL113(Lang.t, "::user:: s'est proposé(e) en premier !", { _user: "@" + this.firstVoter }));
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
            var var20: String;
            if (numVoter == 1) {
                var20 = GetText.inlineL113(Lang.t, "::num:: personne en lice !", { _num: numVoter });
            } else {
                var20 = GetText.inlineL113(Lang.t, "::num:: personnes en lice !", { _num: numVoter });
            }
            this.votes[0].label = var20;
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
            var displayName: String;
            if (this.userDisplayNames != null && this.userDisplayNames.exists(u)) {
                displayName = this.userDisplayNames.get(u);
            } else {
                displayName = "@" + u;
            }
            super.send(GetText.inlineL113(Lang.t, "Le Boss est ::user:: !", { _user: displayName }));
            super.send(GetText.inlineL113(Lang.t, "::user:: est le Boss ! Il peut lancer une attaque spéciale toutes les ::t:: secondes (commandes : ::cmds::) !", { _cmds: "\"" + tool.vote.BecomeBoss.ALL_COMMANDS.join("\", \"") + "\"", _t: cast 20, _user: displayName }));
            pr.Game.ME.log.twitch(GetText.inlineL113(Lang.t, "Le Boss est ::user:: !", { _user: displayName }), null, null, Assets.getItem("Flask1"));
            pr.Game.ME.data.twitchBossUser = u;
            pr.Game.ME.data.twitchBossDisplayName = displayName;
        }
    }

    public override function getCLID(): Int {
        return tool.vote.BecomeBoss.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevNumVoter = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
