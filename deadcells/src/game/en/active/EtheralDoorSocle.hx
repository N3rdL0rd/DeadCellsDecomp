// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.HSprite;

class EtheralDoorSocle extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem, door: en.inter.door.EtheralDoor): en.active.EtheralDoorSocle {
        var e: en.active.EtheralDoorSocle = new en.active.EtheralDoorSocle(h, cx, cy, i, door);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [58953, 30318, 38538];

    @:s public var door: en.inter.door.EtheralDoor;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem, door: en.inter.door.EtheralDoor) {
        super(h, cx, cy, i);
        this.dontStopBullets = true;
        this.hasGravity = false;
        this.door = door;
        this.hei = door.hei;
        this.radius = door.radius;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
        if (spr != null && spr.parent != null) {
            spr.parent.removeChild(spr);
        }
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 89, 90, 91:
            default:
                var flag: Bool;
                if (this.door != null) {
                    var door: en.inter.door.EtheralDoor;
                    door = this.door;
                    flag = door.life > 0 && !door.destroyed;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.door.setAffectS(x, sec, val, ignoreResist);
                }
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var flag: Bool;
        if (this.door != null) {
            var door: en.inter.door.EtheralDoor = this.door;
            flag = !(door.life > 0 && !door.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        this.door.applyAttackResult(a);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.door != null) {
            var door: en.inter.door.EtheralDoor = this.door;
            flag = !(door.life > 0 && !door.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            super.destroy();
        }
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.EtheralDoorSocle.__eclids;
    }
}
