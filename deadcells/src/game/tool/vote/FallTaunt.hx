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
        super.setDesc(Lang.t.get("Aaaaaah !",null));
        this.words = new haxe.ds.StringMap<String>();
        this.words.set("nicefall", Lang.t.get("Joli plongeon !",null));
        this.words.set("ahah", Lang.t.get("Ah ah ah",null));
        this.words.set("lol", "LOL");
        this.words.set("rofl", "ROFL");
        this.words.set("boy", "Boi!");
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k: String = k.next();
            super.addVoteOption(k, null, null);
        }
        super.addAlias("nice", "nicefall");
        super.addAlias("haha", "ahah");
        super.addAlias("boi", "boy");
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t.get("Aaaaaah !",null));
        super.sendChoices();
        super.setExpireS(10.0);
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
