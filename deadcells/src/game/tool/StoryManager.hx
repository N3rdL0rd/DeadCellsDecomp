// This file has been completely decompiled.
package tool;

import libs.Rand;

class StoryManager implements hxbit.Serializable {
    public static var DEBUG_LORE: Bool = false;

    @:s public var counters: haxe.ds.StringMap<Int>;
    @:s public var npcProgresses: Map<NpcId, Int>;
    @:s public var loreRoomRunIds: Map<CdbKey, Int>;
    @:s public var visitedLoreRooms: Map<CdbKey, Bool>;
    @:s public var plannedLores: Array<Int>;
    @:s public var storyDataVersion: Int;

    public function new() {
        this.counters = new haxe.ds.StringMap<Int>();
        this.npcProgresses = new Map();
        this.loreRoomRunIds = new haxe.ds.StringMap();
        this.visitedLoreRooms = new haxe.ds.StringMap();
        this.plannedLores = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.storyDataVersion = 0;
    }

    public function onReload(): Void {
        if (this.loreRoomRunIds == null) {
            this.loreRoomRunIds = new haxe.ds.StringMap();
        }
        if (this.visitedLoreRooms == null) {
            this.visitedLoreRooms = new haxe.ds.StringMap();
        }
        if (this.plannedLores == null) {
            this.plannedLores = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        }
    }

    public function onNewGame(gameSeed: Int): Void {
        var rseed: Rand = new Rand(gameSeed);
        this.plannedLores = [0, 1, 2, 4, 5, 7, 9];
        if ((Main.ME != null ? Main.ME.user : null).itemMeta.hasUnlockedItem("KingDefault")) {
            this.counters.set("kingKilled", 1);
            this.counters.set("collectorKilled", 0);
        } else {
            var counter: Null<Int> = (this.counters.exists("kickedBackByBerserk") ? this.counters.get("kickedBackByBerserk") : 0);
            if (counter == 1) {
                this.counters.set("kingKilled", 0);
                var counter2: Null<Int> = (this.counters.exists("collectorKilled") ? this.counters.get("collectorKilled") : 0);
                if (counter2 == 1) {
                    this.counters.set("collectorKilled", 0);
                    this.counters.set("collectorMet", 0);
                }
            }
        }
        if ((this.counters.exists("kingKilled") ? cast(this.counters.get("kingKilled"), Null<Int>) : 0) == 1 || (this.counters.exists("kickedBackByBerserk") ? cast(this.counters.get("kickedBackByBerserk"), Null<Int>) : 0) == 1) {
            var npcProgress: Int = cast((Main.ME != null ? Main.ME.user : null).story.getNpcProgress(NpcId.Knight), Int);
            if (npcProgress < 3) {
                (Main.ME != null ? Main.ME.user : null).story.setNpcProgress(NpcId.Knight, 3);
            }
        }
    }

    public function onLoadMainLevel(game: pr.Game, k: String): Void {
        var counter: Null<Int> = (this.counters.exists("newGame") ? this.counters.get("newGame") : 0);
        if (cast(counter, Int) >= 4 && cast(this.getNpcProgress(NpcId.Knight), Int) < 2) {
            this.setNpcProgress(NpcId.Knight, 2);
        }
        if (game.user.itemMeta.hasPermanentItem("TeleportKey") && this.getNpcProgress(NpcId.SewerCreature) == 0) {
            this.setNpcProgress(NpcId.SewerCreature, 3);
            this.counters.set("hasTeleportKeyBeforeNPC", 1);
        }
        if (k != "DookuCastleHard") {
            this.counters.set("richterDeath", 0);
            this.counters.set("richterCastleComplete", 0);
        }
    }

    public function getNpcProgress(id: NpcId): Null<Int> {
        if (this.npcProgresses.exists(id)) {
            return this.npcProgresses.get(id);
        }
        return 0;
    }

    public function incNpcProgress(id: NpcId): Void {
        if (this.npcProgresses.exists(id)) {
            this.npcProgresses.set(id, cast(this.npcProgresses.get(id), Int) + 1);
        } else {
            this.npcProgresses.set(id, 1);
        }
    }

