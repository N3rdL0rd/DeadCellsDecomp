// This file has been completely decompiled.
package tool.vote;

import level.GameplayMod;
import libs.data.GetText;
import libs.misc.Lib;

class ChooseNextGameplay extends tool.Cooldown.TwitchVote {
    @:s public var mods: haxe.ds.StringMap<GameplayMod>;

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
            var name: String = k;
            var e: GameplayMod = Type.createEnum(GameplayMod, k, null);
            switch (e) {
                case ForcedDarkness:
                    name = "dark";
                case DeathBombs:
                    name = "bombs";
                case ExplodingDoors:
                    name = "doors";
                case BloodThirst:
                    name = "blood";
                case FullPoison:
                    name = "poison";
                case ChickenLightning:
                    name = "chicken";
                case ExtraFlyingBois:
                    name = "birds";
                case InvisibleMobs:
                    name = "smoke";
                case BulletHell:
                    name = "shots";
                case SpikedMushrooms:
                    name = "spikes";
                case SuperJumps:
                    name = "jump";
                case RandomEquipment:
                    throw "cannot happened";
                default:
            }
            this.mods.set(name, e);
            super.addVoteOption(name, Lang.getGPModeDesc(e), null);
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

}
