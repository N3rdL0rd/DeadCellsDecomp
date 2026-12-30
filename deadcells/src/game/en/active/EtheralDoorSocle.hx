// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.HSprite;

class EtheralDoorSocle extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem, door: en.inter.door.EtheralDoor): en.active.EtheralDoorSocle {
        var e: en.active.EtheralDoorSocle = new en.active.EtheralDoorSocle(h, cx, cy, i, door);
        e.init();
        return e;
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
        var spr2: HSprite = this.spr;
        if (spr2 != null && spr2.parent != null) {
            spr2.parent.removeChild(spr2);
        }
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        var var14: Bool;
        switch (x) {
            case 89, 90, 91:
            default:
                if (this.door != null) {
                    var door2: en.inter.door.EtheralDoor;
                    door2 = this.door;
                    var14 = door2.life > 0 && !door2.destroyed;
                } else {
                    var14 = false;
                }
                if (var14) {
                    this.door.setAffectS(x, sec, val, ignoreResist);
                }
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var9: Bool;
        if (this.door != null) {
            var door2: en.inter.door.EtheralDoor = this.door;
            var9 = !(door2.life > 0 && !door2.destroyed);
        } else {
            var9 = true;
        }
        if (var9) {
            return;
        }
        this.door.applyAttackResult(a);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var8: Bool;
        if (this.door != null) {
            var door2: en.inter.door.EtheralDoor = this.door;
            var8 = !(door2.life > 0 && !door2.destroyed);
        } else {
            var8 = true;
        }
        if (var8) {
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
