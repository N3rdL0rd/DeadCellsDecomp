// This file has been completely decompiled.
package level.struct.bossRush;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class BR_HUB extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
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
            var var12: RoomNode = super.createNode(null, "BossRushUpChoice", null, null);
            var12 = var12.addAfter(start, null);
            node = var12;
            if (game.bossRush.currentStage == 0) {
                node = super.createNode(null, "BossRushArmory", null, null).addAfter(node, null);
                var12 = super.createNode(null, "BR_MultiTreasure", null, null).addAfter(node, null);
                node = var12;
            }
            if (this.shouldHaveInterBoss()) {
                node = super.createNode("MultiTreasure", null, null, null).addGenData({ brLegendaryMultiTreasure: game.bossRush.shouldHaveLegMultiTreasure() }).addAfter(node, null);
                node = super.createNode(null, "BR_ShopCorridor", null, null).addAfter(node, null);
                super.createNode(null, "BR_ShopTop", null, "shop1").addGenData({ forcedMerchantType: MerchantType.Weapons }).branchTo(node, null);
                super.createNode(null, "BR_ShopBot", null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchTo(node, null);
                node = super.createNode("SmallBlacksmith", null, null, "blackSmith").branchTo(node, null);
                var12 = super.createNode("Healing", null, null, null).addAfter(node, null);
                node = var12;
            }
            var var121: RoomNode;
            if (this.shouldHavePerkNpc()) {
                node = super.createNode(null, "BossRushPerk", null, null).addAfter(node, null);
                var121 = node;
            } else {
                var121 = var12;
            }
            node = this.addBossDoorsAfter(var121);
        }
        game.bossRush.onLevelStructEnd(this.shouldHaveInterBoss());
        return start;
    }

    public override function applyDifficulty(): Void {
        super.applyDifficulty();
        if (this.nodes.exists("Healing")) {
            var n: RoomNode = super.getId("Healing");
            var br_healFountainLockLevel2: Int = this.user.br_healFountainLockLevel();
            var var8: Null<Int>;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var var28: Bool;
            var var74: Null<Int>;
            var lInfosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
            var var87: Bool;
            switch (br_healFountainLockLevel2) {
                case 0:
                case 1:
                    var8 = 4;
                    lInfosFlagsProps = this.lInfos.flagsProps;
                    if (var8 != null) {
                        var28 = lInfosFlagsProps.genFlags & 1 << cast(var8, Int) != 0;
                    } else {
                        if (null != null) {
                            var28 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var28 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var28 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var28 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (!var28) {
                        n.addGenData({ broken: true });
                        n.addGenData({ flaskRefill: true });
                    }
                case 2:
                    n.addGenData({ broken: true });
                    n.addGenData({ flaskRefill: true });
                case 3:
                    n.addGenData({ broken: true });
                    var74 = 5;
                    lInfosFlagsProps2 = this.lInfos.flagsProps;
                    if (var74 != null) {
                        var87 = lInfosFlagsProps2.genFlags & 1 << cast(var74, Int) != 0;
                    } else {
                        if (null != null) {
                            var87 = lInfosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (null != null) {
                                var87 = lInfosFlagsProps2.gameplayFlags & 1 << cast(null, Int) != 0;
                            } else {
                                if (null != null) {
                                    var87 = lInfosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var87 = null == null || lInfosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (var87) {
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
