// This file has been completely decompiled.
package tool.vote;

import level.GameplayMod;
import libs.data.GetText;
import libs.misc.Lib;

class ChooseNextGameplay extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.ChooseNextGameplay);

    public var mods: haxe.ds.StringMap<GameplayMod>;

    public function new() {
        super();
        this.showPct = false;
        this.longVoteLabels = true;
        this.keepOnNextLevel = true;
        super.setDesc(GetText.inlineL113(Lang.t, "Modification du prochain niveau:", null));
        this.mods = new haxe.ds.StringMap<GameplayMod>();
        var all: Array<String> = cast Type.getEnumConstructs(GameplayMod);
        for (gp in all.copy()) {
            if (!CustomGameData.gpCanBeUsedInStream(Type.createEnum(GameplayMod, gp, null))) {
                all.remove(gp);
            }
        }
        for (gp1 in pr.Game.ME.gameplayMods) {
            all.remove(Std.string(gp1));
        }
        if (all.length < Std.int(cast 3)) {
            super.destroy();
            return;
        }
        Lib.shuffleArray((cast all : Array<Dynamic>), Std.random);
        var i: Int = 0;
        var var47: Int = Std.int(cast 3);
        while (i < var47) {
            i++;
            var k: String = all.shift();
            var var15: String = k;
            var createEnum2: Dynamic = Type.createEnum(GameplayMod, k, null);
            var e: GameplayMod = createEnum2;
            var var151: String;
            var cmdId: String;
            switch (e) {
                case ForcedDarkness:
                    cmdId = "dark";
                    var151 = cmdId;
                case DeathBombs:
                    cmdId = "bombs";
                    var151 = cmdId;
                case ExplodingDoors:
                    cmdId = "doors";
                    var151 = cmdId;
                case BloodThirst:
                    cmdId = "blood";
                    var151 = cmdId;
                case FullPoison:
                    cmdId = "poison";
                    var151 = cmdId;
                case ChickenLightning:
                    cmdId = "chicken";
                    var151 = cmdId;
                case ExtraFlyingBois:
                    cmdId = "birds";
                    var151 = cmdId;
                case InvisibleMobs:
                    cmdId = "smoke";
                    var151 = cmdId;
                case BulletHell:
                    cmdId = "shots";
                    var151 = cmdId;
                case SpikedMushrooms:
                    cmdId = "spikes";
                    var151 = cmdId;
                case SuperJumps:
                    cmdId = "jump";
                    var151 = cmdId;
                case RandomEquipment:
                    throw "cannot happened";
                default:
                    var151 = var15;
            }
            this.mods.set(var151, e);
            super.addVoteOption(var151, Lang.getGPModeDesc(e), null);
        }
        super.setForcedInitS(99999.0);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(GetText.inlineL113(Lang.t, "COMMENT VOULEZ-VOUS MODIFIER LE NIVEAU SUIVANT ?", null));
        if (this.firstVoter != null) {
            super.send(GetText.inlineL113(Lang.t, "@::user:: a voté en premier.", { _user: this.firstVoter }));
        }
        super.sendChoices();
        super.setExpireS(20.0);
    }

    public override function onExpire(): Void {
        super.onExpire();
        var v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; } = super.getOneBest(Std.random);
        if (v.cmdId == "none") {
            pr.Game.ME.nextTwitchGameplayMod = null;
        } else {
            var e: GameplayMod = this.mods.get(v.cmdId);
            pr.Game.ME.nextTwitchGameplayMod = e;
        }
    }

    public override function getCLID(): Int {
        return tool.vote.ChooseNextGameplay.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var mods2: haxe.ds.StringMap<GameplayMod> = this.mods;
        if (mods2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var9: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = mods2.keys();
            while (keys2.hasNext()) {
                var9.push(keys2.next());
            }
            var var30: Int = var9.length + 1;
            if (var30 >= 0 && var30 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var30;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var30);
                @:privateAccess out5.pos += 4;
            }
            for (var63 in var9) {
                if (var63 == null) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(var63, null);
                    var var76: Int;
                    var76 = ofString2.length + 1;
                    if (var76 >= 0 && var76 < 128) {
                        var out7: haxe.io.BytesBuffer;
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        var b6: hl.Bytes;
                        b6 = (@:privateAccess out7.b);
                        var pos6: Int;
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var76;
                    } else {
                        var out8: haxe.io.BytesBuffer;
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        var b7: hl.Bytes;
                        b7 = (@:privateAccess out8.b);
                        var pos7: Int;
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        var out9: haxe.io.BytesBuffer;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var76);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                hxbit.enumSer.Macros.Level_GameplayMod.doSerialize(__ctx, mods2.get(var63));
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mods");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PEnum("level.GameplayMod") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.vote.ChooseNextGameplay.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var28: Int;
        super.unserialize(__ctx);
                var var15: Int = __ctx.input.get(__ctx.inPos++);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var22: Int = var15;
        var var8: haxe.ds.StringMap<GameplayMod>;
        if (var15 == 0) {
            var8 = null;
        } else {
            var8 = new haxe.ds.StringMap<GameplayMod>();
            while (true) {
                var22--;
                if (var22 <= 0) {
                    break;
                }
                                var28 = __ctx.input.get(__ctx.inPos++);
                if (var28 == 128) {
                    var28 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var k0: String;
                if (var28 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var28 - 1, null);
                    __ctx.inPos += var28 - 1;
                }
                var v0: GameplayMod;
                v0 = hxbit.enumSer.Macros.Level_GameplayMod.doUnserialize(__ctx);
                var8.set(k0, v0);
            }
        }
        this.mods = var8;
    }
}
