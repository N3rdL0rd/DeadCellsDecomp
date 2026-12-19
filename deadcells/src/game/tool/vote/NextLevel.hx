// This file has been completely decompiled.
package tool.vote;

import libs.data.GetText;

class NextLevel extends tool.Cooldown.TwitchVote {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.vote.NextLevel);

    public function new() {
        super();
        this.showPct = true;
        this.blinkOnVote = false;
        this.longVoteLabels = true;
        this.locksTwitchDoor = false;
        super.setForcedInitS(99999.0);
        super.setDesc(GetText.inlineL113(Lang.t, "Ou voudriez-vous aller ensuite ?", null));
        var exits: Array<String> = ([] : Array<String>);
        for (r in pr.Game.ME.curLevel.map.rooms) {
            if (r.exitLevel != null) {
                exits.push(r.exitLevel);
            } else {
                if (r.rType == "BankEntrance") {
                    exits.push("Bank");
                }
            }
        }
        var i: Int = 1;
        var var22: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> Reflect.compare(a, b)) == null) {
            var22 = null;
        } else {
            var22 = (__anon_6724).bind((a, b) -> Reflect.compare(a, b), _, _);
        }
        exits.sort(var22);
        for (eid in exits) {
            var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataLevel = Data.level;
            var byId2: haxe.ds.StringMap<Dynamic>;
            byId2 = dataLevel.byId;
            var get2: Dynamic;
            get2 = dataLevel.byId.get(eid);
            var inf: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
            inf = get2;
            var var30: String;
            var30 = Std.string(i);
            var var52: String;
            var52 = "L" + var30;
            var langT: GetText;
            langT = Lang.t;
            var infName: String;
            infName = inf.name;
            var get3: String;
            get3 = langT.get(inf.name, null);
            var infId: String;
            infId = inf.id;
            super.addVoteOption(var52, get3, inf.id);
            var var62: String;
            var62 = Std.string(i);
            var var63: String;
            var63 = "l" + var62;
            var var68: String;
            var68 = Std.string(i);
            var var69: String;
            var69 = "L" + var68;
            super.addAlias(var63, var69);
            i++;
        }
    }

    public static function isBestLevelId(lid: String): Bool {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return false;
        }
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes2) {
            if (!v.isSuspended() && Std.is(v, tool.vote.NextLevel)) {
                for (best in v.getBests()) {
                    if (best.value == lid) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public static function isRunning(): Bool {
        if (pr.Game.ME == null || pr.Game.ME.destroyed) {
            return false;
        }
        var twitchVotes2: Array<tool.Cooldown.TwitchVote> = cast pr.Game.ME.twitchVotes;
        for (v in twitchVotes2) {
            if (!v.isSuspended() && Std.is(v, tool.vote.NextLevel)) {
                return true;
            }
        }
        return false;
    }

    public static function countExits(l: pr.Level): Int {
        var n: Int = 0;
        for (r in l.map.rooms) {
            if (r.exitLevel != null) {
                n++;
            }
        }
        return n;
    }

    public override function isSuspended(): Bool {
        for (e in pr.Game.ME.twitchVotes) {
            if (Std.is(e, tool.vote.BecomeChicken)) {
                return true;
            }
        }
        return super.isSuspended();
    }

    public override function onDelayedVoteInit(): Void {
        super.onDelayedVoteInit();
        super.send(GetText.inlineL113(Lang.t, "QUEL NIVEAU APRÈS CELUI-CI ?", null));
        if (this.firstVoter != null) {
            super.send(GetText.inlineL113(Lang.t, "@::user:: a voté en premier.", { _user: this.firstVoter }));
        }
        super.sendChoices();
    }

    public override function renderTime(): Void {
    }

    public override function getCLID(): Int {
        return tool.vote.NextLevel.__clid;
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String;
        if (var1 == null) {
            var3 = null;
        } else {
            var3 = Std.string(var1);
        }
        var var4: String;
        if (var2 == null) {
            var4 = null;
        } else {
            var4 = Std.string(var2);
        }
        return var0(var3, var4);
    }
}
