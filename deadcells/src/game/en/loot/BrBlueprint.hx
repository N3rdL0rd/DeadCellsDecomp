// This file has been completely decompiled.
package en.loot;

class BrBlueprint extends en.loot.Blueprint {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.BrBlueprint);
    public static function create(lvl: pr.Level, x: Int, y: Int, k: String, rarity: Int, flawless: Bool = false): en.loot.BrBlueprint {
        var e: en.loot.BrBlueprint = new en.loot.BrBlueprint(lvl, x, y, k, rarity, flawless);
        e.init();
        return e;
    }

    public var partRarity: Int;
    public var flawless: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String, rarity: Int, flawless: Bool = false) {
        this.flawless = false;
        super(lvl, x, y, k);
        this.partRarity = rarity;
        this.flawless = flawless;
    }

    public static var __eclids: Array<Int> = [15542, 60887, 35645, 38538];

    public override function getBackgroundImage(): String {
        return (this.flawless ? "scrollStatueRare" : "scrollStatue");
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var var7: User;
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.game.user;
        }
        var bossRushData: tool.bossRush.BossRushData = var7.userStats.bossRushData;
        var itemId2: String = this.itemId;
        switch (itemId2) {
            case "BRS_Basement":
                bossRushData.basementUnlock[this.partRarity].unlock = true;
            case "BRS_Cap":
                bossRushData.capUnlock[this.partRarity].unlock = true;
            case "BRS_Material":
                bossRushData.materialUnlock[this.partRarity].unlock = true;
            case "BRS_Pant":
                bossRushData.pantUnlock[this.partRarity].unlock = true;
            case "BRS_Skirt":
                bossRushData.skirtUnlock[this.partRarity].unlock = true;
            case "BRS_Skull":
                bossRushData.skullUnlock[this.partRarity].unlock = true;
            case "BRS_Top":
                bossRushData.topUnlock[this.partRarity].unlock = true;
            case "BRS_Weapon":
                bossRushData.weaponUnlock[this.partRarity].unlock = true;
            default:
                tool.log.LogUtils.logError("Item Id not supported " + this.itemId, cast { fileName: "src/en/loot/BrBlueprint.hx", lineNumber: 37, className: "en.loot.BrBlueprint", methodName: "onActivate" });
        }
    }

    public override function getCLID(): Int {
        return en.loot.BrBlueprint.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.flawless = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.BrBlueprint.__eclids;
    }
}
