// This file has been completely decompiled.
package tool.vote;

import level.GameplayMod;
import libs.data.GetText;
import libs.misc.Lib;

class ChooseNextGameplay extends tool.TwitchVote {
    @:s public var mods: haxe.ds.StringMap<GameplayMod>;

    public function new() {
        super();
        this.showPct = false;
        this.longVoteLabels = true;
        this.keepOnNextLevel = true;
        super.setDesc(Lang.t._("Modification du prochain niveau:"));
        this.mods = new haxe.ds.StringMap<GameplayMod>();
        var all: Array<String> = cast Type.getEnumConstructs(GameplayMod);
        for (gp in all.copy()) {
            if (!CustomGameData.gpCanBeUsedInStream(Type.createEnum(GameplayMod, gp, null))) {
                all.remove(gp);
            }
        }
        for (gp in pr.Game.ME.gameplayMods) {
            all.remove(Std.string(gp));
        }
        if (all.length < Std.int(cast Const.value0("TwitchGameplayOptions"))) {
            super.destroy();
            return;
        }
        Lib.shuffleArray((cast all : Array<Dynamic>), Std.random);
        var i: Int = 0;
        var n: Int = Std.int(cast Const.value0("TwitchGameplayOptions"));
        while (i < n) {
            i++;
            var k: String = all.shift();
            var cmdId: String = k;
            var e: GameplayMod = Type.createEnum(GameplayMod, k, null);
            switch (e) {
                case ForcedDarkness:
                    cmdId = "dark";
                case DeathBombs:
                    cmdId = "bombs";
                case ExplodingDoors:
                    cmdId = "doors";
                case BloodThirst:
                    cmdId = "blood";
                case FullPoison:
                    cmdId = "poison";
                case ChickenLightning:
                    cmdId = "chicken";
                case ExtraFlyingBois:
                    cmdId = "birds";
                case InvisibleMobs:
                    cmdId = "smoke";
                case BulletHell:
                    cmdId = "shots";
                case SpikedMushrooms:
                    cmdId = "spikes";
                case SuperJumps:
                    cmdId = "jump";
                case RandomEquipment:
                    throw "cannot happened";
                default:
            }
            this.mods.set(cmdId, e);
            super.addVoteOption(cmdId, Lang.getGPModeDesc(e), null);
        }
        super.setForcedInitS(99999.0);
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(Lang.t._("COMMENT VOULEZ-VOUS MODIFIER LE NIVEAU SUIVANT ?"));
        if (this.firstVoter != null) {
            super.send(Lang.t._("@::user:: a voté en premier.",{ user: this.firstVoter }));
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
}
