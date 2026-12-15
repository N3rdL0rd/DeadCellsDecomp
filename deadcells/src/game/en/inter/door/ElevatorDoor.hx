// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
class ElevatorDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.ElevatorDoor);
    public static var __eclids: Array<Int> = [12534, 30924, 47977, 38538];

    public var elevator: en.inter.Elevator;
    public var light: tool.EntityLight;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
        this.hei = 96.0;
        this.radius = 24.0;
        var var11: Int = (this.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var11) {
            this.onDirChange(var11);
        }
        this.dir = var11;
        this.autoClose = false;
        super.set_closed(true);
        this.locked = true;
    }

    public override function init(): Void {
        var var42: Int;
        var var24: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var51: Int;
        var var56: Int;
        var var58: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var70: Int;
        super.init();
        this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound) : hxd.res.Sound);
        this.light = super.createLight(16711735, cast 0, cast 8, null);
        var elevators: Array<en.inter.Elevator> = ([] : Array<en.inter.Elevator>);
        for (var23 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
            if (var23._level == null) {
                var42 = -1;
            } else {
                if (var23._level == null) {
                    var24 = null;
                } else {
                    var24 = var23._level.map;
                }
                cx2 = var23.cx;
                cy2 = var23.cy;
                if (cx2 >= 0 && cx2 < var24.wid && cy2 >= 0 && cy2 < var24.hei) {
                    var51 = var24.cellToRoom[cx2 + cy2 * var24.wid];
                } else {
                    var51 = -1;
                }
                var42 = var51;
            }
            if (this._level == null) {
                var56 = -1;
            } else {
                if (this._level == null) {
                    var58 = null;
                } else {
                    var58 = this._level.map;
                }
                cx3 = this.cx;
                cy3 = this.cy;
                if (cx3 >= 0 && cx3 < var58.wid && cy3 >= 0 && cy3 < var58.hei) {
                    var70 = var58.cellToRoom[cx3 + cy3 * var58.wid];
                } else {
                    var70 = -1;
                }
                var56 = var70;
            }
            if (var42 == var56) {
                elevators.push(var23);
            }
        }
        this.elevator = elevators[0];
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("magicDoor", "magicDoorSide", "hingeBigDoors", "magicDoorGradient", null, null);
    }

    public override function onFocus(): Void {
        var var6: Int;
        var var10: Int;
        super.onFocus();
        var gameHero: en.Hero = this._level.game.hero;
        var elevator2: en.inter.Elevator = this.elevator;
        if (gameHero == null) {
            var6 = this.dir;
        } else {
            var6 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (elevator2 == null) {
            var10 = this.dir;
        } else {
            var10 = ((elevator2.cx + elevator2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var6 != var10) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "U28_CALL_ELEVATOR", null), null, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var5: Int;
        var var9: Int;
        var elevator2: en.inter.Elevator = this.elevator;
        if (by == null) {
            var5 = this.dir;
        } else {
            var5 = ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (elevator2 == null) {
            var9 = this.dir;
        } else {
            var9 = ((elevator2.cx + elevator2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var5 != var9) {
            var elevator3: en.inter.Elevator = this.elevator;
            var var33: Int = Type.enumIndex(elevator3.triggerability);
            switch (var33) {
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
        var var6: Int;
        var var10: Int;
        var elevator4: en.inter.Elevator;
        var var16: Bool;
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var elevator2: en.inter.Elevator = this.elevator;
        if (gameHero == null) {
            var6 = this.dir;
        } else {
            var6 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (elevator2 == null) {
            var10 = this.dir;
        } else {
            var10 = ((elevator2.cx + elevator2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var6 == var10 && this.elevator.cy < this._level.game.hero.cy && this._level.game.hero.cx >= this.elevator.cx - this.elevator.cWid / 2.0 && this.elevator.cx + this.elevator.cWid / 2.0 >= this._level.game.hero.cx && Math.abs(this.cy - this._level.game.hero.cy) < 5.0) {
            var elevator3: en.inter.Elevator = this.elevator;
            super.open(((this.cx + this.xr) * 24.0 < (elevator3.cx + elevator3.xr) * 24.0 ? -1 : 1), 400, 0.8);
        } else {
            if (!this._closed) {
                elevator4 = this.elevator;
                var16 = (elevator4.cy + elevator4.yr) * 24.0 != elevator4.ty || this.cy != this.elevator.cy;
            } else {
                var16 = false;
            }
            if (var16) {
                super.close();
            }
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var25: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var41: Bool;
        super.postUpdate();
        if (this._closed && this.locked) {
            var cd2: tool.Cooldown = this.cd;
            var var4: Float = 1.6 * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var9 = true;
            } else {
                var25 = Math.ffloor(var4 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || !(var25 < get2.frames) || !false) {
                    if (var25 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var25;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var25);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var41 = !var9;
        } else {
            var41 = false;
        }
        if (var41) {
            this._level.fx.doorShine(this, 3342335, 0.8, 1.0);
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.ElevatorDoor.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.ElevatorDoor.__eclids;
    }
}
