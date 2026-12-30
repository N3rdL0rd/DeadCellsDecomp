// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;
import ui.LogManager;

class FallTaunt extends tool.Cooldown.TwitchVote {
    @:s public var words: haxe.ds.StringMap<String>;

    public function new() {
        super();
        super.set_oneVotePerUser(false);
        this.keepOnNextLevel = true;
        this.blinkOnVote = false;
        this.locksTwitchDoor = false;
        super.setDesc(GetText.inlineL113(Lang.t, "Aaaaaah !", null));
        this.words = new haxe.ds.StringMap<String>();
        this.words.set("nicefall", GetText.inlineL113(Lang.t, "Joli plongeon !", null));
        this.words.set("ahah", GetText.inlineL113(Lang.t, "Ah ah ah", null));
        this.words.set("lol", "LOL");
        this.words.set("rofl", "ROFL");
        this.words.set("boy", "Boi!");
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            super.addVoteOption(k1, null, null);
        }
        super.addAlias("nice", "nicefall");
        super.addAlias("haha", "ahah");
        super.addAlias("boi", "boy");
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(GetText.inlineL113(Lang.t, "Aaaaaah !", null));
        super.sendChoices();
        super.setExpireS(10.0);
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var w: String = this.words.get(v.cmdId);
        var log2: LogManager = pr.Game.ME.log;
        var mDisplayName: String = m.displayName;
        var random2: Float = Math.random();
        var var15: Float = 15340901 >>> 16;
        var var16: Float = var15 + ((14968347 >>> 16) - var15) * random2;
        var var35: Float = 15340901 >>> 8 & 255;
        var var18: Float = var35 + ((14968347 >>> 8 & 255) - var35) * random2;
        var var46: Float = 15340901 & 255;
        var var20: Float = var46 + ((14968347 & 255) - var46) * random2;
        log2.twitchTaunt(mDisplayName, w, Std.int((var16 > 0.0 ? var16 + 0.5 : (var16 < 0.0 ? var16 - 0.5 : 0.0))) << 16 | Std.int((var18 > 0.0 ? var18 + 0.5 : (var18 < 0.0 ? var18 - 0.5 : 0.0))) << 8 | Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0))));
    }

}
