// This file has been completely decompiled.
package tool.vote;

import ui.LogManager;

class Praise extends tool.Cooldown.TwitchVote {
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
        this.words.set("gg", "GG!");
        this.words.set("woot", "Woot!");
        this.words.set("nice", "Nice!");
        this.words.set("great", "Great!");
        this.words.set("cool", "Cool!");
        this.words.set("easy", "Easy!");
        this.words.set("gud", "Got gud!");
        this.words.set("notbad", "Not bad.");
        this.words.set("boy", "Boi!");
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k: String = k.next();
            super.addVoteOption(k, null, null);
        }
        super.addAlias("ez", "easy");
        super.addAlias("boi", "boy");
        super.addAlias("good", "gud");
        super.addAlias("noice", "nice");
        super.addAlias("kewl", "cool");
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
        var red: Float = 16762368 >>> 16;
        var mixedRed: Float = red + ((11399693 >>> 16) - red) * random;
        var green: Float = 16762368 >>> 8 & 255;
        var mixedGreen: Float = green + ((11399693 >>> 8 & 255) - green) * random;
        var value6: Float = 16762368 & 255;
        var value7: Float = value6 + ((11399693 & 255) - value6) * random;
        log.twitchTaunt(mDisplayName, w, Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))));
    }
}
