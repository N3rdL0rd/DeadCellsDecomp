// This file has been completely decompiled.
package tool.vote;

class DeathTaunt extends tool.Cooldown.TwitchVote {
    @:s public var words: haxe.ds.StringMap<{ var c: Int; var s: String; }>;
    @:s public var reason: String;

    public function new(reason: String) {
        super();
        this.reason = reason;
        super.set_oneVotePerUser(false);
        this.keepOnNextLevel = true;
        this.blinkOnVote = false;
        this.locksTwitchDoor = false;
        super.setDesc(reason);
        this.words = new haxe.ds.StringMap();
        this.words.set("nooo", { s: Lang.t.get("Nooon !", null), c: 14149643 });
        this.words.set("awww", { s: "Awww...", c: 14149643 });
        this.words.set(":'(", { s: ":'(", c: 14149643 });
        this.words.set("ouch", { s: Lang.t.get("Ouch !", null), c: 14149643 });
        this.words.set("<3", { s: "<3", c: 14149643 });
        this.words.set("lol", { s: "LOL", c: 14293055 });
        this.words.set("boo", { s: "Boooo!", c: 14293055 });
        this.words.set("gitgud", { s: "Git gud!", c: 14293055 });
        this.words.set("rekt", { s: "Rekt!!", c: 14293055 });
        this.words.set("boy", { s: "Boi!", c: 6456272 });
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            super.addVoteOption(k1, null, null);
        }
        super.addAlias("booo", "boo");
        super.addAlias("boooo", "boo");
        super.addAlias("rofl", "lol");
        super.addAlias("lawl", "lol");
        super.addAlias("lool", "lol");
        super.addAlias("loool", "lol");
        super.addAlias("noo", "nooo");
        super.addAlias("noooo", "nooo");
        super.addAlias("aw", "awww");
        super.addAlias("aww", "awww");
        super.addAlias("awwww", "awww");
        super.addAlias("sad", ":'(");
        super.addAlias("toobad", ":'(");
        super.addAlias("rect", "rekt");
        super.addAlias("boi", "boy");
        super.addAlias("love", "<3");
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(this.reason);
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var w: { var c: Int; var s: String; } = this.words.get(v.cmdId);
        pr.Game.ME.log.twitchTaunt(m.displayName, w.s, w.c);
    }

}
