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
            this.playChargeSfx(null, null, false, null, null);
        }
        this.bowChargeF = 0.0;
        this.fullChargeAnnounce = 0;
        var loop2: AnimManager = this.owner.spr.get_anim().play(this.getAnimId(), null, null).loop(null);
        var animSpeed: Float = cast(this.getAnimSpeed(), Float);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = animSpeed;
        }
        loop2.setPlayRatio(this.startAnimRatio);
        this.onBowChargeStart();
    };
            s.dynOnCharging = function(sr: Float) {
        this.onBowCharging(sr);
        var ar: Float = this.owner.spr.get_anim().getPlayRatio();
        if (this.owner.spr.groupName != this.getAnimId()) {
            this.owner.spr.get_anim().play(this.getAnimId(), null, null).loop(null);
            this.owner.spr.get_anim().setPlayRatio(ar);
        }
        var animSpeed: Float = cast(this.getAnimSpeed(), Float);
        var nbSoulCast: Int = this.getNbSoulCast();
        var propsPct: Float = cast(this.get_curSkillInf().props.pct, Float);
        var speed: Float = animSpeed * (1.0 + nbSoulCast * propsPct);
        var anim: AnimManager = this.owner.spr.get_anim();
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
        var var16: Bool;
        var var14: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var21: Bool;
        var var26: Int;
        var var25: Int;
        var cdInst: tool.Cooldown.CdInst;
        if ((pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo) && this.item.ammo >= this.item.getMaxAmmo()) {
            return;
        }
        var item2: tool.InventItem = this.item;
        var var51: Int = item2.ammo + 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var16 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam114):
                    var14 = enumParam114;
                case Active(enumParam115):
                    var14 = enumParam115;
                case Talisman(enumParam116):
                    var14 = enumParam116;
                case BagItem(enumParam117):
                    var14 = enumParam117;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam118):
                    var14 = enumParam118;
                case PreciousLoot(enumParam119):
                    var14 = enumParam119;
                case Meta(enumParam120):
                    var14 = enumParam120;
                case Perk(enumParam121):
                    var14 = enumParam121;
                case Skin(enumParam122):
                    var14 = enumParam122;
                case Head(enumParam123):
                    var14 = enumParam123;
                case Aspect(enumParam124):
                    var14 = enumParam124;
                case BossRushStatueUnlock(enumParam125):
                    var14 = enumParam125;
            }
            var16 = var14 != null;
        }
        if (var16) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam126):
                        var14 = enumParam126;
                    case Active(enumParam127):
                        var14 = enumParam127;
                    case Talisman(enumParam128):
                        var14 = enumParam128;
                    case BagItem(enumParam129):
                        var14 = enumParam129;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam130):
                        var14 = enumParam130;
                    case PreciousLoot(enumParam131):
                        var14 = enumParam131;
                    case Meta(enumParam132):
                        var14 = enumParam132;
                    case Perk(enumParam133):
                        var14 = enumParam133;
                    case Skin(enumParam134):
                        var14 = enumParam134;
                    case Head(enumParam135):
                        var14 = enumParam135;
                    case Aspect(enumParam136):
                        var14 = enumParam136;
                    case BossRushStatueUnlock(enumParam137):
                        var14 = enumParam137;
                }
                item2._itemData = dataItem.byId.get(var14);
            }
            var21 = item2._itemData.commonProps.ammo != null;
        } else {
            var21 = false;
        }
        if (var21) {
            var maxAmmo: Int = item2.getMaxAmmo();
            if (var51 < 0) {
                var26 = 0;
            } else {
                if (maxAmmo < var51) {
                    var26 = maxAmmo;
                } else {
                    var26 = var51;
                }
            }
            var25 = var26;
        } else {
            var25 = var51;
        }
        item2.ammo = var25;
        super.updateAmmoHud();
        var newSoul: en.SmallSoul = this.createSoulFrom(e);
        var newSoulCd: tool.Cooldown = newSoul.cd;
        var var96: Float = Math.ffloor(newSoul.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = newSoulCd.fastCheck.get(1438646272);
        if (get2 == null || !(var96 < get2.frames) || !false) {
            if (var96 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    newSoulCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    newSoulCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var96;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1438646272, var96);
                    newSoulCd.fastCheck.set(1438646272, cdInst);
                    newSoulCd.cdList.push(cdInst);
                }
            }
        }
        newSoul.bumpAwayFrom(this.owner, 3.0, null);
    }

    public function consumeSoul(): en.SmallSoul {
        var var16: Bool;
        var var14: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var21: Bool;
        var var26: Int;
        var var25: Int;
        if (this.item.ammo <= 0) {
            return null;
        }
        var item2: tool.InventItem = this.item;
        var var32: Int = item2.ammo - 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var16 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam73):
                    var14 = enumParam73;
                case Active(enumParam74):
                    var14 = enumParam74;
                case Talisman(enumParam75):
                    var14 = enumParam75;
                case BagItem(enumParam76):
                    var14 = enumParam76;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam77):
                    var14 = enumParam77;
                case PreciousLoot(enumParam78):
                    var14 = enumParam78;
                case Meta(enumParam79):
                    var14 = enumParam79;
                case Perk(enumParam80):
                    var14 = enumParam80;
                case Skin(enumParam81):
                    var14 = enumParam81;
                case Head(enumParam82):
                    var14 = enumParam82;
                case Aspect(enumParam83):
                    var14 = enumParam83;
                case BossRushStatueUnlock(enumParam84):
                    var14 = enumParam84;
            }
            var16 = var14 != null;
        }
        if (var16) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam85):
                        var14 = enumParam85;
                    case Active(enumParam86):
                        var14 = enumParam86;
                    case Talisman(enumParam87):
                        var14 = enumParam87;
                    case BagItem(enumParam88):
                        var14 = enumParam88;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam89):
                        var14 = enumParam89;
                    case PreciousLoot(enumParam90):
                        var14 = enumParam90;
                    case Meta(enumParam91):
                        var14 = enumParam91;
                    case Perk(enumParam92):
                        var14 = enumParam92;
                    case Skin(enumParam93):
                        var14 = enumParam93;
                    case Head(enumParam94):
                        var14 = enumParam94;
                    case Aspect(enumParam95):
                        var14 = enumParam95;
                    case BossRushStatueUnlock(enumParam96):
                        var14 = enumParam96;
                }
                item2._itemData = dataItem.byId.get(var14);
            }
            var21 = item2._itemData.commonProps.ammo != null;
        } else {
            var21 = false;
        }
        if (var21) {
            var maxAmmo: Int = item2.getMaxAmmo();
            if (var32 < 0) {
                var26 = 0;
            } else {
                if (maxAmmo < var32) {
                    var26 = maxAmmo;
                } else {
                    var26 = var32;
                }
            }
            var25 = var26;
        } else {
            var25 = var32;
        }
        item2.ammo = var25;
        super.updateAmmoHud();
        return this.souls.shift();
    }

    public override function interrupt(): Void {
        var var34: Float;
        var var38: Float;
        var var11: Bool;
        var var22: Bool;
        var kind2: tool.InventItemKind;
        var var20: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var28: Bool;
        var var82: Bool;
        var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 == 3) {
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            if (curSkill.chargeF <= 0.01) {
                var34 = 1.0;
            } else {
                var38 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                var34 = (var38 < 0.0 ? 0.0 : (var38 > 1.0 ? 1.0 : var38));
            }
            var11 = var34 >= 1.0;
        } else {
            var11 = false;
        }
        if (var11) {
            var item2: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var22 = false;
            } else {
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam88):
                        var20 = enumParam88;
                    case Active(enumParam89):
                        var20 = enumParam89;
                    case Talisman(enumParam90):
                        var20 = enumParam90;
                    case BagItem(enumParam91):
                        var20 = enumParam91;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam92):
                        var20 = enumParam92;
                    case PreciousLoot(enumParam93):
                        var20 = enumParam93;
                    case Meta(enumParam94):
                        var20 = enumParam94;
                    case Perk(enumParam95):
                        var20 = enumParam95;
                    case Skin(enumParam96):
                        var20 = enumParam96;
                    case Head(enumParam97):
                        var20 = enumParam97;
                    case Aspect(enumParam98):
                        var20 = enumParam98;
                    case BossRushStatueUnlock(enumParam99):
                        var20 = enumParam99;
                }
                var22 = var20 != null;
            }
            if (var22) {
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind3 = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam100):
                            var20 = enumParam100;
                        case Active(enumParam101):
                            var20 = enumParam101;
                        case Talisman(enumParam102):
                            var20 = enumParam102;
                        case BagItem(enumParam103):
                            var20 = enumParam103;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam104):
                            var20 = enumParam104;
                        case PreciousLoot(enumParam105):
                            var20 = enumParam105;
                        case Meta(enumParam106):
                            var20 = enumParam106;
                        case Perk(enumParam107):
                            var20 = enumParam107;
                        case Skin(enumParam108):
                            var20 = enumParam108;
                        case Head(enumParam109):
                            var20 = enumParam109;
                        case Aspect(enumParam110):
                            var20 = enumParam110;
                        case BossRushStatueUnlock(enumParam111):
                            var20 = enumParam111;
                    }
                    item2._itemData = dataItem.byId.get(var20);
                }
                var28 = item2._itemData.commonProps.ammo != null;
            } else {
                var28 = false;
            }
            var82 = !var28 || this.item.ammo > 0;
        } else {
            var82 = false;
        }
        if (var82) {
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
        var play2: AnimManager = this.owner.spr.get_anim().play(id, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(speed, Float);
        }
        play2.stopOnLastFrame();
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
        var var10: Int;
        if (!super.isCharging()) {
            return -1;
        }
        var singleChargeTime: Float = super.get_curSkillInf().charge / super.get_attackSpeed();
        var charge: Float = super.getBowElapsedChargeS() - singleChargeTime;
        if (charge < 0.0) {
            return -1;
        }
        var itemAmmo: Int = this.item.ammo;
        var var6: Float = charge / singleChargeTime;
        if (var6 >= 0.0) {
            var10 = Std.int(var6);
        } else {
            var var17: Int = Std.int(var6);
            var10 = (var6 == var17 ? var17 : var17 - 1);
        }
        return (itemAmmo < 1 + var10 ? itemAmmo : 1 + var10);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        var b: en.Bullet;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var30: Float;
        var var64: Float;
        var var68: Float;
        var var70: Int;
        var pf: Platform;
        var var78: Float;
        var n: Int = this.getNbSoulCast();
        var targets: Array<Entity> = ([] : Array<Entity>);
        for (i in 0...n) {
            b = this.shootSingleSoul(i, n, targets);
            curSkillInf = super.get_curSkillInf();
            props2 = curSkillInf.props;
            var30 = cast(curSkillInf.props.tick, Float) * i;
            b.bulletDelayF = (var30 <= 0.0 ? 0.0 : 60.0 * var30);
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
        }
        this.owner._level.viewport.shakeS(0.4, 0.8, 0.2 + cast(super.get_curSkillInf().props.tick, Float) * n);
        var owner2: en.Hero = this.owner;
        var var48: Float = 0.1 * -this.owner.dir * n;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var52: Int = (var48 > 0.0 ? 1 : -1);
            var var62: Float = 0.5 + (owner2.dx + owner2.bdx + (var48 < 0.0 ? -var48 : var48)) * 5.0;
            if (owner2.get_pf() == null) {
                var64 = 0.0;
            } else {
                var68 = owner2.cx + owner2.xr;
                if (var52 == -1) {
                    var70 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var70 = pf.left + pf.wid - 1 + 1;
                }
                var78 = var68 - var70;
                var64 = (var78 < 0.0 ? -var78 : var78);
            }
            if (var62 < var64) {
                owner2.bump(var48, 0.0, true);
            }
        }
        super.stopCritFeedback();
    }

    public function shootSingleSoul(index: Int, total: Int, targeted: Array<Entity>): en.Bullet {
        var var13: String;
        var cdInst: tool.Cooldown.CdInst;
        var e: Entity;
        var owner2: en.Hero;
        var var136: Float;
        var var141: Float;
        var ang: Float;
        var bulletSoul2: en.SmallSoul;
        var var182: Float;
        var var187: Float;
        var var50: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam414):
                    var13 = enumParam414;
                case Active(enumParam415):
                    var13 = enumParam415;
                case Talisman(enumParam416):
                    var13 = enumParam416;
                case BagItem(enumParam417):
                    var13 = enumParam417;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam418):
                    var13 = enumParam418;
                case PreciousLoot(enumParam419):
                    var13 = enumParam419;
                case Meta(enumParam420):
                    var13 = enumParam420;
                case Perk(enumParam421):
                    var13 = enumParam421;
                case Skin(enumParam422):
                    var13 = enumParam422;
                case Head(enumParam423):
                    var13 = enumParam423;
                case Aspect(enumParam424):
                    var13 = enumParam424;
                case BossRushStatueUnlock(enumParam425):
                    var13 = enumParam425;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var range: Float = (cast 11) * cast(inf.props.range, Float);
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.8);
        this.bulletSoul = this.consumeSoul();
        var bulletSoulCd: tool.Cooldown = this.bulletSoul.cd;
        var var91: Float = Math.ffloor(0.5 * this.bulletSoul.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = bulletSoulCd.fastCheck.get(1442840576);
        if (get2 == null || !(var91 < get2.frames) || !false) {
            if (var91 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    bulletSoulCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    bulletSoulCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var91;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1442840576, var91);
                    bulletSoulCd.fastCheck.set(1442840576, cdInst);
                    bulletSoulCd.cdList.push(cdInst);
                }
            }
        }
        var owner3: en.Hero = this.owner;
        var th: tool.TargetHelper = owner3._team.get_targetHelper().init(owner3);
        th.filterOnlyInFront();
        th.filterUntargetables();
        th.filterByDistance(range + 3.0, null, null);
        th.filterBySight(null, false, null);
        th.removeBreakables();
        th.closestTo(th.owner, range, 1.0);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        var e: Entity = null;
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
                owner2 = this.owner;
                var136 = e.cx + e.xr;
                var141 = e.hei * 0.25;
                ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.random() * var141 * (Std.random(2) * 2 - 1) - ((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5), var136 * 24.0 - (owner2.cx + owner2.xr) * 24.0);
            } else {
                bulletSoul2 = this.bulletSoul;
                var182 = e.cx + e.xr;
                var187 = e.hei * 0.25;
                ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.random() * var187 * (Std.random(2) * 2 - 1) - ((bulletSoul2.cy + bulletSoul2.yr) * 24.0 - bulletSoul2.hei * 0.5), var182 * 24.0 - (bulletSoul2.cx + bulletSoul2.xr) * 24.0);
            }
        } else {
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
        }
        if (e == null && this.owner.cd.fastCheck.exists(1444937728)) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            ang = Math.atan2(Std.int(this.recentPos.y / 24.0) - (bulletSoul3.cy + bulletSoul3.yr), Std.int(this.recentPos.x / 24.0) - (bulletSoul3.cx + bulletSoul3.xr)) + (0.03 + Math.random() * 0.07) * (Std.random(2) * 2 - 1);
        }
        if (e != null) {
            var owner4: en.Hero = this.owner;
            var50 = owner4.life > 0 && !owner4.destroyed;
        } else {
            var50 = false;
        }
        if (var50) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var287: Float = Math.ffloor(0.5 * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1444937728);
            if (get3 == null || !(var287 < get3.frames) || !false) {
                if (var287 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var287;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1444937728, var287);
                        ownerCd.fastCheck.set(1444937728, cdInst2);
                        ownerCd.cdList.push(cdInst2);
                    }
                }
            }
            var recentPos2: tool.FPoint = this.recentPos;
            recentPos2.x = (e.cx + e.xr) * 24.0;
            recentPos2.y = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam426):
                    var13 = enumParam426;
                case Active(enumParam427):
                    var13 = enumParam427;
                case Talisman(enumParam428):
                    var13 = enumParam428;
                case BagItem(enumParam429):
                    var13 = enumParam429;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam430):
                    var13 = enumParam430;
                case PreciousLoot(enumParam431):
                    var13 = enumParam431;
                case Meta(enumParam432):
                    var13 = enumParam432;
                case Perk(enumParam433):
                    var13 = enumParam433;
                case Skin(enumParam434):
                    var13 = enumParam434;
                case Head(enumParam435):
                    var13 = enumParam435;
                case Aspect(enumParam436):
                    var13 = enumParam436;
                case BossRushStatueUnlock(enumParam437):
                    var13 = enumParam437;
            }
            item4._itemData = dataItem2.byId.get(var13);
        }
        inf = item4._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, total >= cast(this.itemInf.props.count, Int));
        var b: en.bu.LanternSoulBullet = new en.bu.LanternSoulBullet(this.owner, atk, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int), this.bulletSoul);
        b.init();
        b.ignoreWalls = true;
        b.shootFromWeapon(this, false);
        b.maxDist = range * 24.0;
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var365: Null<Float> = cast 2;
        if (var365 == null) {
            var365 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var365, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var propsScale: Null<Float> = super.get_curSkillInf().props.scale;
        b.sprScaleX = b.sprScaleY = cast(propsScale, Float);
        this.owner._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
        return b;
    }

    public override function get_shootX(): Float {
        var var8: Bool;
        if (this.bulletSoul != null) {
            var bulletSoul2: en.SmallSoul = this.bulletSoul;
            var8 = bulletSoul2.life > 0 && !bulletSoul2.destroyed;
        } else {
            var8 = false;
        }
        if (var8) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            return (bulletSoul3.cx + bulletSoul3.xr) * 24.0;
        }
        return super.get_shootX();
    }

    public override function get_shootY(): Float {
        var var8: Bool;
        if (this.bulletSoul != null) {
            var bulletSoul2: en.SmallSoul = this.bulletSoul;
            var8 = bulletSoul2.life > 0 && !bulletSoul2.destroyed;
        } else {
            var8 = false;
        }
        if (var8) {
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
        var var23: Float = owner2.cx + owner2.xr;
        var var9: Float = Math.sin(angle);
        var9 *= dist;
        var owner3: en.Hero = this.owner;
        return new h2d.col.Point(var23 * 24.0 + var9, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 + Math.cos(angle) * dist);
    }

    public function getNormalTargetSpot(index: Int): h2d.col.Point {
        var var2: Float;
        var var36: Float;
        if (pr.Game.ME == null) {
            var2 = 0.0;
        } else {
            var2 = pr.Game.ME.ftime;
        }
        var nucleusAng: Float = Math.cos(var2 * 0.006 * Math.PI);
        var tick: Float = Math.PI * 2.0 / this.souls.length;
        var currentAng: Float = nucleusAng + tick * index;
        if (pr.Game.ME == null) {
            var36 = 0.0;
        } else {
            var36 = pr.Game.ME.ftime;
        }
        var bobRatio: Float = Math.sin(var36 * 0.006 * Math.PI * 2.0 * 1.5 + Math.PI * (index / this.souls.length));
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
        var var2: Array<en.SmallSoul> = ([] : Array<en.SmallSoul>);
        for (var9 in this.souls) {
            if (var9.life > 0 && !var9.destroyed) {
                var2.push(var9);
            }
        }
        if (var2.length != this.item.ammo) {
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
        var charged: Bool;
        var newSpot: h2d.col.Point;
        var var92: en.SmallSoul;
        var var97: Bool;
        var cd2: tool.Cooldown;
        var var128: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var153: en.SmallSoul;
        var cd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var212: en.SmallSoul;
        var var227: en.SmallSoul;
        var newSpotX: Float;
        var var234: en.SmallSoul;
        var newSpotY: Float;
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
            this.owner._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound) : hxd.res.Sound), this.owner, 1.0, 1.0, "soulLoad");
        }
        if (super.isCharging() && this.lastNbSoulCast < nbSoulCast) {
            this.owner._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_lantern_soul_charge.wav", hxd.res.Sound) : hxd.res.Sound), this.owner, 1.0, 1.0, "soulLoad");
        }
        var soulsLength: Int = this.souls.length;
        for (i in 0...soulsLength) {
            charged = i < nbSoulCast;
            newSpot = this.getTargetSpot(i);
            if (this.souls[i] != null) {
                var92 = this.souls[i];
                var97 = !(var92.life > 0 && !var92.destroyed);
            } else {
                var97 = true;
            }
            if (var97) {
                continue;
            }
            if (charged) {
                this.souls[i].charged = true;
                this.souls[i].overrideColor(16739840, null);
                cd2 = this.souls[i].cd;
                var128 = Math.ffloor(99999.0 * this.souls[i].cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1438646272);
                if (get2 == null || !(var128 < get2.frames) || !false) {
                    if (var128 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var128;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1438646272, var128);
                            cd2.fastCheck.set(1438646272, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.souls[i].followFactor = 3.0;
                var153 = this.souls[i];
                var153.sprScaleX = var153.sprScaleY = 1.0;
                this.souls[i].angTrail = (this.owner.dir == 1 ? 0.0 : 3.14);
            } else {
                if (!this.souls[i].cd.fastCheck.exists(1442840576)) {
                    this.souls[i].charged = false;
                    this.souls[i].overrideColor(5583871, null);
                    cd3 = this.souls[i].cd;
                    get3 = cd3.fastCheck.get(1438646272);
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                    this.souls[i].followFactor = 1.0;
                    var212 = this.souls[i];
                    var212.sprScaleX = var212.sprScaleY = 0.4;
                    this.souls[i].angTrail = Math.PI * 0.5;
                }
            }
            var227 = this.souls[i];
            newSpotX = newSpot.x;
            var227.targetX = newSpot.x;
            var234 = this.souls[i];
            newSpotY = newSpot.y;
            var234.targetY = newSpot.y;
        }
        this.lastNbSoulCast = nbSoulCast;
    }
}
