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
        var viewport2: Viewport = this.owner._level.viewport;
        var var59: Int;
        if (super.get_cycle() == 3) {
            var59 = -this.owner.dir;
        } else {
            var59 = this.owner.dir;
        }
        var var8: Null<Float>;
        if (super.get_cycle() == 2) {
            var8 = cast 1;
        } else {
            var8 = 0.5;
        }
        viewport2.bumpDir(var59, var8);
        var rx: Int = 96;
        var ry: Int = 72;
        var cycle: Int = super.get_cycle();
        var ang1: Float;
        var b: en.bu.Card;
        var var1010: Float;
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
                    var startingAng: Float;
                    startingAng = var92 + Math.PI;
                    var1010 = startingAng;
                } else {
                    var1010 = var92;
                }
                var stepAng: Float = cast(super.get_curSkillInf().props.range, Float) / cast(super.get_curSkillInf().props.count, Int);
                var propsCount: Null<Int> = super.get_curSkillInf().props.count;
                for (i in 0...cast(propsCount, Int)) {
                    ang = var1010 + i * stepAng;
                    b = this.createCardBullet(ang);
                    var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf = super.get_curSkillInf();
                    var glowColor2: Null<Int>;
                    glowColor2 = curSkillInf.glowColor;
                    var glowColor4: Int;
                    glowColor4 = cast(curSkillInf.glowColor, Int);
                    var var116: Null<Float>;
                    var116 = cast 2;
                    if (var116 == null) {
                        var116 = 1.0;
                    }
                    b.removeAllLights(true);
                    b.createLight(glowColor4, 1.2 * cast(var116, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                    var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf2 = super.get_curSkillInf();
                    var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props2 = curSkillInf2.props;
                    b.hitLightIntensity = 1.0 / cast(curSkillInf2.props.count, Int);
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
                    var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    inf = item3._itemData;
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var cy2: Int;
                    cy2 = owner3.cy;
                    var cy3: Float;
                    cy3 = owner3.cy;
                    var yr2: Float;
                    yr2 = owner3.yr;
                    var var166: Float;
                    var166 = (cy3 + owner3.yr) * 24.0;
                    var hei2: Float;
                    hei2 = owner3.hei;
                    var var181: Float;
                    var181 = var166 - owner3.hei * 0.5 - ((ammo.cy + ammo.yr) * 24.0 - ammo.hei * 0.5);
                    var cx2: Int;
                    cx2 = owner2.cx;
                    var cx3: Float;
                    cx3 = owner2.cx;
                    var xr2: Float;
                    xr2 = owner2.xr;
                    ang = Math.atan2(var181, (cx3 + owner2.xr) * 24.0 - (ammo.cx + ammo.xr) * 24.0);
                    b = new en.bu.Card(this.owner, atk, ang, 1.2 + Math.random() * 0.10000000000000009, true);
                    b.init();
                    var var206: Float;
                    var206 = (ammo.cx + ammo.xr) * 24.0;
                    var var208: Float;
                    var208 = Math.cos(ang);
                    var var220: Float;
                    var220 = (ammo.cy + ammo.yr) * 24.0 - ammo.hei * 0.5;
                    var var222: Float;
                    var222 = Math.sin(ang);
                    b.initOrigin(var206 + 12.0 * var208, var220 + 12.0 * var222);
                    b.maxDist = (cast 11) * 1.25 * 24.0;
                    b.enableHeroFalling(null);
                    var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf3 = super.get_curSkillInf();
                    var glowColor5: Null<Int>;
                    glowColor5 = curSkillInf3.glowColor;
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
                    var curSkillInf4: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf4 = super.get_curSkillInf();
                    var glowColor7: Null<Int>;
                    glowColor7 = curSkillInf4.glowColor;
                    var glowColor8: Int;
                    glowColor8 = cast(curSkillInf4.glowColor, Int);
                    var var53: en.BulletTail;
                    var53 = en.BulletTail.Line(glowColor8, 0.7, null);
                    b.tail = var53;
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var shootX: Float;
                    shootX = this.get_shootX();
                    var shootY: Float;
                    shootY = this.get_shootY();
                    var tailColor: Int;
                    tailColor = b.getTailColor();
                    fx2.shoot(shootX, shootY, ang, tailColor);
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
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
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
