// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;

class ElevatorDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [12534, 30924, 47977, 38538];

    public var elevator: en.inter.Elevator;
    public var light: tool.EntityLight;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
        this.hei = 96.0;
        this.radius = 24.0;
        var dir: Int = (this.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.autoClose = false;
        super.set_closed(true);
        this.locked = true;
    }

    public override function init(): Void { var door: en.inter.door.ElevatorDoor = this; super.init(); this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound) : hxd.res.Sound); this.light = super.createLight(16711735, cast 0, cast 8, null); var elevators: Array<en.inter.Elevator> = ([] : Array<en.inter.Elevator>); for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) { var n: Int; var levelMap: LevelMap; var cx2: Int; var cy2: Int; var cellToRoom: Int; var n2: Int; var levelMap2: LevelMap; var cx3: Int; var cy3: Int; var cellToRoom2: Int; if (item._level == null) { n = -1; } else { if (item._level == null) { levelMap = null; } else { levelMap = item._level.map; } cx2 = item.cx; cy2 = item.cy; if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) { cellToRoom = levelMap.cellToRoom[cx2 + cy2 * levelMap.wid]; } else { cellToRoom = -1; } n = cellToRoom; } if (door._level == null) { n2 = -1; } else { if (door._level == null) { levelMap2 = null; } else { levelMap2 = door._level.map; } cx3 = door.cx; cy3 = door.cy; if (cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei) { cellToRoom2 = levelMap2.cellToRoom[cx3 + cy3 * levelMap2.wid]; } else { cellToRoom2 = -1; } n2 = cellToRoom2; } if (n == n2) { elevators.push(item); } } this.elevator = elevators[0]; }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("magicDoor", "magicDoorSide", "hingeBigDoors", "magicDoorGradient", null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var gameHero: en.Hero = this._level.game.hero;
        var elevator: en.inter.Elevator = this.elevator;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (elevator == null ? this.dir : ((elevator.cx + elevator.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (dir != dir2) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "U28_CALL_ELEVATOR", null), null, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var elevator2: en.inter.Elevator = this.elevator;
        var dir: Int = (by == null ? this.dir : ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (elevator2 == null ? this.dir : ((elevator2.cx + elevator2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (dir != dir2) {
            var elevator3: en.inter.Elevator = this.elevator;
            var enumIndex: Int = Type.enumIndex(elevator3.triggerability);
            switch (enumIndex) {
                case 0:
                case 1:
                    elevator3.triggerability = Triggerability.Never;
                    elevator3.onDistantTrigger(this, by);
                case 2:
                    elevator3.onDistantTrigger(this, by);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var elevator2: en.inter.Elevator = this.elevator;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (elevator2 == null ? this.dir : ((elevator2.cx + elevator2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (dir == dir2 && this.elevator.cy < this._level.game.hero.cy && this._level.game.hero.cx >= this.elevator.cx - this.elevator.cWid / 2.0 && this.elevator.cx + this.elevator.cWid / 2.0 >= this._level.game.hero.cx && Math.abs(this.cy - this._level.game.hero.cy) < 5.0) {
            var elevator3: en.inter.Elevator = this.elevator;
            super.open(((this.cx + this.xr) * 24.0 < (elevator3.cx + elevator3.xr) * 24.0 ? -1 : 1), 400, 0.8);
        } else {
            var flag: Bool;
            if (!this._closed) {
                var elevator4: en.inter.Elevator;
                elevator4 = this.elevator;
                flag = (elevator4.cy + elevator4.yr) * 24.0 != elevator4.ty || this.cy != this.elevator.cy;
            } else {
                flag = false;
            }
            if (flag) {
                super.close();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this._closed && this.locked && !this.cd._hasSetF(146800640, 1.6 * this.cd.baseFps, false)) {
            this._level.fx.doorShine(this, 3342335, 0.8, 1.0);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.ElevatorDoor.__eclids;
    }
}
