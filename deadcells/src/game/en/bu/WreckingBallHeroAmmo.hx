// This file has been completely decompiled.
package en.bu;

class WreckingBallHeroAmmo extends en.loot.Ammo {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.WreckingBallHeroAmmo);
    public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, w: tool.weap.WreckingBall, innerColor: Int, outerColor: Int): en.bu.WreckingBallHeroAmmo {
        var e: en.bu.WreckingBallHeroAmmo = new en.bu.WreckingBallHeroAmmo(lvl, x, y, i, w, innerColor, outerColor);
        e.init();
        return e;
    }

    public var fromWeapon: tool.weap.WreckingBall;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, w: tool.weap.WreckingBall, innerColor: Int, outerColor: Int) {
        super(lvl, x, y, i, null);
        this.fromWeapon = w;
        this.glowInnerColor = innerColor;
        this.glowOuterColor = outerColor;
    }

    public static var __eclids: Array<Int> = [44534, 60619, 35645, 38538];

    public override function shouldSave(): Bool {
        return false;
    }

    public override function init(): Void {
        super.init();
        if (this.fromWeapon != null) {
            this.fromWeapon.registerAmmo(this);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.setGlowColor(this.glowInnerColor, this.glowOuterColor, null, null);
    }

    public override function getCLID(): Int {
        return en.bu.WreckingBallHeroAmmo.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.WreckingBallHeroAmmo.__eclids;
    }
}
