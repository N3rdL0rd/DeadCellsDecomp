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
        var inf: Rows.StrikeRow = this.wInfos.strikeChain[0];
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
            s.dynOnCharging = (this_) -> {
        var enumParam: String;
        var flag: Bool;
        var flag2: Bool;
        var dynamicCharge: Int = this.get_curSkillInf().dynamicCharge;
        var this2: Float = (dynamicCharge == 3 ? this.getBowElapsedChargeS() / cast(this.get_curSkillInf().props.fullCharge, Float) : this_);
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
        if (inf.dynamicCharge == 1 || inf.dynamicCharge == 2) {
            if (this_ >= 1.0 && !this.owner.cd._hasSetF(1277165568, this.autoFireTickS * this.owner.cd.baseFps, false)) {
                    var item: tool.InventItem = this.item;
                    var flag3: Bool = !(pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) && ({
                    var kind: tool.InventItemKind = item.kind;
                    switch (kind) {
                            case Weapon(enumParam206):
                                enumParam = enumParam206;
                            case Active(enumParam207):
                                enumParam = enumParam207;
                            case Talisman(enumParam208):
                                enumParam = enumParam208;
                            case BagItem(enumParam209):
                                enumParam = enumParam209;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam210):
                                enumParam = enumParam210;
                            case PreciousLoot(enumParam211):
                                enumParam = enumParam211;
                            case Meta(enumParam212):
                                enumParam = enumParam212;
                            case Perk(enumParam213):
                                enumParam = enumParam213;
                            case Skin(enumParam214):
                                enumParam = enumParam214;
                            case Head(enumParam215):
                                enumParam = enumParam215;
                            case Aspect(enumParam216):
                                enumParam = enumParam216;
                            case BossRushStatueUnlock(enumParam217):
                                enumParam = enumParam217;
                        }
                    enumParam != null;
                });
                    if (flag3) {
                        if (item._itemData == null) {
                            var item2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind2: tool.InventItemKind = item.kind;
                            switch (kind2) {
                                case Weapon(enumParam218):
                                    enumParam = enumParam218;
                                case Active(enumParam219):
                                    enumParam = enumParam219;
                                case Talisman(enumParam220):
                                    enumParam = enumParam220;
                                case BagItem(enumParam221):
                                    enumParam = enumParam221;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam222):
                                    enumParam = enumParam222;
                                case PreciousLoot(enumParam223):
                                    enumParam = enumParam223;
                                case Meta(enumParam224):
                                    enumParam = enumParam224;
                                case Perk(enumParam225):
                                    enumParam = enumParam225;
                                case Skin(enumParam226):
                                    enumParam = enumParam226;
                                case Head(enumParam227):
                                    enumParam = enumParam227;
                                case Aspect(enumParam228):
                                    enumParam = enumParam228;
                                case BossRushStatueUnlock(enumParam229):
                                    enumParam = enumParam229;
                            }
                            item._itemData = item2.byId.get(enumParam);
                        }
                        flag = item._itemData.commonProps.ammo != null;
                    } else {
                        flag = false;
                    }
                    flag2 = !flag || this.item.ammo > 0;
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

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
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
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge != 3) {
            return 0.0;
        }
        return this.getBowElapsedChargeS() / cast(super.get_curSkillInf().props.fullCharge, Float);
    }

    public function isFullCharge(): Bool {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge != 3) {
            return true;
        }
        return this.getBowElapsedChargeS() >= cast(super.get_curSkillInf().props.fullCharge, Float);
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
                    case Weapon(enumParam113):
                        enumParam = enumParam113;
                    case Active(enumParam114):
                        enumParam = enumParam114;
                    case Talisman(enumParam115):
                        enumParam = enumParam115;
                    case BagItem(enumParam116):
                        enumParam = enumParam116;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam117):
                        enumParam = enumParam117;
                    case PreciousLoot(enumParam118):
                        enumParam = enumParam118;
                    case Meta(enumParam119):
                        enumParam = enumParam119;
                    case Perk(enumParam120):
                        enumParam = enumParam120;
                    case Skin(enumParam121):
                        enumParam = enumParam121;
                    case Head(enumParam122):
                        enumParam = enumParam122;
                    case Aspect(enumParam123):
                        enumParam = enumParam123;
                    case BossRushStatueUnlock(enumParam124):
                        enumParam = enumParam124;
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
                        case Weapon(enumParam125):
                            enumParam = enumParam125;
                        case Active(enumParam126):
                            enumParam = enumParam126;
                        case Talisman(enumParam127):
                            enumParam = enumParam127;
                        case BagItem(enumParam128):
                            enumParam = enumParam128;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam129):
                            enumParam = enumParam129;
                        case PreciousLoot(enumParam130):
                            enumParam = enumParam130;
                        case Meta(enumParam131):
                            enumParam = enumParam131;
                        case Perk(enumParam132):
                            enumParam = enumParam132;
                        case Skin(enumParam133):
                            enumParam = enumParam133;
                        case Head(enumParam134):
                            enumParam = enumParam134;
                        case Aspect(enumParam135):
                            enumParam = enumParam135;
                        case BossRushStatueUnlock(enumParam136):
                            enumParam = enumParam136;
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
            this.dynamicChargeExecute();
        }
        super.interrupt();
        if (this.owner.cd.fastCheck.exists(1279262720) && this.owner.spr.groupName != this.getAnimId()) {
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
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag) {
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
                var value: Float;
                value = (cx3 + owner3.xr) * 24.0 + 12.0 * this.owner.dir;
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
                area.setAbsolutePos(value, value2 * 24.0 - owner2.hei * 0.5);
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
            ownerCd._setF(1279262720, super.get_curSkillInf().lockCtrlAfter * ownerCd2.baseFps, false);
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
            var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge;
            if (dynamicCharge == 3 && this.fullChargeAnnounce == 0 && this.isFullCharge()) {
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
