// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.T_AfterBridge;
import level.struct.T_AfterDeathArena;
import level.struct.T_AfterSwamp;
import level.struct.T_AfterTumulus;
import level.struct.T_Bank;
import libs.Rand;

class Transition extends level.LevelStruct {
    public function new(user: User, level: Data.Level, rng: Rand) {
        super(user, level, rng);
    }

    public function get_bankChance(): Float {
        return (this.lInfos.worldDepth + 1) / (cast 7);
    }

    public override function applyDifficulty(): Void {
        super.applyDifficulty();
        if (this.nodes.exists("Healing")) {
            var n: RoomNode = super.getId("Healing");
            var br_healFountainLockLevel: Int = this.user.br_healFountainLockLevel();
            var n2: Null<Int>;
            var lInfosFlagsProps: Data.Level_flagsProps;
            var hasFlag: Bool;
            var n3: Null<Int>;
            var lInfosFlagsProps2: Data.Level_flagsProps;
            var hasFlag2: Bool;
            switch (br_healFountainLockLevel) {
                case 0:
                case 1:
                    n2 = 4;
                    lInfosFlagsProps = this.lInfos.flagsProps;
                    if (n2 != null) {
                        hasFlag = lInfosFlagsProps.genFlags.toInt() & 1 << cast(n2, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag = lInfosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                hasFlag = lInfosFlagsProps.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    hasFlag = lInfosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                                } else {
                                    hasFlag = null == null || lInfosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (!hasFlag) {
                        n.addGenData({ broken: true });
                        n.addGenData({ flaskRefill: true });
                    }
                case 2:
                    n.addGenData({ broken: true });
                    n.addGenData({ flaskRefill: true });
                case 3:
                    n.addGenData({ broken: true });
                    n3 = 5;
                    lInfosFlagsProps2 = this.lInfos.flagsProps;
                    if (n3 != null) {
                        hasFlag2 = lInfosFlagsProps2.genFlags.toInt() & 1 << cast(n3, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag2 = lInfosFlagsProps2.lootFlags.toInt() & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                hasFlag2 = lInfosFlagsProps2.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    hasFlag2 = lInfosFlagsProps2.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                                } else {
                                    hasFlag2 = null == null || lInfosFlagsProps2.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (hasFlag2) {
                        n.addGenData({ flaskRefill: true });
                    }
                case 4:
                    n.addGenData({ broken: true });
            }
        }
    }

    public override function buildZChallengeDoors(): Void {
        super.buildZChallengeDoors();
        var r: RoomNode = super.getId("start");
        if (r != null) {
            super.createZChallengeAfter(super.getId("start"), false, null, null, null);
        }
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        var n: Null<Int> = 6;
        var lInfosFlagsProps: Data.Level_flagsProps = this.lInfos.flagsProps;
        var hasFlag: Bool;
        if (n != null) {
            hasFlag = lInfosFlagsProps.genFlags.toInt() & 1 << cast(n, Int) != 0;
        } else {
            if (null != null) {
                hasFlag = lInfosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    hasFlag = lInfosFlagsProps.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = lInfosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                    } else {
                        hasFlag = null == null || lInfosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag) {
            super.createNode("Blacksmith", null, null, null).addBefore(super.getId("Collector"), null);
        } else {
            var userStory: tool.StoryManager = this.user.story;
            var counter: Null<Int> = (userStory.counters.exists("sawForge") ? userStory.counters.get("sawForge") : 0);
            if (counter == 1) {
                super.createNode("SmallBlacksmith", null, null, null).addAfter(super.getId("Collector"), null);
            }
        }
        if (this.checkForBank()) {
            this.user.game.data.hasBankAppeared = true;
            if (Std.is(this, T_Bank)) {
                return;
            }
            if (!Std.is(this, T_AfterBridge) && !Std.is(this, T_AfterDeathArena) && !Std.is(this, T_AfterSwamp)) {
                if (Std.is(this, T_AfterTumulus)) {
                    super.createNode("BankEntrance", null, null, null).addAfter(super.getId("elevatorExit"), null);
                    return;
                }
                super.createNode("BankEntrance", null, null, null).addAfter(super.getId("Healing"), null);
            } else {
                super.createNode("BankEntrance", null, null, null).addBefore(super.getId("exit"), null);
                return;
            }
        }
    }

    public override function finalize(): Void {
        super.finalize();
        this.addTwitchDoorBeforeExits();
    }

    public function addTwitchDoorBeforeExits(): Void {
        if (pr.Game.ME == null || !pr.Game.ME.data._twitchMode) {
            return;
        }
        var all: Array<RoomNode> = cast this.all;
        for (r in all) {
            if (r.rType == "Exit") {
                this.createTwitchDoor().addBefore(r, null);
            }
        }
    }

    public function createTwitchDoor(): RoomNode {
        return super.createNode("TwitchDoor", null, 1, null);
    }

    public function checkForBank(): Bool {
        var counter: Null<Int>;
        var flag: Bool;
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var all: Array<Dynamic>;
        var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var hasFlag: Bool;
        var dataLevel3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var level: Data.Level;
        if (!(1.0 < this.get_bankChance())) {
            var userStory: tool.StoryManager = pr.Game.ME.user.story;
            if (userStory.counters.exists("BankUnlockPopUp")) {
                counter = userStory.counters.get("BankUnlockPopUp");
            } else {
                counter = 0;
            }
            flag = counter != 1;
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        var seenALevelFromNextDepth: Bool = false;
        var nextLevel: Data.Level_nextLevels = null;
        for (nextLevel2 in this.lInfos.nextLevels.castArray()) {
            nextLevel = nextLevel2;
            dataLevel = Data.level;
            all = dataLevel.all;
            for (lvl in (cast (cast (dataLevel.all)) : Array<Data.Level>)) {
                dataLevel2 = Data.level;
                byId2 = dataLevel2.byId;
                if (lvl.worldDepth == (cast dataLevel2.byId.get(nextLevel.levelId.toString()) : Data.Level).worldDepth && lvl.group == Data.Level_group.MainLevels && this.user.userStats.hasSeenLevel(lvl.id.toString())) {
                    seenALevelFromNextDepth = true;
                }
            }
        }
        if (seenALevelFromNextDepth == false) {
            return false;
        }
        var shouldSpawn: Bool = false;
        var bankChance: Float = this.get_bankChance();
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < (bankChance < 0.0 ? 0.0 : (bankChance > 1.0 ? 1.0 : bankChance)) && !this.user.game.data.hasBankAppeared) {
            var n: Null<Int> = 14;
            var lInfosFlagsProps: Data.Level_flagsProps = this.lInfos.flagsProps;
            if (n != null) {
                hasFlag = lInfosFlagsProps.genFlags.toInt() & 1 << cast(n, Int) != 0;
            } else {
                if (null != null) {
                    hasFlag = lInfosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = lInfosFlagsProps.gameplayFlags.toInt() & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag = lInfosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                        } else {
                            hasFlag = null == null || lInfosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            hasFlag = false;
        }
        if (hasFlag) {
            for (nextLevel in this.lInfos.nextLevels.castArray()) {
                dataLevel3 = Data.level;
                byId3 = dataLevel3.byId;
                level = dataLevel3.byId.get(nextLevel.levelId.toString());
                for (nextLevelTransition in level.nextLevels.castArray()) {
                    if (this.user.userStats.hasSeenLevel(nextLevelTransition.levelId.toString())) {
                        shouldSpawn = true;
                    }
                }
            }
        }
        return shouldSpawn;
    }
}
