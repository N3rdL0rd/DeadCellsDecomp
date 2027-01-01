// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class OpenChest extends tool.TwitchVote {
    @:s public var chest: en.inter.TwitchChest;

    public function new(e: en.inter.TwitchChest) {
        super();
        this.chest = e;
        super.set_oneVotePerUser(false);
        super.setDesc(Lang.t._("Ouvrez le coffre :"));
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(11);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT._("paf");
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2._("pif");
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3._("pouf");
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4._("bam");
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5._("toc");
        var langT6: GetText = Lang.t;
        nativeArray[5] = langT6._("tac");
        var langT7: GetText = Lang.t;
        nativeArray[6] = langT7._("boum");
        var langT8: GetText = Lang.t;
        nativeArray[7] = langT8._("crac");
        var langT9: GetText = Lang.t;
        nativeArray[8] = langT9._("poc");
        var langT10: GetText = Lang.t;
        nativeArray[9] = langT10._("bing");
        var langT11: GetText = Lang.t;
        nativeArray[10] = langT11._("pan");
        var words: Array<String> = cast hl.types.ArrayObj.alloc(nativeArray);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t._("OUVREZ LE COFFRE !"));
        if (this.firstVoter != null) {
            super.send(Lang.t._("Premier coup porté par @::user::.",{ user: this.firstVoter }));
        }
        super.sendChoices();
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        this.chest.voteHit(m);
    }

    public override function isSuspended(): Bool {
        if (!super.isSuspended()) {
            var dist: Float;
            if (pr.Game.ME.hero != null && this.chest != null) {
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var chest: en.inter.TwitchChest;
                chest = this.chest;
                if (chest == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (chest == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float;
                        dx = hero.cx + hero.xr - (chest.cx + chest.xr);
                        var heroCenterY: Float;
                        heroCenterY = hero.cy + hero.yr - 0.020833333333333332 * hero.hei - (chest.cy + chest.yr - 0.020833333333333332 * chest.hei);
                        distSq = dx * dx + heroCenterY * heroCenterY;
                    }
                    dist = Math.sqrt(distSq);
                }
            } else {
                return false;
            }
            return dist > 25.0;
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
