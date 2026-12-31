// This file has been completely decompiled.
package tool.vote;

import ui.LogManager;

class Taunt extends tool.Cooldown.TwitchVote {
    @:s public var words: haxe.ds.StringMap<String>;
    @:s public var reason: String;

    public function new(reason: String) {
        super();
        this.reason = reason;
        super.set_oneVotePerUser(false);
        this.keepOnNextLevel = true;
        this.blinkOnVote = false;
        this.locksTwitchDoor = false;
        super.setDesc(reason);
        this.words = new haxe.ds.StringMap<String>();
        this.words.set("nooo", "Nooo!");
        this.words.set("awww", "Awww...");
        this.words.set(":'(", ":'(");
        this.words.set("ouch", "Ouch!");
        this.words.set("lol", "LOL");
        this.words.set("boo", "Boooo!");
        this.words.set("gitgud", "Git gud!");
        this.words.set("rekt", "Rekt!!");
        this.words.set("boy", "Boi!");
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k: String = k.next();
            super.addVoteOption(k, null, null);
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
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(this.reason);
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var w: String = this.words.get(v.cmdId);
        var log: LogManager = pr.Game.ME.log;
        var mDisplayName: String = m.displayName;
        var random: Float = Math.random();
        var red: Float = 15340901 >>> 16;
        var mixedRed: Float = red + ((14968347 >>> 16) - red) * random;
        var green: Float = 15340901 >>> 8 & 255;
        var mixedGreen: Float = green + ((14968347 >>> 8 & 255) - green) * random;
        var value6: Float = 15340901 & 255;
        var value7: Float = value6 + ((14968347 & 255) - value6) * random;
        log.twitchTaunt(mDisplayName, w, Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))));
    }
}
