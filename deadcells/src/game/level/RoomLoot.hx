// This file has been completely decompiled.
package level;

enum RoomLoot {
    GoldNugget(arg0: Int, arg1: Int, arg2: Int);
    FreeItem(arg0: Int, arg1: Int, arg2: tool.InventItem, arg3: Bool);
    FreeBlueprint(arg0: Int, arg1: Int, arg2: String, arg3: tool.InventItem);
    Chest(arg0: Array<tool.InventItem>, arg1: Bool);
    LoreEventGlobalDrop(arg0: tool.InventItem);
    LoreEventExaminableDrop(arg0: tool.InventItem, arg1: String);
    HiddenBlock(arg0: Int, arg1: Int, arg2: Int, arg3: tool.InventItem);
    Cells(arg0: Int);
    LegendaryAltar(arg0: tool.InventItem, arg1: Int, arg2: Int);
}
