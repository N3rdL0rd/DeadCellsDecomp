// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import level.struct.DookuCastle;
import level.struct.SpecialRoomFloor;
import libs.Rand;

class DookuCastleHard extends DookuCastle {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.combatRoomCountBeforeCross = 2;
        this.combatRoomCountBeforeBigRoom = 2;
        this.combatRoomCountBeforeSpecialRoom = 1;
        this.bigRoom0Size = [4, 4];
        this.bigRoom1Size = [4, 4];
        this.bcDoor1Type = "MultiTreasure";
        this.bcDoor2Shop = MerchantType.Heals;
        this.exitRoom = "DookuCastleHardExit";
        var enumValueMap: haxe.ds.EnumValueMap<Dynamic,Array<Dynamic>> = new haxe.ds.EnumValueMap<Dynamic,Array<Dynamic>>();
        enumValueMap.set(SpecialRoomFloor.First, (["cursed treasure", "upside down", "medusa", "lore room"] : Array<String>));
        enumValueMap.set(SpecialRoomFloor.Second, (["exitDooku"] : Array<String>));
        enumValueMap.set(SpecialRoomFloor.Both, (["vine rune", "shop", "ram rune"] : Array<String>));
        this.wantedSpecialRooms = enumValueMap;
        this.chosenSpecialRooms = this.wantedSpecialRooms;
        var root: RoomNode = super.buildMainRooms();
        super.createNode(null, "DookuCastleHardInteractionsSpawn", null, null).addAfter(super.getId("start"), null);
        return root;
    }

    public override function finalize(): Void {
        this.user.story.counters.set("unlockKeyDoors-petrifiedDoor", 0);
    }
}
