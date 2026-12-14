// This file has been completely decompiled.
enum LootType {
    @dropPrio(6) MoneyGold(arg0: Int);
    @dropPrio(6) MoneyGem(arg0: Int);
    @dropPrio(4) GenericCell;
    @dropPrio(5) GenericCellBonus;
    @dropPrio(1) Blueprint(arg0: String);
    @dropPrio(0) InvItem(arg0: tool.InventItem);
    @dropPrio(7) Ammo(arg0: tool.InventItem, arg1: String);
    @dropPrio(7) LeechDrop;
    @dropPrio(7) HealDrop(arg0: Float);
    @dropPrio(0) MoneyGoldCombo(arg0: Int);
    @dropPrio(0) MoneyGemCombo(arg0: Int);
    @dropPrio(3) Heart(arg0: Bool);
}
