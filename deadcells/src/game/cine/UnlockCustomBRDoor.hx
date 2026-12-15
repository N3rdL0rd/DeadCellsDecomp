// This file has been completely decompiled.
package cine;

class UnlockCustomBRDoor extends GameCinematic {
    public function new(hero: en.Hero) {
        super();
        var doorArr: Array<en.inter.door.BossRushDoor> = ([] : Array<en.inter.door.BossRushDoor>);
        for (var14 in (cast pr.Level.inlineL41(hero._level.entitiesByClass, 64105) : Array<en.inter.door.BossRushDoor>)) {
            if (var14.typeIdx == tool.bossRush.BossRushData.CUSTOM_BR_IDX) {
                doorArr.push(var14);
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
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(door, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.3, 0.6);
    }, 0, null);
        this.cm.__add(function(): Void {
        door.open();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.user.userStats.bossRushData.unlockCustomMode = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }



}
