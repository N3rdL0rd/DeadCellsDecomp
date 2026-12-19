// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class OpenChest extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.OpenChest);

    public var chest: en.inter.TwitchChest;

    public function new(e: en.inter.TwitchChest) {
        super();
        this.chest = e;
        super.set_oneVotePerUser(false);
        super.setDesc(GetText.inlineL113(Lang.t, "Ouvrez le coffre :", null));
        var var9: hl.NativeArray<String> = new hl.NativeArray<String>(11);
        var langT: GetText = Lang.t;
        var9[0] = GetText.inlineL113(langT, "paf", null);
        var langT2: GetText = Lang.t;
        var9[1] = GetText.inlineL113(langT2, "pif", null);
        var langT3: GetText = Lang.t;
        var9[2] = GetText.inlineL113(langT3, "pouf", null);
        var langT4: GetText = Lang.t;
        var9[3] = GetText.inlineL113(langT4, "bam", null);
        var langT5: GetText = Lang.t;
        var9[4] = GetText.inlineL113(langT5, "toc", null);
        var langT6: GetText = Lang.t;
        var9[5] = GetText.inlineL113(langT6, "tac", null);
        var langT7: GetText = Lang.t;
        var9[6] = GetText.inlineL113(langT7, "boum", null);
        var langT8: GetText = Lang.t;
        var9[7] = GetText.inlineL113(langT8, "crac", null);
        var langT9: GetText = Lang.t;
        var9[8] = GetText.inlineL113(langT9, "poc", null);
        var langT10: GetText = Lang.t;
        var9[9] = GetText.inlineL113(langT10, "bing", null);
        var langT11: GetText = Lang.t;
        var9[10] = GetText.inlineL113(langT11, "pan", null);
        var words: Array<String> = cast hl.types.ArrayObj.alloc(var9);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
        super.addVoteOption(words.splice(Std.random(words.length), 1)[0], null, null);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(GetText.inlineL113(Lang.t, "OUVREZ LE COFFRE !", null));
        if (this.firstVoter != null) {
            super.send(GetText.inlineL113(Lang.t, "Premier coup porté par @::user::.", { _user: this.firstVoter }));
        }
        super.sendChoices();
    }

    public override function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        super.onVote(m, v, alias);
        this.chest.voteHit(m);
    }

    public override function isSuspended(): Bool {
        if (!super.isSuspended()) {
            var var6: Float;
            if (pr.Game.ME.hero != null && this.chest != null) {
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var chest2: en.inter.TwitchChest;
                chest2 = this.chest;
                if (chest2 == null) {
                    var6 = 99999.0;
                } else {
                    var var19: Float;
                    if (chest2 == null) {
                        var19 = 99999.0;
                    } else {
                        var var25: Float;
                        var25 = hero2.cx + hero2.xr - (chest2.cx + chest2.xr);
                        var var38: Float;
                        var38 = hero2.cy + hero2.yr - 0.020833333333333332 * hero2.hei - (chest2.cy + chest2.yr - 0.020833333333333332 * chest2.hei);
                        var19 = var25 * var25 + var38 * var38;
                    }
                    var6 = Math.sqrt(var19);
                }
            } else {
                return false;
            }
            return var6 > 25.0;
        }
        return true;
    }

    public override function update(): Void {
        super.update();
        var chest2: en.inter.TwitchChest = this.chest;
        if (chest2.life > 0 && !chest2.destroyed) {
            return;
        }
        super.dispose();
    }

    public override function getCLID(): Int {
        return tool.vote.OpenChest.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.chest);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("chest");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.TwitchChest"));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.vote.OpenChest.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.chest = (cast __ctx.getRef(en.inter.TwitchChest, en.inter.TwitchChest.__clid) : en.inter.TwitchChest);
    }
}