    public function setNpcProgress(id: NpcId, v: Int): Void {
        this.npcProgresses.set(id, v);
    }

    public function setBitFlag(id: String, slot: Int, value: Bool): Void {
        var curValue: Null<Int> = (this.counters.exists(id) ? this.counters.get(id) : 0);
        var offsetValue: Int = (value ? 1 << slot : 0);
        var mask: Int = 16777215 - offsetValue;
        var newValue: Int = cast(curValue, Int) & mask | offsetValue;
        this.counters.set(id, newValue);
    }

    public function markLoreRoomAsVisited(k: String): Void {
        if (this.hasEverVisitedLoreRoom(k)) {
            return;
        }
        this.visitedLoreRooms.set(k, true);
    }

    public function hasEverVisitedLoreRoom(k: String): Bool {
        return this.visitedLoreRooms.get(k) == true;
    }

    public function markLoreRoomAsGenerated(l: Data.Level, k: String): Void {
        if (!tool.StoryManager.DEBUG_LORE) {
            var ids: haxe.Constraints.IMap<String, Int> = cast this.loreRoomRunIds;
            var last: Int = (cast this.loreRoomRunIds : haxe.Constraints.IMap<String, Int>).get(k);
            var curRunId: Int = (Main.ME != null ? Main.ME.user : null) != null && (Main.ME != null ? Main.ME.user : null).game != null ? Main.ME.user.game.data.curRunId : -1;
            ids.set(k, curRunId < last ? last : curRunId);
            this.plannedLores.remove(l.worldDepth);
        }
    }

    public function wasLoreRoomGeneratedRecently(r: String): Bool {
        if (tool.StoryManager.DEBUG_LORE) {
            return false;
        }
        var curRunId: Int = (Main.ME != null ? Main.ME.user : null) != null && (Main.ME != null ? Main.ME.user : null).game != null ? Main.ME.user.game.data.curRunId : -1;
        if (curRunId < 0) {
            return false;
        }
        if (!this.loreRoomRunIds.exists(r)) {
            return false;
        }
        var last: Int = (cast this.loreRoomRunIds : haxe.Constraints.IMap<String, Int>).get(r);
        var lastRun: Float = last;
        var now: Int = (Main.ME != null ? Main.ME.user : null) != null && (Main.ME != null ? Main.ME.user : null).game != null ? Main.ME.user.game.data.curRunId : -1;
        var delay: Int = Const.value0("LoreRecentDelta");
        return lastRun >= (now : Float) - delay;
    }

    public function levelRequiresLoreRoom(ldata: Data.Level): Bool {
        if (ldata.group != Data.Level_group.MainLevels) {
            return false;
        }
        if (tool.StoryManager.DEBUG_LORE) {
            return true;
        }
        for (d in this.plannedLores) {
            if (ldata.worldDepth == d) {
                return true;
            }
        }
        return false;
    }

    public function cleanStoryData(): Void {
        if (this.storyDataVersion < 1) {
            var user: User = (Main.ME != null ? Main.ME.user : null);
            var hasSeenLevel: Bool = user.userStats.hasSeenLevel("Throne");
            if (!hasSeenLevel) {
                var user2: User = (Main.ME != null ? Main.ME.user : null);
                if (!user2.userStats.hasSeenLevel("QueenArena")) {
                    this.counters.set("BankUnlockPopUp", 0);
                    this.counters.set("BRUnlockPopUp", 0);
                }
            }
            this.storyDataVersion = 1;
        } else {
            if (this.storyDataVersion < 2) {
                var counter: Null<Int> = (this.counters.exists("killedDookuBeast") ? this.counters.get("killedDookuBeast") : 0);
                if (counter == 1 && cast(this.getNpcProgress(NpcId.AlucardNpc), Int) <= 2) {
                    this.counters.set("killedDookuBeast", 0);
                }
                this.storyDataVersion = 2;
            }
        }
    }
}
