// This file has been completely decompiled.
package tool.weap.dual;

import level.Platform;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;

class LanternRanged extends tool.weap.BaseBow {
    public var recentPos: tool.FPoint;
    public var souls: Array<en.SmallSoul>;
    public var maxDist: Float;
    public var maxSpeed: Float;
    public var bulletSoul: en.SmallSoul;
    public var ringOffset: Float;
    public var lastNbSoulCast: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.lastNbSoulCast = 0;
        this.ringOffset = 0.0;
        this.souls = ([] : Array<en.SmallSoul>);
        super(o, i);
        this.recentPos = new tool.FPoint((o.cx + o.xr) * 24.0, (o.cy + o.yr) * 24.0 - o.hei * 0.5);
        this.maxDist = cast(this.itemInf.props.distance, Float) * 24.0;
        this.maxSpeed = cast(this.itemInf.props.speed2, Float) * 24.0;
        for (s in this.skills) {
            s.dynOnChargeStart = function() {
        if (!this.disableSounds) {
            this.playChargeSfx(null, null, (null : Null<Float>), null);
        }
        this.bowChargeF = 0.0;
        this.fullChargeAnnounce = 0;
        var loop: libs.heaps.slib.AnimManager = this.owner.spr.get_anim().play(this.getAnimId()).loop(null);
        var animSpeed: Float = cast(this.getAnimSpeed(), Float);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = animSpeed;
        }
        loop.setPlayRatio(this.startAnimRatio);
        this.onBowChargeStart();
    };
            s.dynOnCharging = function(sr: Float) {
        this.onBowCharging(sr);
        var ar: Float = this.owner.spr.get_anim().getPlayRatio();
        if (this.owner.spr.groupName != this.getAnimId()) {
            this.owner.spr.get_anim().play(this.getAnimId()).loop(null);
            this.owner.spr.get_anim().setPlayRatio(ar);
        }
        var animSpeed: Float = cast(this.getAnimSpeed(), Float);
        var nbSoulCast: Int = this.getNbSoulCast();
        var propsPct: Float = cast(this.get_curSkillInf().props.pct, Float);
        var speed: Float = animSpeed * (1.0 + nbSoulCast * propsPct);
        var anim: libs.heaps.slib.AnimManager = this.owner.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = speed;
        }
    };
        }
        var i1: Int = 0;
        var itemAmmo: Int = this.item.ammo;
        while (i1 < itemAmmo) {
            i1++;
            this.createSoulFrom(this.owner);
        }
    }

    public function createSoulFrom(e: Entity): en.SmallSoul {
        var ret: en.SmallSoul = new en.SmallSoul(e._level, e.cx, e.cy, true);
        ret.init();
        ret.sprScaleX = ret.sprScaleY = 0.4;
        this.souls.push(ret);
        return ret;
    }

    public override function dispose(): Void {
        super.dispose();
        for (s in this.souls) {
            s.setActive(false);
            s.destroy();
        }
    }

    public function gainSoul(e: Entity): Void {
        var flag: Bool;
        var enumParam: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag2: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        if ((pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo) && this.item.ammo >= this.item.getMaxAmmo()) {
            return;
        }
        var item: tool.InventItem = this.item;
        var n: Int = item.ammo + 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam114):
                    enumParam = enumParam114;
                case Active(enumParam115):
                    enumParam = enumParam115;
                case Talisman(enumParam116):
                    enumParam = enumParam116;
                case BagItem(enumParam117):
                    enumParam = enumParam117;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam118):
                    enumParam = enumParam118;
                case PreciousLoot(enumParam119):
                    enumParam = enumParam119;
                case Meta(enumParam120):
                    enumParam = enumParam120;
                case Perk(enumParam121):
                    enumParam = enumParam121;
                case Skin(enumParam122):
                    enumParam = enumParam122;
                case Head(enumParam123):
                    enumParam = enumParam123;
                case Aspect(enumParam124):
                    enumParam = enumParam124;
                case BossRushStatueUnlock(enumParam125):
                    enumParam = enumParam125;
            }
            flag = enumParam != null;
        }
        if (flag) {
            if (item._itemData == null) {
                dataItem = Data.item;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam126):
                        enumParam = enumParam126;
                    case Active(enumParam127):
                        enumParam = enumParam127;
                    case Talisman(enumParam128):
                        enumParam = enumParam128;
                    case BagItem(enumParam129):
                        enumParam = enumParam129;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam130):
                        enumParam = enumParam130;
                    case PreciousLoot(enumParam131):
                        enumParam = enumParam131;
                    case Meta(enumParam132):
                        enumParam = enumParam132;
                    case Perk(enumParam133):
                        enumParam = enumParam133;
                    case Skin(enumParam134):
                        enumParam = enumParam134;
                    case Head(enumParam135):
                        enumParam = enumParam135;
                    case Aspect(enumParam136):
                        enumParam = enumParam136;
                    case BossRushStatueUnlock(enumParam137):
                        enumParam = enumParam137;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var maxAmmo: Int = item.getMaxAmmo();
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            maxAmmo3 = maxAmmo2;
        } else {
            maxAmmo3 = n;
        }
        @:bypassAccessor item.ammo = maxAmmo3;
        super.updateAmmoHud();
        var newSoul: en.SmallSoul = this.createSoulFrom(e);
        var newSoulCd: tool.Cooldown = newSoul.cd;
        newSoulCd._setF(1438646272, newSoul.cd.baseFps, false);
        newSoul.bumpAwayFrom(this.owner, 3.0, null);
    }

    public function consumeSoul(): en.SmallSoul {
        if (this.item.ammo <= 0) {
            return null;
        }
        var item: tool.InventItem = this.item;
        var n: Int = item.ammo - 1;
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam73):
                    enumParam = enumParam73;
                case Active(enumParam74):
                    enumParam = enumParam74;
                case Talisman(enumParam75):
                    enumParam = enumParam75;
                case BagItem(enumParam76):
                    enumParam = enumParam76;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam77):
                    enumParam = enumParam77;
                case PreciousLoot(enumParam78):
                    enumParam = enumParam78;
                case Meta(enumParam79):
                    enumParam = enumParam79;
                case Perk(enumParam80):
                    enumParam = enumParam80;
                case Skin(enumParam81):
                    enumParam = enumParam81;
                case Head(enumParam82):
                    enumParam = enumParam82;
                case Aspect(enumParam83):
                    enumParam = enumParam83;
                case BossRushStatueUnlock(enumParam84):
                    enumParam = enumParam84;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam85):
                        enumParam = enumParam85;
                    case Active(enumParam86):
                        enumParam = enumParam86;
                    case Talisman(enumParam87):
                        enumParam = enumParam87;
                    case BagItem(enumParam88):
                        enumParam = enumParam88;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam89):
                        enumParam = enumParam89;
                    case PreciousLoot(enumParam90):
                        enumParam = enumParam90;
                    case Meta(enumParam91):
                        enumParam = enumParam91;
                    case Perk(enumParam92):
                        enumParam = enumParam92;
                    case Skin(enumParam93):
                        enumParam = enumParam93;
                    case Head(enumParam94):
                        enumParam = enumParam94;
                    case Aspect(enumParam95):
                        enumParam = enumParam95;
                    case BossRushStatueUnlock(enumParam96):
                        enumParam = enumParam96;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var ammo: Int;
        if (flag2) {
            var maxAmmo: Int = item.getMaxAmmo();
            var maxAmmo2: Int;
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = n;
        }
        @:bypassAccessor item.ammo = ammo;
        super.updateAmmoHud();
        return this.souls.shift();
    }

    public override function interrupt(): Void {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge;
        var flag: Bool;
        if (dynamicCharge == 3) {
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            var value: Float;
            if (curSkill.chargeF <= 0.01) {
                value = 1.0;
            } else {
                var value2: Float;
                value2 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                value = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            }
            flag = value >= 1.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var item: tool.InventItem = this.item;
            var flag3: Bool;
            var enumParam: String;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                var kind2: tool.InventItemKind;
                kind2 = item.kind;
                switch (kind2) {
                    case Weapon(enumParam88):
                        enumParam = enumParam88;
                    case Active(enumParam89):
                        enumParam = enumParam89;
                    case Talisman(enumParam90):
                        enumParam = enumParam90;
                    case BagItem(enumParam91):
                        enumParam = enumParam91;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam92):
                        enumParam = enumParam92;
                    case PreciousLoot(enumParam93):
                        enumParam = enumParam93;
                    case Meta(enumParam94):
                        enumParam = enumParam94;
                    case Perk(enumParam95):
                        enumParam = enumParam95;
                    case Skin(enumParam96):
                        enumParam = enumParam96;
                    case Head(enumParam97):
                        enumParam = enumParam97;
                    case Aspect(enumParam98):
                        enumParam = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        enumParam = enumParam99;
                }
                flag3 = enumParam != null;
            }
            var flag4: Bool;
            if (flag3) {
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item.kind;
                    switch (kind3) {
                        case Weapon(enumParam100):
                            enumParam = enumParam100;
                        case Active(enumParam101):
                            enumParam = enumParam101;
                        case Talisman(enumParam102):
                            enumParam = enumParam102;
                        case BagItem(enumParam103):
                            enumParam = enumParam103;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam104):
                            enumParam = enumParam104;
                        case PreciousLoot(enumParam105):
                            enumParam = enumParam105;
                        case Meta(enumParam106):
                            enumParam = enumParam106;
                        case Perk(enumParam107):
                            enumParam = enumParam107;
                        case Skin(enumParam108):
                            enumParam = enumParam108;
                        case Head(enumParam109):
                            enumParam = enumParam109;
                        case Aspect(enumParam110):
                            enumParam = enumParam110;
                        case BossRushStatueUnlock(enumParam111):
                            enumParam = enumParam111;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                flag4 = item._itemData.commonProps.ammo != null;
            } else {
                flag4 = false;
            }
            flag2 = !flag4 || this.item.ammo > 0;
        } else {
            flag2 = false;
        }
        if (flag2) {
            super.dynamicChargeExecute();
        }
        if (!this.destroyed && super.get_curSkill() != null) {
            super.get_curSkill().interrupt();
        }
        this.playShootAnim();
    }

    public override function playShootAnim(): Void {
        var id: String = super.get_curSkillInf().animId;
        var speed: Null<Float> = super.getAnimSpeed();
        var play: AnimManager = this.owner.spr.get_anim().play(id, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(speed, Float);
        }
        play.stopOnLastFrame();
        this.owner.pushScarf(1.5);
    }

    public override function initAnimIds(): Void {
        this.chargeAnims = ["AtkLanternLoadCast", "AtkLanternLoadCast"];
        this.shootAnims = ["AtkLanternCast", "AtkLanternCast"];
    }

    public override function killEntities(): Void {
        if (this.souls == null) {
            return;
        }
        for (s in this.souls) {
            s.destroy();
        }
        this.souls = ([] : Array<en.SmallSoul>);
    }

    public function getNbSoulCast(): Int {
        if (!super.isCharging()) {
            return -1;
        }
        var singleChargeTime: Float = super.get_curSkillInf().charge / super.get_attackSpeed();
        var charge: Float = super.getBowElapsedChargeS() - singleChargeTime;
        if (charge < 0.0) {
            return -1;
        }
        var itemAmmo: Int = this.item.ammo;
        var value: Float = charge / singleChargeTime;
        var value2: Int;
        if (value >= 0.0) {
            value2 = Std.int(value);
        } else {
            var value3: Int = Std.int(value);
            value2 = (value == value3 ? value3 : value3 - 1);
        }
        return (itemAmmo < 1 + value2 ? itemAmmo : 1 + value2);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        var n: Int = this.getNbSoulCast();
        var targets: Array<Entity> = ([] : Array<Entity>);
        for (i in 0...n) {
            var b: en.Bullet = this.shootSingleSoul(i, n, targets);
            var curSkillInf = super.get_curSkillInf();
            var props = curSkillInf.props;
            var value: Float = cast(props.tick, Float) * i;
            b.bulletDelayF = (value <= 0.0 ? 0.0 : 60.0 * value);
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
        }
        this.owner._level.viewport.shakeS(0.4, 0.8, 0.2 + cast(super.get_curSkillInf().props.tick, Float) * n);
        var owner: en.Hero = this.owner;
        var value2: Float = 0.1 * -this.owner.dir * n;
        if (owner.life > 0 && !owner.destroyed) {
            var n2: Int = (value2 > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (owner.dx + owner.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
            var value4: Float;
            if (owner.get_pf() == null) {
                value4 = 0.0;
            } else {
                var value5: Float = owner.cx + owner.xr;
                var left: Int;
                if (n2 == -1) {
                    left = owner.get_pf().left;
                } else {
                    var pf = owner.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value6: Float = value5 - left;
                value4 = (value6 < 0.0 ? -value6 : value6);
            }
            if (value3 < value4) {
                (cast owner : Entity).bump(value2, 0.0, true);
            }
        }
        super.stopCritFeedback();
    }

    public function shootSingleSoul(index: Int, total: Int, targeted: Array<Entity>): en.Bullet {
        var item3: tool.InventItem = this.item;
        var enumParam: String;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam414):
                    enumParam = enumParam414;
                case Active(enumParam415):
                    enumParam = enumParam415;
                case Talisman(enumParam416):
                    enumParam = enumParam416;
                case BagItem(enumParam417):
                    enumParam = enumParam417;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam418):
                    enumParam = enumParam418;
                case PreciousLoot(enumParam419):
                    enumParam = enumParam419;
                case Meta(enumParam420):
                    enumParam = enumParam420;
                case Perk(enumParam421):
                    enumParam = enumParam421;
                case Skin(enumParam422):
                    enumParam = enumParam422;
                case Head(enumParam423):
                    enumParam = enumParam423;
                case Aspect(enumParam424):
                    enumParam = enumParam424;
                case BossRushStatueUnlock(enumParam425):
                    enumParam = enumParam425;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        var ang: Float;
        var inf: Rows.ItemRow2 = item3._itemData;
        var range: Float = (cast 11) * cast(inf.props.range, Float);
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.8);
        this.bulletSoul = this.consumeSoul();
        var bulletSoulCd: tool.Cooldown = this.bulletSoul.cd;
        bulletSoulCd._setF(1442840576, 0.5 * this.bulletSoul.cd.baseFps, false);
        var owner3: en.Hero = this.owner;
        var th: tool.TargetHelper = owner3._team.get_targetHelper().init(owner3);
        th.filterOnlyInFront();
        th.filterUntargetables();
        th.filterByDistance(range + 3.0, null, null);
        th.filterBySight(null, (null : Null<Int>));
        th.removeBreakables();
        th.closestTo(th.owner, range, 1.0);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        var e: Entity;
        var e: Entity;
        for (e_it in targeted) {
            e = e_it;
            th.same(e, cast -2);
        }
        th.is(en.Mob, cast 5);
        e = th.getBest();
        if (e != null) {
            targeted.push(e);
        }
        if (e != null) {
            if (this.bulletSoul == null) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var value: Float;
                value = e.cx + e.xr;
                var value2: Float;
                value2 = e.hei * 0.25;
                ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.random() * value2 * (Std.random(2) * 2 - 1) - ((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5), value * 24.0 - (owner2.cx + owner2.xr) * 24.0);
            } else {
                var bulletSoul2: en.SmallSoul;
                bulletSoul2 = this.bulletSoul;
                var value3: Float;
                value3 = e.cx + e.xr;
                var value4: Float;
                value4 = e.hei * 0.25;
                ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.random() * value4 * (Std.random(2) * 2 - 1) - ((bulletSoul2.cy + bulletSoul2.yr) * 24.0 - bulletSoul2.hei * 0.5), value3 * 24.0 - (bulletSoul2.cx + bulletSoul2.xr) * 24.0);
            }
        } else {
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
        }
        if (e == null && this.owner.cd.fastCheck.exists(1444937728)) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            ang = Math.atan2(Std.int(this.recentPos.y / 24.0) - (bulletSoul3.cy + bulletSoul3.yr), Std.int(this.recentPos.x / 24.0) - (bulletSoul3.cx + bulletSoul3.xr)) + (0.03 + Math.random() * 0.07) * (Std.random(2) * 2 - 1);
        }
        var flag: Bool;
        if (e != null) {
            var owner4: en.Hero = this.owner;
            flag = owner4.life > 0 && !owner4.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1444937728, 0.5 * this.owner.cd.baseFps, false);
            var recentPos: tool.FPoint = this.recentPos;
            recentPos.x = (e.cx + e.xr) * 24.0;
            recentPos.y = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam426):
                    enumParam = enumParam426;
                case Active(enumParam427):
                    enumParam = enumParam427;
                case Talisman(enumParam428):
                    enumParam = enumParam428;
                case BagItem(enumParam429):
                    enumParam = enumParam429;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam430):
                    enumParam = enumParam430;
                case PreciousLoot(enumParam431):
                    enumParam = enumParam431;
                case Meta(enumParam432):
                    enumParam = enumParam432;
                case Perk(enumParam433):
                    enumParam = enumParam433;
                case Skin(enumParam434):
                    enumParam = enumParam434;
                case Head(enumParam435):
                    enumParam = enumParam435;
                case Aspect(enumParam436):
                    enumParam = enumParam436;
                case BossRushStatueUnlock(enumParam437):
                    enumParam = enumParam437;
            }
            item4._itemData = dataItem2.byId.get(enumParam);
        }
        inf = item4._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, total >= cast(this.itemInf.props.count, Int));
        var b: en.bu.LanternSoulBullet = new en.bu.LanternSoulBullet(this.owner, atk, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int), this.bulletSoul);
        b.init();
        b.ignoreWalls = true;
        b.shootFromWeapon(this, false);
        b.maxDist = range * 24.0;
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value5: Null<Float> = cast 2;
        if (value5 == null) {
            value5 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2 * cast(value5, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var propsScale: Null<Float> = super.get_curSkillInf().props.scale;
        b.sprScaleX = b.sprScaleY = cast(propsScale, Float);
        this.owner._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
        return b;
    }

    public override function get_shootX(): Float {
        var flag: Bool;
        if (this.bulletSoul != null) {
            var bulletSoul2: en.SmallSoul = this.bulletSoul;
            flag = bulletSoul2.life > 0 && !bulletSoul2.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            return (bulletSoul3.cx + bulletSoul3.xr) * 24.0;
        }
        return super.get_shootX();
    }

    public override function get_shootY(): Float {
        var flag: Bool;
        if (this.bulletSoul != null) {
            var bulletSoul2: en.SmallSoul = this.bulletSoul;
            flag = bulletSoul2.life > 0 && !bulletSoul2.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            return (bulletSoul3.cy + bulletSoul3.yr) * 24.0;
        }
        return super.get_shootY();
    }

    public function getTargetSpot(index: Int): h2d.col.Point {
        var charged: Bool = this.getNbSoulCast() > index;
        if (charged) {
            return this.getChargedTargetSpot(index);
        }
        return this.getNormalTargetSpot(index);
    }

    public function getChargedTargetSpot(index: Int): h2d.col.Point {
        var dist: Int = 48;
        var tick: Float = Math.PI * 2.0 / this.getNbSoulCast();
        var angle: Float = this.ringOffset + tick * index;
        var owner2: en.Hero = this.owner;
        var value: Float = owner2.cx + owner2.xr;
        var value2: Float = Math.sin(angle);
        value2 *= dist;
        var owner3: en.Hero = this.owner;
        return new h2d.col.Point(value * 24.0 + value2, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 + Math.cos(angle) * dist);
    }

    public function getNormalTargetSpot(index: Int): h2d.col.Point {
        var ftime: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
        var nucleusAng: Float = Math.cos(ftime * 0.006 * Math.PI);
        var tick: Float = Math.PI * 2.0 / this.souls.length;
        var currentAng: Float = nucleusAng + tick * index;
        var ftime2: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
        var bobRatio: Float = Math.sin(ftime2 * 0.006 * Math.PI * 2.0 * 1.5 + Math.PI * (index / this.souls.length));
        var owner2: en.Hero = this.owner;
        var centerX: Float = (owner2.cx + owner2.xr) * 24.0 - this.owner.dir * 24 * 1.5;
        var owner3: en.Hero = this.owner;
        var centerY: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 - 18.0;
        var maxDist: Float = 18.0;
        var offsetX: Float = Math.cos(currentAng) * bobRatio * maxDist;
        var offsetY: Float = Math.sin(currentAng) * bobRatio * maxDist;
        return new h2d.col.Point(centerX + offsetX, centerY + offsetY);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var smallSouls: Array<en.SmallSoul> = ([] : Array<en.SmallSoul>);
        for (soul in this.souls) {
            if (soul.life > 0 && !soul.destroyed) {
                smallSouls.push(soul);
            }
        }
        if (smallSouls.length != this.item.ammo) {
            this.killEntities();
            var i: Int = 0;
            var itemAmmo: Int = this.item.ammo;
            while (i < itemAmmo) {
                i++;
                this.createSoulFrom(this.owner);
            }
        }
    }

    public override function postUpdate(): Void {
        var nbSoulCast: Int = this.getNbSoulCast();
        this.ringOffset += this.owner._level.tmod * nbSoulCast * 0.01 * this.owner.dir;
        if (this.ringOffset >= Math.PI * 2.0) {
            this.ringOffset -= Math.PI * 2.0;
        }
        if (this.souls == null) {
            this.souls = ([] : Array<en.SmallSoul>);
        }
        super.postUpdate();
        if (!this.critFeedback && super.isCharging() && nbSoulCast >= cast(this.itemInf.props.count, Int)) {
            super.setCritFeedback(super.get_curSkillInf().props.fullCharge);
            this.owner._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound); }) : hxd.res.Sound), this.owner, 1.0, 1.0, "soulLoad");
        }
        if (super.isCharging() && this.lastNbSoulCast < nbSoulCast) {
            this.owner._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_lantern_soul_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), this.owner, 1.0, 1.0, "soulLoad");
        }
        var soulsLength: Int = this.souls.length;
        for (i in 0...soulsLength) {
            var charged: Bool;
            charged = i < nbSoulCast;
            var newSpot: h2d.col.Point;
            newSpot = this.getTargetSpot(i);
            var flag: Bool;
            if (this.souls[i] != null) {
                var soul: en.SmallSoul;
                soul = this.souls[i];
                flag = !(soul.life > 0 && !soul.destroyed);
            } else {
                flag = true;
            }
            if (flag) {
                continue;
            }
            if (charged) {
                this.souls[i].charged = true;
                this.souls[i].overrideColor(16739840, null);
                var cd2: tool.Cooldown;
                cd2 = this.souls[i].cd;
                cd2._setF(1438646272, 99999.0 * this.souls[i].cd.baseFps, false);
                this.souls[i].followFactor = 3.0;
                var soul2: en.SmallSoul;
                soul2 = this.souls[i];
                soul2.sprScaleX = soul2.sprScaleY = 1.0;
                this.souls[i].angTrail = (this.owner.dir == 1 ? 0.0 : 3.14);
            } else {
                if (!this.souls[i].cd.fastCheck.exists(1442840576)) {
                    this.souls[i].charged = false;
                    this.souls[i].overrideColor(5583871, null);
                    var cd3: tool.Cooldown;
                    cd3 = this.souls[i].cd;
                    cd3._unsetK(1438646272);
                    this.souls[i].followFactor = 1.0;
                    var soul3: en.SmallSoul;
                    soul3 = this.souls[i];
                    soul3.sprScaleX = soul3.sprScaleY = 0.4;
                    this.souls[i].angTrail = Math.PI * 0.5;
                }
            }
            var soul4: en.SmallSoul;
            soul4 = this.souls[i];
            var newSpotX: Float;
            newSpotX = newSpot.x;
            soul4.targetX = newSpot.x;
            var soul5: en.SmallSoul;
            soul5 = this.souls[i];
            var newSpotY: Float;
            newSpotY = newSpot.y;
            soul5.targetY = newSpot.y;
        }
        this.lastNbSoulCast = nbSoulCast;
    }
}
