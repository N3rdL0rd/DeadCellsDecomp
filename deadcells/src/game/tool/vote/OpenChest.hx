// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class OpenChest extends tool.Cooldown.TwitchVote {
    @:s public var chest: en.inter.TwitchChest;

    public function new(e: en.inter.TwitchChest) {
        super();
        this.chest = e;
        super.set_oneVotePerUser(false);
        super.setDesc(Lang.t.get("Ouvrez le coffre :",null));
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(11);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT.get("paf",null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2.get("pif",null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3.get("pouf",null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4.get("bam",null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5.get("toc",null);
        var langT6: GetText = Lang.t;
        nativeArray[5] = langT6.get("tac",null);
        var langT7: GetText = Lang.t;
        nativeArray[6] = langT7.get("boum",null);
        var langT8: GetText = Lang.t;
        nativeArray[7] = langT8.get("crac",null);
        var langT9: GetText = Lang.t;
        nativeArray[8] = langT9.get("poc",null);
        var langT10: GetText = Lang.t;
        nativeArray[9] = langT10.get("bing",null);
        var langT11: GetText = Lang.t;
        nativeArray[10] = langT11.get("pan",null);
        var words: Array<String> = cast hl.types.ArrayObj.alloc(nativeArray);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t.get("OUVREZ LE COFFRE !",null));
        if (this.firstVoter != null) {
            super.send(Lang.t.get("Premier coup porté par @::user::.",{ _user: this.firstVoter }));
        }
        super.sendChoices();
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        this.chest.voteHit(m);
    }

    public override function isSuspended(): Bool {
        if (!super.isSuspended()) {
            var value: Float;
            if (pr.Game.ME.hero != null && this.chest != null) {
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var chest: en.inter.TwitchChest;
                chest = this.chest;
                if (chest == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (chest == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = hero.cx + hero.xr - (chest.cx + chest.xr);
                        var value4: Float;
                        value4 = hero.cy + hero.yr - 0.020833333333333332 * hero.hei - (chest.cy + chest.yr - 0.020833333333333332 * chest.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
            } else {
                return false;
            }
            return value > 25.0;
        }
        return true;
    }

    public override function update(): Void {
        super.update();
        var chest: en.inter.TwitchChest = this.chest;
        if (chest.life > 0 && !chest.destroyed) {
            return;
        }
        super.dispose();
    }
}
