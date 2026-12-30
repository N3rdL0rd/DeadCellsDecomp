// This file has been completely decompiled.
package tool.vote;

class DoOrDont extends tool.Cooldown.TwitchVote {
    @:s public var words: haxe.ds.StringMap<{ var c: Int; var t: String; }>;
    @:s public var reason: String;

    public function new(reason: String) {
        super();
        this.reason = reason;
        this.showPct = true;
        this.blinkOnVote = false;
        super.setDesc(reason);
        this.words = new haxe.ds.StringMap();
        var ok: Int = 1566806;
        var no: Int = 13834315;
        this.words.set("go", { t: "Do it!", c: ok });
        this.words.set("nope", { t: "Nope!", c: no });
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            super.addVoteOption(k1, null, null);
        }
        super.addAlias("yes", "go");
        super.addAlias("do", "go");
        super.addAlias("doit", "go");
        super.addAlias("no", "nope");
        super.addAlias("dont", "nope");
        super.addAlias("don't", "nope");
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(this.reason);
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var w: { var c: Int; var t: String; } = this.words.get(v.cmdId);
        pr.Game.ME.log.twitchTaunt(m.displayName, w.t, w.c);
    }

}
