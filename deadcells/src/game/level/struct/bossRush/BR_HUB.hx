// This file has been completely decompiled.
package level.struct.bossRush;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class BR_HUB extends level.LevelStruct {
    public function new(user: User, level: Rows.LevelRow2, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var start: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        var game: pr.Game = pr.Game.ME;
        if (game == null || !game.isBossRush()) {
            return start;
        }
        var node: RoomNode;
        if (!(!game.bossRush.isOver())) {
            node = super.createNode("Blacksmith", null, null, null).addAfter(start, null);
            node = super.createNode("Collector", null, null, null).addAfter(node, null);
            node = this.addTreasureAfter(node);
        } else {
            var node2: RoomNode = super.createNode(null, "BossRushUpChoice", null, null);
            node2 = node2.addAfter(start, null);
            node = node2;
            if (game.bossRush.currentStage == 0) {
                node = super.createNode(null, "BossRushArmory", null, null).addAfter(node, null);
                node2 = super.createNode(null, "BR_MultiTreasure", null, null).addAfter(node, null);
                node = node2;
            }
            if (this.shouldHaveInterBoss()) {
                node = super.createNode("MultiTreasure", null, null, null).addGenData({ brLegendaryMultiTreasure: game.bossRush.shouldHaveLegMultiTreasure() }).addAfter(node, null);
                node = super.createNode(null, "BR_ShopCorridor", null, null).addAfter(node, null);
                super.createNode(null, "BR_ShopTop", null, "shop1").addGenData({ forcedMerchantType: MerchantType.Weapons }).branchTo(node, null);
                super.createNode(null, "BR_ShopBot", null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchTo(node, null);
                node = super.createNode("SmallBlacksmith", null, null, "blackSmith").branchTo(node, null);
                node2 = super.createNode("Healing", null, null, null).addAfter(node, null);
                node = node2;
            }
            var node3: RoomNode;
            if (this.shouldHavePerkNpc()) {
                node = super.createNode(null, "BossRushPerk", null, null).addAfter(node, null);
                node3 = node;
            } else {
                node3 = node2;
            }
            node = this.addBossDoorsAfter(node3);
        }
        game.bossRush.onLevelStructEnd(this.shouldHaveInterBoss());
        return start;
    }

    public override function applyDifficulty(): Void {
        super.applyDifficulty();
        if (this.nodes.exists("Healing")) {
            var n: RoomNode = super.getId("Healing");
            var br_healFountainLockLevel: Int = this.user.br_healFountainLockLevel();
            var n2: Null<Int>;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var hasFlag: Bool;
            var n3: Null<Int>;
            var lInfosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var hasFlag2: Bool;
            switch (br_healFountainLockLevel) {
                case 0:
                case 1:
                    n2 = 4;
                    lInfosFlagsProps = this.lInfos.flagsProps;
                    if (n2 != null) {
                        hasFlag = lInfosFlagsProps.genFlags & 1 << cast(n2, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                hasFlag = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    hasFlag = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    hasFlag = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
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
                        hasFlag2 = lInfosFlagsProps2.genFlags & 1 << cast(n3, Int) != 0;
                    } else {
                        if (null != null) {
                            hasFlag2 = lInfosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                hasFlag2 = lInfosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    hasFlag2 = lInfosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    hasFlag2 = null == null || lInfosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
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

    public override function addTeleports(): Void {
    }

    public override function finalize(): Void {
        if (this.shouldHaveInterBoss()) {
            super.getId("blackSmith").npcs.push(NpcId.SmallBlacksmith);
        }
    }

    public function shouldHaveInterBoss(): Bool {
        if (pr.Game.ME.bossRush.currentStage > 0 && pr.Game.ME.bossRush.currentStage <= tool.bossRush.BossRushMode.LAST_STAGE) {
            return !pr.Game.ME.bossRush.isOver();
        }
        return false;
    }

    public function shouldHavePerkNpc(): Bool {
        if (pr.Game.ME.bossRush.currentStage >= 0 && pr.Game.ME.bossRush.currentStage <= tool.bossRush.BossRushMode.LAST_STAGE) {
            return !pr.Game.ME.bossRush.isOver();
        }
        return false;
    }

    public function addBossDoorsAfter(node: RoomNode): RoomNode {
        var id: String = pr.Game.ME.bossRush.getNextLevelId();
        if (id != null && id != "BossRushHUB") {
            node = super.createExit(id, null, null, null).addAfter(node, null);
        } else {
            tool.log.LogUtils.logError("Tried to generate " + id + " after bossRushHUB, abort infinite loop", cast { fileName: "src/level/struct/bossRush/BR_HUB.hx", lineNumber: 105, className: "level.struct.bossRush.BR_HUB", methodName: "addBossDoorsAfter" });
        }
        return node;
    }

    public function addTreasureAfter(node: RoomNode): RoomNode {
        node = super.createNode(null, "BR_Treasure", null, null).addAfter(node, null);
        return node;
    }
}
