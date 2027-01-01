// This file has been completely decompiled.
package tool.weap;

class ThrowingCards extends tool.Weapon {
    public var cardAmmoList: Array<en.bu.CardAmmo>;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.cardAmmoList = ([] : Array<en.bu.CardAmmo>);
    }

    public override function get_shootX(): Float {
        if (super.get_cycle() == 1) {
            var owner2: en.Hero = this.owner;
            return (owner2.cx + owner2.xr) * 24.0;
        }
        var owner3: en.Hero = this.owner;
        return (owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 15;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        var ownerCellY: Float = owner.cy + owner.yr;
        var cycle: Int = super.get_cycle();
        var n: Int = switch (cycle) {
            case 0: 9;
            case 1: 11;
            case 2: 9;
            default: 0;
        }
        return ownerCellY * 24.0 - 36.0 + n;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir((super.get_cycle() == 3 ? -this.owner.dir : this.owner.dir), (super.get_cycle() == 2 ? cast 1 : 0.5));
        var rx: Int = 96;
        var ry: Int = 72;
        var cycle: Int = super.get_cycle();
        var ang2: Float;
        var b: en.bu.Card;
                var ang: Float;
        switch (cycle) {
            case 0:
                ang2 = super.getBowTargetAng(cast Const.value0("ShootRange"), 0.2, null);
                b = this.createCardBullet(ang2);
                var glowColor3: Int = cast(super.get_curSkillInf().glowColor, Int);
                var value: Null<Float> = cast 2;
                if (value == null) {
                    value = 1.0;
                }
                b.removeAllLights(true);
                b.createLight(glowColor3, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            case 1:
                ang2 = super.getBowTargetAng(cast Const.value0("ShootRange"), 0.2, null);
                var frontCard: en.bu.Card = this.createCardBullet(ang2);
                var behindCard: en.bu.Card = this.createCardBullet(ang2 + Math.PI);
                frontCard.shootFromWeapon(this, this.owner.dir * 15);
                behindCard.shootFromWeapon(this, -this.owner.dir * 15);
            case 2:
                var startingAng: Float = -cast(super.get_curSkillInf().props.range, Float) / 2.0;
                if (this.owner.dir < 0) {
                    startingAng += Math.PI;
                }
                var stepAng: Float = cast(super.get_curSkillInf().props.range, Float) / cast(super.get_curSkillInf().props.count, Int);
                for (i in 0...super.get_curSkillInf().props.count) {
                    ang = startingAng + i * stepAng;
                    b = this.createCardBullet(ang);
                    var curSkillInf: Data.Weapon_strikeChain;
                    curSkillInf = super.get_curSkillInf();
                    var glowColor4: Int;
                    glowColor4 = cast(curSkillInf.glowColor, Int);
                    var value3: Null<Float>;
                    value3 = cast 2;
                    if (value3 == null) {
                        value3 = 1.0;
                    }
                    b.removeAllLights(true);
                    b.createLight(glowColor4, 1.2 * cast(value3, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                    b.hitLightIntensity = 1.0 / cast(super.get_curSkillInf().props.count, Int);
                }
            case 3:
                var n: Int = this.cardAmmoList.length;
                var n2: Int = 0;
                var cardAmmoList2: Array<en.bu.CardAmmo> = cast this.cardAmmoList;
                while (true) {
                    if (n2 >= cardAmmoList2.length) {
                        break;
                    }
                    var ammo: en.bu.CardAmmo;
                    ammo = cardAmmoList2[n2];
                    n2++;
                    var item: tool.InventItem;
                    item = this.item;
                    var inf = item.getItemData();
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var cy3: Float;
                    cy3 = owner3.cy;
                    var value4: Float;
                    value4 = (cy3 + owner3.yr) * 24.0;
                    var y: Float;
                    y = value4 - owner3.hei * 0.5 - ((ammo.cy + ammo.yr) * 24.0 - ammo.hei * 0.5);
                    var cx3: Float;
                    cx3 = owner2.cx;
                    var ang: Float = Math.atan2(y, (cx3 + owner2.xr) * 24.0 - (ammo.cx + ammo.xr) * 24.0);
                    b = new en.bu.Card(this.owner, atk, ang, 1.2 + Math.random() * 0.10000000000000009, true);
                    b.init();
                    b.initOrigin((ammo.cx + ammo.xr) * 24.0 + 12.0 * Math.cos(ang), (ammo.cy + ammo.yr) * 24.0 - ammo.hei * 0.5 + 12.0 * Math.sin(ang));
                    b.maxDist = (cast Const.value0("ShootRange")) * 1.25 * 24.0;
                    b.enableHeroFalling(null);
                    var curSkillInf3: Data.Weapon_strikeChain;
                    curSkillInf3 = super.get_curSkillInf();
                    var glowColor6: Int;
                    glowColor6 = cast(curSkillInf3.glowColor, Int);
                    var value6: Null<Float>;
                    value6 = cast 2;
                    if (value6 == null) {
                        value6 = 1.0;
                    }
                    b.removeAllLights(true);
                    b.createLight(glowColor6, 1.2 * cast(value6, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                    b.hitLightIntensity = 1.0 / n;
                    b.ignoreWalls = true;
                    var curSkillInf4: Data.Weapon_strikeChain;
                    curSkillInf4 = super.get_curSkillInf();
                    var glowColor8: Int;
                    glowColor8 = cast(curSkillInf4.glowColor, Int);
                    var line: en.BulletTail;
                    line = en.BulletTail.Line(glowColor8, 0.7, null);
                    b.tail = line;
                    this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, b.getTailColor());
                    ammo.destroy();
                }
                var cardAmmoList3: Array<en.bu.CardAmmo> = cast this.cardAmmoList;
                cardAmmoList3.splice(0, cardAmmoList3.length);
        }
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), 15297046, 48.0, 0.8, null, null);
        return false;
    }

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        this._cycle = v;
        return v;
    }

    public override function incrementCycle(): Void {
        super.incrementCycle();
        if (super.isLastCycle()) {
            super.setCritFeedback(cast 99999);
        }
    }

    public function createCardBullet(ang: Float): en.bu.Card {
        var item: tool.InventItem = this.item;
        var inf: Data.Item = item.getItemData();
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.Card = new en.bu.Card(this.owner, atk, ang, 1.2 + Math.random() * 0.10000000000000009, false);
        b.init();
        b.shootFromWeapon(this);
        b.enableHeroFalling(null);
        b.maxDist = (cast Const.value0("ShootRange")) * 1.25 * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var c: Int = super.get_cycle();
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        return b;
    }

    public function registerCardAmmo(ammo: en.bu.CardAmmo): Void {
        this.cardAmmoList.push(ammo);
    }

    public function unregisterCardAmmo(ammo: en.bu.CardAmmo): Void {
        this.cardAmmoList.remove(ammo);
    }
}
