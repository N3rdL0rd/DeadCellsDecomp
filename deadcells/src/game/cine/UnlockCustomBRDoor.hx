// This file has been completely decompiled.
package cine;

class UnlockCustomBRDoor extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        var doorArr: Array<en.inter.door.BossRushDoor> = ([] : Array<en.inter.door.BossRushDoor>);
        for (item in (cast pr.Level.inlineL41(hero._level.entitiesByClass, 64105) : Array<en.inter.door.BossRushDoor>)) {
            if (item.typeIdx == tool.bossRush.BossRushData.CUSTOM_BR_IDX) {
                doorArr.push(item);
            }
        }
        var door: en.inter.door.BossRushDoor = null;
        if (doorArr.length > 0) {
            door = doorArr[0];
        }
        if (door == null) {
            this.destroyed = true;
            return;
        }
        this.cm.create({
            2000;
            pr.Game.ME.curLevel.viewport.track(door, null);
            1000;
            pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6);
            door.open();
            1500;
            pr.Game.ME.curLevel.viewport.track(hero, null);
            pr.Game.ME.user.userStats.bossRushData.unlockCustomMode = false;
            this.destroyed = true;
        });
    }
}
