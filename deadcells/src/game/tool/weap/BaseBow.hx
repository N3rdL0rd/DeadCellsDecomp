// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Cooldown.Weapon;
import en.Active;
class BaseBow extends tool.Cooldown.Weapon {
    public var chargeAnims: Array<String>;
    public var shootAnims: Array<String>;
    public var autoFireTickS: Float;
    public var startAnimRatio: Float;
    public var bowChargeF: Float;
    public var fullChargeAnnounce: Int;
    public var overlapAnimSpeed: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.overlapAnimSpeed = 2.0;
        this.fullChargeAnnounce = 0;
        super(o, i);
        this.customSoundManagement = true;
        var inf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = this.wInfos.strikeChain[0];
        this.startAnimRatio = 0.0;
        this.autoFireTickS = 0.1;
        this.initAnimIds();
        for (s in this.skills) {
            s.dynOnChargeStart = function() {
        if (!this.disableSounds) {
            this.playChargeSfx(null, null, false, null, null);
        }
        this.bowChargeF = 0.0;
        this.fullChargeAnnounce = 0;
        if (this.item.hasTag("IsCrossbow")) {
            var play2: AnimManager = this.owner.spr.get_anim().play(this.getAnimId(), null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 0.0;
            }
            play2.setPlayRatio(0.0);
        } else {
            var play3: AnimManager = this.owner.spr.get_anim().play(this.getAnimId(), null, null);
            var animSpeed: Float = cast(this.getAnimSpeed(), Float);
            if (!play3.destroyed && play3.stack.length > 0) {
                play3.stack[play3.stack.length - 1].speed = animSpeed;
            }
            play3.setPlayRatio(this.startAnimRatio).stopOnLastFrame();
        }
        this.onBowChargeStart();
    };
            s.dynOnCharging = (this_) -> {
        var var55: Float;
        var var16: String;
        var play2: AnimManager;
        var play3: AnimManager;
        var animSpeed: Float;
        var var29: tool.Cooldown;
        var var130: Float;
        var var32: Bool;
        var var135: Float;
        var var34: tool.Cooldown.CdInst;
        var var35: tool.Cooldown.CdInst;
        var var153: Bool;
        var var156: tool.InventItem;
        var var178: Bool;
        var var41: tool.InventItemKind;
        var var45: cdb.Types.IndexId<Dynamic, Dynamic>;
        var var179: tool.InventItemKind;
        var var48: Bool;
        var var201: Bool;
        var dynamicCharge2: Int = this.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 == 3) {
            var55 = this.getBowElapsedChargeS() / cast(this.get_curSkillInf().props.fullCharge, Float);
        } else {
            var55 = this_;
        }
        this.onBowCharging(var55);
        if (this.item.hasTag("IsCrossbow")) {
            var sprGroupName: String = this.owner.spr.groupName;
            var16 = this.getAnimId();
            if (sprGroupName != var16) {
                play2 = this.owner.spr.get_anim().play(this.getAnimId(), null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.0;
                }
                play2.setPlayRatio(0.0);
            }
        } else {
            var ar: Float = this.owner.spr.get_anim().getPlayRatio();
            var sprGroupName2: String = this.owner.spr.groupName;
            var16 = this.getAnimId();
            if (sprGroupName2 != var16) {
                play3 = this.owner.spr.get_anim().play(this.getAnimId(), null, null);
                animSpeed = cast(this.getAnimSpeed(), Float);
                if (!play3.destroyed && play3.stack.length > 0) {
                    play3.stack[play3.stack.length - 1].speed = animSpeed;
                }
                play3.stopOnLastFrame();
                this.owner.spr.get_anim().setPlayRatio(ar);
            }
        }
        var dynamicCharge3: Int = inf.dynamicCharge;
        if (dynamicCharge3 != 1) {
            var dynamicCharge4: Int = inf.dynamicCharge;
            if (dynamicCharge4 == 2) {
                if (this_ >= 1.0) {
                    var29 = this.owner.cd;
                    var130 = this.autoFireTickS * this.owner.cd.baseFps;
                    if (var29.fastCheck.exists(1277165568)) {
                        var32 = true;
                    } else {
                        var135 = Math.ffloor(var130 * 1000.0) / 1000.0;
                        var34 = var29.fastCheck.get(1277165568);
                        if (var34 == null || !(var135 < var34.frames) || !false) {
                            if (var135 <= 0.0 && var34 != null) {
                                if (var34 != null) {
                                    var29.cdList.remove(var34);
                                    var34.frames = 0.0;
                                    var29.fastCheck.remove(var34.k);
                                }
                            } else {
                                if (var34 != null) {
                                    var34.frames = var135;
                                } else {
                                    var35 = new tool.Cooldown.CdInst(1277165568, var135);
                                    var29.fastCheck.set(1277165568, var35);
                                    var29.cdList.push(var35);
                                }
                            }
                        }
                        var32 = false;
                    }
                    var153 = !var32;
                } else {
                    var153 = false;
                }
                if (var153) {
                    var156 = this.item;
                    if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                        var178 = false;
                    } else {
                        var41 = var156.kind;
                        switch (var41) {
                            case Weapon(enumParam206):
                                var16 = enumParam206;
                            case Active(enumParam207):
                                var16 = enumParam207;
                            case Talisman(enumParam208):
                                var16 = enumParam208;
                            case BagItem(enumParam209):
                                var16 = enumParam209;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam210):
                                var16 = enumParam210;
                            case PreciousLoot(enumParam211):
                                var16 = enumParam211;
                            case Meta(enumParam212):
                                var16 = enumParam212;
                            case Perk(enumParam213):
                                var16 = enumParam213;
                            case Skin(enumParam214):
                                var16 = enumParam214;
                            case Head(enumParam215):
                                var16 = enumParam215;
                            case Aspect(enumParam216):
                                var16 = enumParam216;
                            case BossRushStatueUnlock(enumParam217):
                                var16 = enumParam217;
                        }
                        var178 = var16 != null;
                    }
                    if (var178) {
                        if (var156._itemData == null) {
                            var45 = Data.item;
                            var179 = var156.kind;
                            switch (var179) {
                                case Weapon(enumParam218):
                                    var16 = enumParam218;
                                case Active(enumParam219):
                                    var16 = enumParam219;
                                case Talisman(enumParam220):
                                    var16 = enumParam220;
                                case BagItem(enumParam221):
                                    var16 = enumParam221;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam222):
                                    var16 = enumParam222;
                                case PreciousLoot(enumParam223):
                                    var16 = enumParam223;
                                case Meta(enumParam224):
                                    var16 = enumParam224;
                                case Perk(enumParam225):
                                    var16 = enumParam225;
                                case Skin(enumParam226):
                                    var16 = enumParam226;
                                case Head(enumParam227):
                                    var16 = enumParam227;
                                case Aspect(enumParam228):
                                    var16 = enumParam228;
                                case BossRushStatueUnlock(enumParam229):
                                    var16 = enumParam229;
                            }
                            var156._itemData = var45.byId.get(var16);
                        }
                        var48 = var156._itemData.commonProps.ammo != null;
                    } else {
                        var48 = false;
                    }
                    var201 = !var48 || this.item.ammo > 0;
                } else {
                    var201 = false;
                }
                if (var201) {
                    this.dynamicChargeExecute();
                }
            }
        } else {
            if (this_ >= 1.0) {
                var29 = this.owner.cd;
                var130 = this.autoFireTickS * this.owner.cd.baseFps;
                if (var29.fastCheck.exists(1277165568)) {
                    var32 = true;
                } else {
                    var135 = Math.ffloor(var130 * 1000.0) / 1000.0;
                    var34 = var29.fastCheck.get(1277165568);
                    if (var34 == null || !(var135 < var34.frames) || !false) {
                        if (var135 <= 0.0 && var34 != null) {
                            if (var34 != null) {
                                var29.cdList.remove(var34);
                                var34.frames = 0.0;
                                var29.fastCheck.remove(var34.k);
                            }
                        } else {
                            if (var34 != null) {
                                var34.frames = var135;
                            } else {
                                var35 = new tool.Cooldown.CdInst(1277165568, var135);
                                var29.fastCheck.set(1277165568, var35);
                                var29.cdList.push(var35);
                            }
                        }
                    }
                    var32 = false;
                }
                var153 = !var32;
            } else {
                var153 = false;
            }
            if (var153) {
                var156 = this.item;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    var178 = false;
                } else {
                    var41 = var156.kind;
                    switch (var41) {
                        case Weapon(enumParam230):
                            var16 = enumParam230;
                        case Active(enumParam231):
                            var16 = enumParam231;
                        case Talisman(enumParam232):
                            var16 = enumParam232;
                        case BagItem(enumParam233):
                            var16 = enumParam233;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam234):
                            var16 = enumParam234;
                        case PreciousLoot(enumParam235):
                            var16 = enumParam235;
                        case Meta(enumParam236):
                            var16 = enumParam236;
                        case Perk(enumParam237):
                            var16 = enumParam237;
                        case Skin(enumParam238):
                            var16 = enumParam238;
                        case Head(enumParam239):
                            var16 = enumParam239;
                        case Aspect(enumParam240):
                            var16 = enumParam240;
                        case BossRushStatueUnlock(enumParam241):
                            var16 = enumParam241;
                    }
                    var178 = var16 != null;
                }
                if (var178) {
                    if (var156._itemData == null) {
                        var45 = Data.item;
                        var179 = var156.kind;
                        switch (var179) {
                            case Weapon(enumParam242):
                                var16 = enumParam242;
                            case Active(enumParam243):
                                var16 = enumParam243;
                            case Talisman(enumParam244):
                                var16 = enumParam244;
                            case BagItem(enumParam245):
                                var16 = enumParam245;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam246):
                                var16 = enumParam246;
                            case PreciousLoot(enumParam247):
                                var16 = enumParam247;
                            case Meta(enumParam248):
                                var16 = enumParam248;
                            case Perk(enumParam249):
                                var16 = enumParam249;
                            case Skin(enumParam250):
                                var16 = enumParam250;
                            case Head(enumParam251):
                                var16 = enumParam251;
                            case Aspect(enumParam252):
                                var16 = enumParam252;
                            case BossRushStatueUnlock(enumParam253):
                                var16 = enumParam253;
                        }
                        var156._itemData = var45.byId.get(var16);
                    }
                    var48 = var156._itemData.commonProps.ammo != null;
                } else {
                    var48 = false;
                }
                var201 = !var48 || this.item.ammo > 0;
            } else {
                var201 = false;
            }
            if (var201) {
                this.dynamicChargeExecute();
            }
        }
        return;
    };
        }
    }

    public function initAnimIds(): Void {
        var baseId: String;
        if (this.item.hasTag("IsCrossbow")) {
            if (this.wInfos.strikeChain[0].animId != null) {
                baseId = this.wInfos.strikeChain[0].animId;
            } else {
                baseId = "crossbow";
            }
            this.chargeAnims = [baseId + "Shoot", baseId + "CrouchShoot"];
            this.shootAnims = [baseId + "Shoot", baseId + "CrouchShoot"];
        } else {
            if (this.wInfos.strikeChain[0].animId != null) {
                baseId = this.wInfos.strikeChain[0].animId;
            } else {
                baseId = "startBow";
            }
            this.chargeAnims = [baseId, baseId + "Crouch"];
            this.shootAnims = [baseId + "Shoot", baseId + "CrouchShoot"];
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
    }

    public override function isPlayingAttackAnim(): Bool {
        return this.owner.spr.groupName == this.getAnimId() || this.owner.spr.groupName == this.getShootAnimId();
    }

    public function getAnimSpeed(): Null<Float> {
        if (super.get_curSkillInf().animSpd == null) {
            return 1.75;
        }
        return super.get_curSkillInf().animSpd;
    }

    public function onBowChargeStart(): Void {
    }

    public function onBowCharging(r: Float): Void {
    }

    public function getBowElapsedChargeS(): Float {
        return this.bowChargeF / 30.0;
    }

    public function getFullChargeRatio(): Float {
        var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 != 3) {
            return 0.0;
        }
        return this.getBowElapsedChargeS() / cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public function isFullCharge(): Bool {
        var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 != 3) {
            return true;
        }
        return this.getBowElapsedChargeS() >= cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public override function interrupt(): Void {
        var var44: Float;
        var var48: Float;
        var var11: Bool;
        var var22: Bool;
        var kind2: tool.InventItemKind;
        var var20: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var28: Bool;
        var var92: Bool;
        var var39: LibGroup;
        var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 == 3) {
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            if (curSkill.chargeF <= 0.01) {
                var44 = 1.0;
            } else {
                var48 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                var44 = (var48 < 0.0 ? 0.0 : (var48 > 1.0 ? 1.0 : var48));
            }
            var11 = var44 >= 1.0;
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
                    case Weapon(enumParam113):
                        var20 = enumParam113;
                    case Active(enumParam114):
                        var20 = enumParam114;
                    case Talisman(enumParam115):
                        var20 = enumParam115;
                    case BagItem(enumParam116):
                        var20 = enumParam116;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam117):
                        var20 = enumParam117;
                    case PreciousLoot(enumParam118):
                        var20 = enumParam118;
                    case Meta(enumParam119):
                        var20 = enumParam119;
                    case Perk(enumParam120):
                        var20 = enumParam120;
                    case Skin(enumParam121):
                        var20 = enumParam121;
                    case Head(enumParam122):
                        var20 = enumParam122;
                    case Aspect(enumParam123):
                        var20 = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        var20 = enumParam124;
                }
                var22 = var20 != null;
            }
            if (var22) {
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind3 = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam125):
                            var20 = enumParam125;
                        case Active(enumParam126):
                            var20 = enumParam126;
                        case Talisman(enumParam127):
                            var20 = enumParam127;
                        case BagItem(enumParam128):
                            var20 = enumParam128;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam129):
                            var20 = enumParam129;
                        case PreciousLoot(enumParam130):
                            var20 = enumParam130;
                        case Meta(enumParam131):
                            var20 = enumParam131;
                        case Perk(enumParam132):
                            var20 = enumParam132;
                        case Skin(enumParam133):
                            var20 = enumParam133;
                        case Head(enumParam134):
                            var20 = enumParam134;
                        case Aspect(enumParam135):
                            var20 = enumParam135;
                        case BossRushStatueUnlock(enumParam136):
                            var20 = enumParam136;
                    }
                    item2._itemData = dataItem.byId.get(var20);
                }
                var28 = item2._itemData.commonProps.ammo != null;
            } else {
                var28 = false;
            }
            var92 = !var28 || this.item.ammo > 0;
        } else {
            var92 = false;
        }
        if (var92) {
            this.dynamicChargeExecute();
        }
        super.interrupt();
        if (this.owner.cd.fastCheck.exists(1279262720) && this.owner.spr.groupName != this.getAnimId()) {
            var sprLib: SpriteLib = this.owner.spr.lib;
            var animId: String = this.getAnimId();
            if (animId == null) {
                var39 = sprLib.currentGroup;
            } else {
                var39 = sprLib.groups.get(animId);
            }
            var anim: Array<Int> = var39.anim;
            this.owner.spr.get_anim().play(this.getAnimId(), null, null).setPlayRatio(1.0).stopOnLastFrame();
        }
    }

    public function getAnimId(): String {
        if (this.owner.affects[0].length > 0) {
            return this.chargeAnims[1];
        }
        return this.chargeAnims[0];
    }

    public function getShootAnimId(): String {
        if (this.owner.affects[0].length > 0) {
            return this.shootAnims[1];
        }
        return this.shootAnims[0];
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24 : 45);
    }

    public function playShootAnim(): Void {
        if (this.item.hasTag("IsCrossbow")) {
            this.owner.spr.get_anim().stopWithStateAnims();
            this.owner.spr.get_anim().playOverlap(this.getShootAnimId(), super.get_curSkillInf().animSpd);
        } else {
            this.owner.spr.get_anim().playOverlap(this.getShootAnimId(), this.overlapAnimSpeed);
        }
        this.owner.pushScarf(1.5);
    }

    public function shoot(bulletsOut: Array<en.Bullet>): Void {
        var var46: Bool;
        var area: tool.Area;
        var owner3: en.Hero;
        var owner2: en.Hero;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var91: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var95: Float;
        var hei2: Float;
        var a: tool.atk.AttackData;
        this.consumeAmmo();
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var var13: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        if (null != null) {
            var46 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var46 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var13 != null) {
                    var46 = infosFlagsProps.gameplayFlags & 1 << cast(var13, Int) != 0;
                } else {
                    if (null != null) {
                        var46 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var46 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var46) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (!entity.isBreakableByHero() && this.owner._team == this.owner._level.teamHero) {
                    continue;
                }
                area = new tool.Area(48.0, null);
                owner3 = this.owner;
                owner2 = this.owner;
                cx2 = owner3.cx;
                cx3 = owner3.cx;
                xr2 = owner3.xr;
                var91 = (cx3 + owner3.xr) * 24.0 + 12.0 * this.owner.dir;
                cy2 = owner2.cy;
                cy3 = owner2.cy;
                yr2 = owner2.yr;
                var95 = cy3 + owner2.yr;
                hei2 = owner2.hei;
                area.setAbsolutePos(var91, var95 * 24.0 - owner2.hei * 0.5);
                if (super.canHit(entity, area)) {
                    a = tool.atk.AttackUtils.createFromHero(this.owner, 10, this.owner.getRelevantTierFor(this.item));
                    tool.atk.AttackUtils.hit(a, entity);
                }
            }
        }
    }

    public function dynamicChargeExecute(): Void {
        this.owner.lockControlFromSkill(super.get_curSkillInf().lockCtrlAfter);
        this.onExecute();
    }

    public override function onExecute(): Bool {
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        var lockCtrlAfter2: Float = super.get_curSkillInf().lockCtrlAfter;
        if (lockCtrlAfter2 > 0.0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var29: Float = Math.ffloor(super.get_curSkillInf().lockCtrlAfter * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1279262720);
            if (get2 == null || !(var29 < get2.frames) || !false) {
                if (var29 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1279262720, var29);
                        ownerCd.fastCheck.set(1279262720, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null, false, null, null);
        }
        this.playShootAnim();
        this.shoot(null);
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.isCharging()) {
            this.bowChargeF += 1.0;
            var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
            if (dynamicCharge2 == 3 && this.fullChargeAnnounce == 0 && this.isFullCharge()) {
                this.fullChargeAnnounce = 1;
                this.owner._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), 0.25, 33023);
            }
        }
        if (super.isCharging() && super.get_curSkillInf().dynamicCharge == 3 && this.isFullCharge()) {
            this.requireRelease = true;
            this.interrupt();
        }
    }
}
