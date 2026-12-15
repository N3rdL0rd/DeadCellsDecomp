// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;

enum __ClosureCtx_23214 {
    Ctx(arg0: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }, arg1: en.bu.ThrowingSpearBullet, arg2: tool.weap.ThrowingSpearWeapon);
}

class ThrowingSpearWeapon extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        var var17: Bool;
        var var15: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var23: Bool;
        var var28: Int;
        var var27: Int;
        super(o, i);
        var item2: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var17 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam67):
                    var15 = enumParam67;
                case Active(enumParam68):
                    var15 = enumParam68;
                case Talisman(enumParam69):
                    var15 = enumParam69;
                case BagItem(enumParam70):
                    var15 = enumParam70;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam71):
                    var15 = enumParam71;
                case PreciousLoot(enumParam72):
                    var15 = enumParam72;
                case Meta(enumParam73):
                    var15 = enumParam73;
                case Perk(enumParam74):
                    var15 = enumParam74;
                case Skin(enumParam75):
                    var15 = enumParam75;
                case Head(enumParam76):
                    var15 = enumParam76;
                case Aspect(enumParam77):
                    var15 = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    var15 = enumParam78;
            }
            var17 = var15 != null;
        }
        if (var17) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam79):
                        var15 = enumParam79;
                    case Active(enumParam80):
                        var15 = enumParam80;
                    case Talisman(enumParam81):
                        var15 = enumParam81;
                    case BagItem(enumParam82):
                        var15 = enumParam82;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam83):
                        var15 = enumParam83;
                    case PreciousLoot(enumParam84):
                        var15 = enumParam84;
                    case Meta(enumParam85):
                        var15 = enumParam85;
                    case Perk(enumParam86):
                        var15 = enumParam86;
                    case Skin(enumParam87):
                        var15 = enumParam87;
                    case Head(enumParam88):
                        var15 = enumParam88;
                    case Aspect(enumParam89):
                        var15 = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        var15 = enumParam90;
                }
                item2._itemData = dataItem.byId.get(var15);
            }
            var23 = item2._itemData.commonProps.ammo != null;
        } else {
            var23 = false;
        }
        if (var23) {
            var maxAmmo2: Int = item2.getMaxAmmo();
            if (maxAmmo < 0) {
                var28 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    var28 = maxAmmo2;
                } else {
                    var28 = maxAmmo;
                }
            }
            var27 = var28;
        } else {
            var27 = maxAmmo;
        }
        item2.ammo = var27;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onOutOfAmmoTry(): Void {
        var tcx: Int;
        var txr: Float;
        var tcy: Int;
        var dirToAmmo: Int;
        var map4: LevelMap;
        var var188: Int;
        var var268: CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var targetAmmo: en.loot.Ammo = null;
        for (a in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (a.item == this.item && a._team == pr.Game.ME.hero._team) {
                targetAmmo = a;
            }
        }
        if (targetAmmo == null) {
            for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (b.itemAmmoRef == this.item && b._team == pr.Game.ME.hero._team) {
                    targetAmmo = b.createAmmoDrop();
                    b.destroy();
                }
            }
        }
        if (targetAmmo != null && !targetAmmo.magneting) {
            tcx = targetAmmo.cx;
            txr = targetAmmo.xr;
            tcy = targetAmmo.cy;
            var owner3: en.Hero = this.owner;
            if (targetAmmo == null) {
                dirToAmmo = owner3.dir;
            } else {
                dirToAmmo = ((targetAmmo.cx + targetAmmo.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
            }
        } else {
            super.onOutOfAmmoTry();
            return;
        }
        var map2: LevelMap = this.owner._level.map;
        var var20: Bool = tcx < 0 || tcx >= map2.wid || tcy < 0 || tcy >= map2.hei || map2.collisions[tcx + tcy * map2.wid] & 1 != 0;
        if (var20) {
            var map3: LevelMap = this.owner._level.map;
            var20 = tcx < 0 || tcx >= map3.wid || tcy - 1 < 0 || tcy - 1 >= map3.hei || map3.collisions[tcx + (tcy - 1) * map3.wid] & 1 != 0;
            if (!var20) {
                tcy--;
            } else {
                map4 = this.owner._level.map;
                var20 = tcx - dirToAmmo < 0 || tcx - dirToAmmo >= map4.wid || tcy < 0 || tcy >= map4.hei || map4.collisions[tcx - dirToAmmo + tcy * map4.wid] & 1 != 0;
                if (!var20) {
                    tcx -= dirToAmmo;
                    txr = 0.5 + 0.4 * dirToAmmo;
                } else {
                    super.onOutOfAmmoTry();
                    return;
                }
            }
        }
        var map5: LevelMap = this.owner._level.map;
        var20 = tcx < 0 || tcx >= map5.wid || tcy + 1 < 0 || tcy + 1 >= map5.hei || map5.collisions[tcx + (tcy + 1) * map5.wid] & 1 != 0;
        if (!var20) {
            tcy++;
        }
        this.owner.cancelVelocities();
        var owner4: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        if (targetAmmo == null) {
            var188 = owner2.dir;
        } else {
            var188 = ((targetAmmo.cx + targetAmmo.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        var var202: Int = (var188 >= 0 ? 1 : -1);
        if (owner4.onDirChange != null && owner4.dir != var202) {
            owner4.onDirChange(var202);
        }
        owner4.dir = var202;
        var owner5: en.Hero = this.owner;
        var owner6: en.Hero = this.owner;
        this.owner._level.fx.entityTeleport((owner5.cx + owner5.xr) * 24.0, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5, (tcx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5, cast(this.itemInf.props.color, Int), false, true, true);
        this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_throwingspear_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var viewport2: Viewport = this.owner._level.viewport;
        var cd2: Pkg_libs_Cooldown = viewport2.cd;
        var var248: Float = Math.ffloor(0.5 * viewport2.cd.baseFps * 1000.0) / 1000.0;
        var var64: CdInst = cd2._getCdObject(226492416);
        if (var64 == null || !(var248 < var64.frames) || !false) {
            if (var248 <= 0.0) {
                if (var64 != null) {
                    cd2.cdList.remove(var64);
                    var64.frames = 0.0;
                    var64.cb = null;
                    cd2.fastCheck.remove(var64.k);
                }
            } else {
                cd2.fastCheck.set(226492416, true);
                if (var64 != null) {
                    var64.frames = var248;
                } else {
                    cd2.cdList.push(new CdInst(226492416, var248));
                }
            }
            if (null != null) {
                if (var248 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var268 = cd2._getCdObject(226492416);
                    if (var268 == null) {
                        throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                    }
                    var268.cb = null;
                }
            }
        }
        if (!this.owner.safeTpTo(tcx, tcy, txr, 1.0, true)) {
            return;
        }
        var map6: LevelMap = this.owner._level.map;
        if (!(tcx < 0 || tcx >= map6.wid || tcy + 1 < 0 || tcy + 1 >= map6.hei || map6.collisions[tcx + (tcy + 1) * map6.wid] & 1 != 0)) {
            this.owner.bump(this.owner.dir * 0.1, -0.2, null);
        }
        Boot.ME.slowMo(0.3, 0.5, null, null);
        targetAmmo.cancelVelocities();
        targetAmmo.startMagnet(this.owner);
        targetAmmo.unlock();
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var327: Float = Math.ffloor(0.2 * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1449132032);
        if (get2 == null || !(var327 < get2.frames) || !false) {
            if (var327 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var327;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1449132032, var327);
                    ownerCd.fastCheck.set(1449132032, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onExecute(): Bool {
        var var12: String;
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        super.consumeAmmo();
        var range: Float = (cast 11) * 0.66;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam144):
                    var12 = enumParam144;
                case Active(enumParam145):
                    var12 = enumParam145;
                case Talisman(enumParam146):
                    var12 = enumParam146;
                case BagItem(enumParam147):
                    var12 = enumParam147;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam148):
                    var12 = enumParam148;
                case PreciousLoot(enumParam149):
                    var12 = enumParam149;
                case Meta(enumParam150):
                    var12 = enumParam150;
                case Perk(enumParam151):
                    var12 = enumParam151;
                case Skin(enumParam152):
                    var12 = enumParam152;
                case Head(enumParam153):
                    var12 = enumParam153;
                case Aspect(enumParam154):
                    var12 = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    var12 = enumParam155;
            }
            item3._itemData = dataItem.byId.get(var12);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var b: en.bu.ThrowingSpearBullet = new en.bu.ThrowingSpearBullet(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.enableHeroFalling(0.35);
        var propsCount: Int = cast(super.get_curSkillInf().props.count, Int);
        b.pierceCount += propsCount;
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        b.tail = en.BulletTail.LineDots(cast(c, Int));
        var var84: Null<Float> = cast 2;
        if (var84 == null) {
            var84 = 1.0;
        }
        b.removeAllLights(true);
        var var90: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(var84, Float), 5.0 * var90, 0.35);
        b.onBulletHit = (__lam0: Entity, __lam1: tool.atk.AttackData) -> __anon_36285(__ClosureCtx_23214.Ctx(inf, b, this), __lam0, __lam1);
        if (this.cd.fastCheck.exists(1522532352)) {
            var bCd: tool.Cooldown = b.cd;
            var var109: Float = Math.ffloor(99999.0 * b.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = bCd.fastCheck.get(1512046592);
            if (get2 == null || !(var109 < get2.frames) || !false) {
                if (var109 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        bCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        bCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var109;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1512046592, var109);
                        bCd.fastCheck.set(1512046592, cdInst);
                        bCd.cdList.push(cdInst);
                    }
                }
            }
        }
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }

    public function resetAmmo(): Void {
        var var26: Bool;
        var var24: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var31: Bool;
        var var35: Int;
        var var95: Int;
        var targetAmmo: en.loot.Ammo = null;
        if (this.owner == null || this.owner._level == null) {
            return;
        }
        var ammoEntities: Array<en.loot.Ammo> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619);
        if (ammoEntities != null) {
            for (a in ammoEntities) {
                if (a.item == this.item) {
                    targetAmmo = a;
                }
            }
        }
        if (targetAmmo == null) {
            var bulletEntities: Array<en.Bullet> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428);
            if (bulletEntities != null) {
                for (b in bulletEntities) {
                    if (b.itemAmmoRef == this.item) {
                        b.destroy();
                    }
                }
            }
        } else {
            targetAmmo.destroy();
        }
        var item2: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var26 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam97):
                    var24 = enumParam97;
                case Active(enumParam98):
                    var24 = enumParam98;
                case Talisman(enumParam99):
                    var24 = enumParam99;
                case BagItem(enumParam100):
                    var24 = enumParam100;
                case __D_Passive:
                    var24 = null;
                case Consumable(enumParam101):
                    var24 = enumParam101;
                case PreciousLoot(enumParam102):
                    var24 = enumParam102;
                case Meta(enumParam103):
                    var24 = enumParam103;
                case Perk(enumParam104):
                    var24 = enumParam104;
                case Skin(enumParam105):
                    var24 = enumParam105;
                case Head(enumParam106):
                    var24 = enumParam106;
                case Aspect(enumParam107):
                    var24 = enumParam107;
                case BossRushStatueUnlock(enumParam108):
                    var24 = enumParam108;
            }
            var26 = var24 != null;
        }
        if (var26) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam109):
                        var24 = enumParam109;
                    case Active(enumParam110):
                        var24 = enumParam110;
                    case Talisman(enumParam111):
                        var24 = enumParam111;
                    case BagItem(enumParam112):
                        var24 = enumParam112;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam113):
                        var24 = enumParam113;
                    case PreciousLoot(enumParam114):
                        var24 = enumParam114;
                    case Meta(enumParam115):
                        var24 = enumParam115;
                    case Perk(enumParam116):
                        var24 = enumParam116;
                    case Skin(enumParam117):
                        var24 = enumParam117;
                    case Head(enumParam118):
                        var24 = enumParam118;
                    case Aspect(enumParam119):
                        var24 = enumParam119;
                    case BossRushStatueUnlock(enumParam120):
                        var24 = enumParam120;
                }
                item2._itemData = dataItem.byId.get(var24);
            }
            var31 = item2._itemData.commonProps.ammo != null;
        } else {
            var31 = false;
        }
        if (var31) {
            var maxAmmo2: Int = item2.getMaxAmmo();
            if (maxAmmo < 0) {
                var35 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    var35 = maxAmmo2;
                } else {
                    var35 = maxAmmo;
                }
            }
            var95 = var35;
        } else {
            var95 = maxAmmo;
        }
        item2.ammo = var95;
    }

    public static function __anon_36285(inf: __ClosureCtx_23214, b: Entity, this_: tool.atk.AttackData): Void {
        if (this_.isSuccess() && Std.is(b, en.Mob)) {
            (switch (inf) { case __ClosureCtx_23214.Ctx(_, __param, _): __param; }).touchedEnnemy = true;
            b.bump((switch (inf) { case __ClosureCtx_23214.Ctx(_, __param, _): __param; }).dir * cast((switch (inf) { case __ClosureCtx_23214.Ctx(_, _, __param): __param; }).get_curSkillInf().props.bump, Float), 0.0, null);
            b.setAffectS(17, 3.0);
            var propsDuration2: Float = cast((switch (inf) { case __ClosureCtx_23214.Ctx(__param, _, _): __param; }).props.duration2, Float);
            var var13: Float = Const.scaleHeroValueToTier((switch (inf) { case __ClosureCtx_23214.Ctx(__param, _, _): __param; }).props.power2, (switch (inf) { case __ClosureCtx_23214.Ctx(_, _, __param): __param; }).owner.getRelevantTierFor((switch (inf) { case __ClosureCtx_23214.Ctx(_, _, __param): __param; }).item));
            var13 *= 1.0 + (switch (inf) { case __ClosureCtx_23214.Ctx(_, _, __param): __param; }).item.getDamageBonus();
            b.setAffectS(104, propsDuration2, var13, null);
            b.setAffectS(8, cast((switch (inf) { case __ClosureCtx_23214.Ctx(_, _, __param): __param; }).get_curSkillInf().props.duration, Float) * b.getDiminishingFactor(53, 1, 3, null));
        }
    }
}
