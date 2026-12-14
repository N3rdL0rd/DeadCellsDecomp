// This file has been completely decompiled.
package level;

enum LoreEvent {
    LE_CdbLineStart;
    LE_ChangeLabel(arg0: String);
    LE_Look(arg0: String, arg1: Bool);
    LE_Text(arg0: String, arg1: Null<Int>, arg2: Bool);
    LE_InvItem(arg0: tool.InventItem);
    LE_Gold(arg0: Int);
    LE_GlobalRoomLoot;
    LE_ExaminableLoot(arg0: String);
    LE_Anim(arg0: String, arg1: Float, arg2: Bool, arg3: Bool);
    LE_DisableCdbLine;
    LE_DestroyExaminable;
    LE_Pause(arg0: Float);
    LE_CustomLoreEvent(arg0: String);
}
