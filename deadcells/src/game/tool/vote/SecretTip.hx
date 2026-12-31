// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class SecretTip extends tool.Cooldown.TwitchVote {
    public static var USER_LOCK_S: Int = 10;
    public static var GC_S: Int = 10;

    public static function onSecretFound(): Void {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return;
        }
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes2) {
            if (Std.is(v, tool.vote.SecretTip) && !v.isSuspended()) {
                v.userVotes = new haxe.ds.StringMap<Bool>();
            }
        }
    }

    @:s public var userVotesTimer: Array<{ var t: Float; var u: String; }>;
    @:s public var recentCount: Int = 0;

    public function new() {
        super();
        this.userVotesTimer = ([] : Array<{ var t: Float; var u: String; }>);
        super.set_oneVotePerUser(true);
        this.visible = false;
        super.addVoteOption("secret", null, null);
        super.addAlias("secrets", "secret");
        super.setExpireS(99999.0);
    }

    public override function markUser(u: String): Void {
        super.markUser(u);
        this.userVotesTimer.push({ u: u, t: 60 * tool.vote.SecretTip.USER_LOCK_S });
    }

    public override function acceptsVote(m: tool.TwitchMessage): Bool {
        if (super.acceptsVote(m) && pr.Game.ME.hero.cd.fastCheck.exists(427819008)) {
            return Main.ME.options.twitchSecretTip;
        }
        return false;
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        if (!this.cd.fastCheck.exists(436207616)) {
            this.recentCount = 0;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(436207616, 30.0 * this.cd.baseFps, false);
        this.recentCount++;
        var recentCount2: Int = this.recentCount;
        switch (recentCount2) {
            case 1, 2:
                pr.Game.ME.log.twitchTaunt(m.displayName, GetText.inlineL113(Lang.t, "..secret ?", null), 7629272);
            case 3, 4, 5:
                pr.Game.ME.log.twitchTaunt(m.displayName, GetText.inlineL113(Lang.t, "Secret !", null), 8716259);
            default:
                pr.Game.ME.log.twitchTaunt(m.displayName, GetText.inlineL113(Lang.t, "SECRET !!", null), 16770871);
        }
    }

    public override function update(): Void {
        super.update();
        for (v in this.userVotesTimer) {
            if (!(0.0 >= v.t) && this.userVotes.exists(v.u)) {
                v.t -= this.dt;
                if (v.t <= 0.0) {
                    this.userVotes.remove(v.u);
                }
            }
        }
        if (!this.cd._hasSetF(440401920, tool.vote.SecretTip.GC_S * this.cd.baseFps, false)) {
            var i: Int = 0;
            while (i < this.userVotesTimer.length) {
                var t2: Float;
                t2 = this.userVotesTimer[i].t;
                if (t2 <= 0.0) {
                    this.userVotesTimer.splice(i, 1);
                } else {
                    i++;
                }
            }
        }
    }
}
