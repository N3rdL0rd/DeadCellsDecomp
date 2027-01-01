// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import tool.Weapon;
import en.Active;

class BaseBow extends tool.Weapon {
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
        var inf: Data.Weapon_strikeChain = this.wInfos.strikeChain[0];
        this.startAnimRatio = 0.0;
        this.autoFireTickS = 0.1;
        this.initAnimIds();
        for (s in this.skills) {
            s.dynOnChargeStart = function() {
        if (!this.disableSounds) {
            this.playChargeSfx(null, null, (null : Null<Float>), null);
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
            s.dynOnCharging = (sr) -> {
        var hasAmmo: Bool;
        var flag2: Bool;
        var dynamicCharge: Int = this.get_curSkillInf().dynamicCharge.toInt();
        var this2: Float = (dynamicCharge == 3 ? this.getBowElapsedChargeS() / cast(this.get_curSkillInf().props.fullCharge, Float) : sr);
        this.onBowCharging(this2);
        if (this.item.hasTag("IsCrossbow")) {
            if (this.owner.spr.groupName != this.getAnimId()) {
                var play2: AnimManager = this.owner.spr.get_anim().play(this.getAnimId(), null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.0;
                }
                play2.setPlayRatio(0.0);
            }
        } else {
            var ar: Float = this.owner.spr.get_anim().getPlayRatio();
            if (this.owner.spr.groupName != this.getAnimId()) {
                var play3: AnimManager = this.owner.spr.get_anim().play(this.getAnimId(), null, null);
                var animSpeed: Float = cast(this.getAnimSpeed(), Float);
                if (!play3.destroyed && play3.stack.length > 0) {
                    play3.stack[play3.stack.length - 1].speed = animSpeed;
                }
                play3.stopOnLastFrame();
                this.owner.spr.get_anim().setPlayRatio(ar);
            }
        }
        if (inf.dynamicCharge == Data.Weapon_strikeChain_dynamicCharge.Holded || inf.dynamicCharge == Data.Weapon_strikeChain_dynamicCharge.OnceThenHolded) {
            if (sr >= 1.0 && !this.owner.cd.hasSetF("bowAutoFire", this.autoFireTickS * this.owner.cd.baseFps, false)) {
                    var item: tool.InventItem = this.item;
                    var flag3: Bool = !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) && ({
                    item.getKindId() != null;
                });
                    if (flag3) {
                        hasAmmo = item.getItemData().commonProps.ammo != null;
                    } else {
                        hasAmmo = false;
                    }
                    flag2 = !hasAmmo || this.item.ammo > 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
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

    public override function dynOnAttackAnim(cinf2: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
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
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge.toInt();
        if (dynamicCharge != 3) {
            return 0.0;
        }
        return this.getBowElapsedChargeS() / cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public function isFullCharge(): Bool {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge.toInt();
        if (dynamicCharge != 3) {
            return true;
        }
        return this.getBowElapsedChargeS() >= cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public override function interrupt(): Void {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge.toInt();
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
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                flag3 = item.getKindId() != null;
            }
            var hasAmmo: Bool;
            if (flag3) {
                hasAmmo = item.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            flag2 = !hasAmmo || this.item.ammo > 0;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.dynamicChargeExecute();
        }
        super.interrupt();
        if (this.owner.cd.has("bowMaintain") && this.owner.spr.groupName != this.getAnimId()) {
            var sprLib: SpriteLib = this.owner.spr.lib;
            var animId: String = this.getAnimId();
            var currentGroup: LibGroup;
            if (animId == null) {
                currentGroup = sprLib.currentGroup;
            } else {
                currentGroup = sprLib.groups.get(animId);
            }
            var anim: Array<Int> = currentGroup.anim;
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
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24 : 45);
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
        this.consumeAmmo();
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var n: Null<Int> = 5;
        var infosFlagsProps: Data.Level_flagsProps = this.owner._level.map.infos.flagsProps;
        var hasFlag: Bool;
        if (null != null) {
            hasFlag = infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                hasFlag = infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    hasFlag = infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0;
                    } else {
                        hasFlag = null == null || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (!entity.isBreakableByHero() && this.owner._team == this.owner._level.teamHero) {
                    continue;
                }
                var area: tool.Area;
                area = new tool.Area(48.0, null);
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner2: en.Hero;
                owner2 = this.owner;
                var cx2: Int;
                cx2 = owner3.cx;
                var cx3: Float;
                cx3 = owner3.cx;
                var xr2: Float;
                xr2 = owner3.xr;
                var x: Float;
                x = (cx3 + owner3.xr) * 24.0 + 12.0 * this.owner.dir;
                var cy2: Int;
                cy2 = owner2.cy;
                var cy3: Float;
                cy3 = owner2.cy;
                var yr2: Float;
                yr2 = owner2.yr;
                var value2: Float;
                value2 = cy3 + owner2.yr;
                var hei: Float;
                hei = owner2.hei;
                area.setAbsolutePos(x, value2 * 24.0 - owner2.hei * 0.5);
                if (super.canHit(entity, area)) {
                    var a: tool.atk.AttackData;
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
        super.onExecute();
        if (super.get_curSkillInf().lockCtrlAfter > 0.0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd.setF("bowMaintain", super.get_curSkillInf().lockCtrlAfter * ownerCd2.baseFps, false);
        }
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null);
        }
        this.playShootAnim();
        this.shoot(null);
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.isCharging()) {
            this.bowChargeF += 1.0;
            var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge.toInt();
            if (dynamicCharge == 3 && this.fullChargeAnnounce == 0 && this.isFullCharge()) {
                this.fullChargeAnnounce = 1;
                this.owner._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), 0.25, 33023);
            }
        }
        if (super.isCharging() && super.get_curSkillInf().dynamicCharge == Data.Weapon_strikeChain_dynamicCharge.ShortOrFull && this.isFullCharge()) {
            this.requireRelease = true;
            this.interrupt();
        }
    }
}
