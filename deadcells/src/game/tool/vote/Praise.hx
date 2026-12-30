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
            var k1: String = k.next();
            super.addVoteOption(k1, null, null);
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
        var log2: LogManager = pr.Game.ME.log;
        var mDisplayName: String = m.displayName;
        var random2: Float = Math.random();
        var var15: Float = 16762368 >>> 16;
        var var16: Float = var15 + ((11399693 >>> 16) - var15) * random2;
        var var35: Float = 16762368 >>> 8 & 255;
        var var18: Float = var35 + ((11399693 >>> 8 & 255) - var35) * random2;
        var var46: Float = 16762368 & 255;
        var var20: Float = var46 + ((11399693 & 255) - var46) * random2;
        log2.twitchTaunt(mDisplayName, w, Std.int((var16 > 0.0 ? var16 + 0.5 : (var16 < 0.0 ? var16 - 0.5 : 0.0))) << 16 | Std.int((var18 > 0.0 ? var18 + 0.5 : (var18 < 0.0 ? var18 - 0.5 : 0.0))) << 8 | Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0))));
    }

}
