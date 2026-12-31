// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;
import ui.LogManager;

class Encourage extends tool.Cooldown.TwitchVote {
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
        this.words.set("cheers", Lang.t.get("Courage !",null));
        this.words.set("goodluck", Lang.t.get("Bonne chance !",null));
        this.words.set("go", Lang.t.get("Vas y !",null));
        this.words.set("doit", "Do it!");
        this.words.set("boi", "Boi!");
        this.words.set("<3", "<3");
        var k: { function hasNext(): Bool; function next(): String; } = this.words.keys();
        while (k.hasNext()) {
            var k: String = k.next();
            super.addVoteOption(k, null, null);
        }
        super.addAlias("gl", "goodluck");
        super.addAlias("boy", "boi");
        super.addAlias("cheer", "cheers");
        super.addAlias("love", "<3");
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(this.reason);
        super.sendChoices();
        super.setExpireS(10.0);
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        var w: String = this.words.get(v.cmdId);
        var log: LogManager = pr.Game.ME.log;
        var mDisplayName: String = m.displayName;
        var random: Float = Math.random();
        var red: Float = 8453888 >>> 16;
        var mixedRed: Float = red + ((65529 >>> 16) - red) * random;
        var green: Float = 8453888 >>> 8 & 255;
        var mixedGreen: Float = green + ((65529 >>> 8 & 255) - green) * random;
        var value6: Float = 8453888 & 255;
        var value7: Float = value6 + ((65529 & 255) - value6) * random;
        log.twitchTaunt(mDisplayName, w, Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))));
    }
}
