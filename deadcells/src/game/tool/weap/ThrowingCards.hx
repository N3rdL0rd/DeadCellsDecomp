// This file has been completely decompiled.
package tool.weap;

class ThrowingCards extends tool.Cooldown.Weapon {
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
        var owner2: en.Hero = this.owner;
        var var7: Float = owner2.cy + owner2.yr;
        var cycle: Int = super.get_cycle();
        var var5: Int = switch (cycle) {
            case 0: 9;
            case 1: 11;
            case 2: 9;
            default: 0;
        }
        return var7 * 24.0 - 36.0 + var5;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir((super.get_cycle() == 3 ? -this.owner.dir : this.owner.dir), (super.get_cycle() == 2 ? cast 1 : 0.5));
        var rx: Int = 96;
        var ry: Int = 72;
        var cycle: Int = super.get_cycle();
        var ang1: Float;
        var b: en.bu.Card;
                var ang: Float;
        switch (cycle) {
            case 0:
                ang1 = super.getBowTargetAng(cast 11, 0.2, null);
                b = this.createCardBullet(ang1);
                var glowColor3: Int = cast(super.get_curSkillInf().glowColor, Int);
                var var69: Null<Float> = cast 2;
                if (var69 == null) {
                    var69 = 1.0;
                }
                b.removeAllLights(true);
                b.createLight(glowColor3, 1.2 * cast(var69, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            case 1:
                ang1 = super.getBowTargetAng(cast 11, 0.2, null);
                var frontCard: en.bu.Card = this.createCardBullet(ang1);
                var behindCard: en.bu.Card = this.createCardBullet(ang1 + Math.PI);
                frontCard.shootFromWeapon(this, this.owner.dir * 15);
                behindCard.shootFromWeapon(this, -this.owner.dir * 15);
            case 2:
                var var92: Float = -cast(super.get_curSkillInf().props.range, Float) / 2.0;
                if (this.owner.dir < 0) {
                    var92 += Math.PI;
                }
                var stepAng: Float = cast(super.get_curSkillInf().props.range, Float) / cast(super.get_curSkillInf().props.count, Int);
                for (i in 0...super.get_curSkillInf().props.count) {
                    ang = var92 + i * stepAng;
                    b = this.createCardBullet(ang);
                    var curSkillInf: Rows.StrikeRow;
                    curSkillInf = super.get_curSkillInf();
                    var glowColor4: Int;
                    glowColor4 = cast(curSkillInf.glowColor, Int);
                    var var116: Null<Float>;
                    var116 = cast 2;
                    if (var116 == null) {
                        var116 = 1.0;
                    }
                    b.removeAllLights(true);
                    b.createLight(glowColor4, 1.2 * cast(var116, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                    b.hitLightIntensity = 1.0 / cast(super.get_curSkillInf().props.count, Int);
                }
            case 3:
                var n: Int = this.cardAmmoList.length;
                var var140: Int = 0;
                var cardAmmoList2: Array<en.bu.CardAmmo> = cast this.cardAmmoList;
                while (true) {
                    if (var140 >= cardAmmoList2.length) {
                        break;
                    }
                    var ammo: en.bu.CardAmmo;
                    ammo = cardAmmoList2[var140];
                    var140++;
                    var item3: tool.InventItem;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var kind2: tool.InventItemKind;
                        kind2 = item3.kind;
                        var var48: String;
                        switch (kind2) {
                            case Weapon(enumParam296):
                                var48 = enumParam296;
                            case Active(enumParam297):
                                var48 = enumParam297;
                            case Talisman(enumParam298):
                                var48 = enumParam298;
                            case BagItem(enumParam299):
                                var48 = enumParam299;
                            case __D_Passive:
                                var48 = null;
                            case Consumable(enumParam300):
                                var48 = enumParam300;
                            case PreciousLoot(enumParam301):
                                var48 = enumParam301;
                            case Meta(enumParam302):
                                var48 = enumParam302;
                            case Perk(enumParam303):
                                var48 = enumParam303;
                            case Skin(enumParam304):
                                var48 = enumParam304;
                            case Head(enumParam305):
                                var48 = enumParam305;
                            case Aspect(enumParam306):
                                var48 = enumParam306;
                            case BossRushStatueUnlock(enumParam307):
                                var48 = enumParam307;
                        }
                        item3._itemData = dataItem.byId.get(var48);
                    }
                    var itemData3 = item3._itemData;
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var cy3: Float;
                    cy3 = owner3.cy;
                    var var166: Float;
                    var166 = (cy3 + owner3.yr) * 24.0;
                    var var181: Float;
                    var181 = var166 - owner3.hei * 0.5 - ((ammo.cy + ammo.yr) * 24.0 - ammo.hei * 0.5);
                    var cx3: Float;
                    cx3 = owner2.cx;
                    var a2: Float = Math.atan2(var181, (cx3 + owner2.xr) * 24.0 - (ammo.cx + ammo.xr) * 24.0);
                    b = new en.bu.Card(this.owner, atk, a2, 1.2 + Math.random() * 0.10000000000000009, true);
                    b.init();
                    b.initOrigin((ammo.cx + ammo.xr) * 24.0 + 12.0 * Math.cos(a2), (ammo.cy + ammo.yr) * 24.0 - ammo.hei * 0.5 + 12.0 * Math.sin(a2));
                    b.maxDist = (cast 11) * 1.25 * 24.0;
                    b.enableHeroFalling(null);
                    var curSkillInf3: Rows.StrikeRow;
                    curSkillInf3 = super.get_curSkillInf();
                    var glowColor6: Int;
                    glowColor6 = cast(curSkillInf3.glowColor, Int);
                    var var237: Null<Float>;
                    var237 = cast 2;
                    if (var237 == null) {
                        var237 = 1.0;
                    }
                    b.removeAllLights(true);
                    b.createLight(glowColor6, 1.2 * cast(var237, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                    b.hitLightIntensity = 1.0 / n;
                    b.ignoreWalls = true;
                    var curSkillInf4: Rows.StrikeRow;
                    curSkillInf4 = super.get_curSkillInf();
                    var glowColor8: Int;
                    glowColor8 = cast(curSkillInf4.glowColor, Int);
                    var var53: en.BulletTail;
                    var53 = en.BulletTail.Line(glowColor8, 0.7, null);
                    b.tail = var53;
                    this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), a2, b.getTailColor());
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
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var10: String;
            switch (kind2) {
                case Weapon(enumParam61):
                    var10 = enumParam61;
                case Active(enumParam62):
                    var10 = enumParam62;
                case Talisman(enumParam63):
                    var10 = enumParam63;
                case BagItem(enumParam64):
                    var10 = enumParam64;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam65):
                    var10 = enumParam65;
                case PreciousLoot(enumParam66):
                    var10 = enumParam66;
                case Meta(enumParam67):
                    var10 = enumParam67;
                case Perk(enumParam68):
                    var10 = enumParam68;
                case Skin(enumParam69):
                    var10 = enumParam69;
                case Head(enumParam70):
                    var10 = enumParam70;
                case Aspect(enumParam71):
                    var10 = enumParam71;
                case BossRushStatueUnlock(enumParam72):
                    var10 = enumParam72;
            }
            item3._itemData = dataItem.byId.get(var10);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.Card = new en.bu.Card(this.owner, atk, ang, 1.2 + Math.random() * 0.10000000000000009, false);
        b.init();
        b.shootFromWeapon(this);
        b.enableHeroFalling(null);
        b.maxDist = (cast 11) * 1.25 * 24.0;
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
