// This file has been completely decompiled.
package tool.weap;

import en.bu.MedusaHeadBullet;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;
class MedusaHead extends tool.Cooldown.Weapon {
    public var spawnedBullet: MedusaHeadBullet;

    public function new(owner: en.Hero, i: tool.InventItem) {
        var var11: String = "";
        super(owner, i);
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam29):
                    var11 = enumParam29;
                case Active(enumParam30):
                    var11 = enumParam30;
                case Talisman(enumParam31):
                    var11 = enumParam31;
                case BagItem(enumParam32):
                    var11 = enumParam32;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam33):
                    var11 = enumParam33;
                case PreciousLoot(enumParam34):
                    var11 = enumParam34;
                case Meta(enumParam35):
                    var11 = enumParam35;
                case Perk(enumParam36):
                    var11 = enumParam36;
                case Skin(enumParam37):
                    var11 = enumParam37;
                case Head(enumParam38):
                    var11 = enumParam38;
                case Aspect(enumParam39):
                    var11 = enumParam39;
                case BossRushStatueUnlock(enumParam40):
                    var11 = enumParam40;
            }
            item2._itemData = dataItem.byId.get(var11);
        }
        this.itemInf = item2._itemData;
    }

    public override function get_cycle(): Int {
        return 0;
    }

    public override function get_shootX(): Float {
        var var10: LevelMap;
        var owner2: en.Hero = this.owner;
        var curX: Float = (owner2.cx + owner2.xr) * 24.0 + cast(this.itemInf.props.offsetX, Float) * this.owner.dir;
        var owner4: en.Hero = this.owner;
        if (owner4._level == null) {
            var10 = null;
        } else {
            var10 = owner4._level.map;
        }
        var var31: Int = Std.int(curX * 0.041666666666666664);
        var var13: Int = Std.int(this.get_shootY() * 0.041666666666666664);
        if (var31 < 0 || var31 >= var10.wid || var13 < 0 || var13 >= var10.hei || var10.collisions[var31 + var13 * var10.wid] & 1 != 0) {
            var owner3: en.Hero = this.owner;
            curX = (owner3.cx + owner3.xr) * 24.0;
        }
        return curX;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 + cast(this.itemInf.props.offsetY, Float);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnAttackAnim(s, cinf);
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.45);
    }

    public override function onExecute(): Bool {
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        var atkRoll: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atkRoll.onHit = (this_, b) -> {
        if (!atkRoll.isSuccess()) {
            return;
        }
        b.bump(this_.dir * cast(this.get_curSkillInf().props.bump, Float), 0.0, null);
        b.setAffectS(46, cast(this.get_curSkillInf().props.duration, Float), 0.0, null);
        this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/weapon/purpleDLC_MedusaHead_Petrification.wav", hxd.res.Sound) : hxd.res.Sound), (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, null, null, null);
        return;
    };
        var aoeSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = this.wInfos.strikeChain[1];
        var atkAoe: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, aoeSkillInf);
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.65);
        this.owner.tryToPlayAtkSound();
        super.consumeAmmo();
        var medusaHeadBullet: MedusaHeadBullet = new MedusaHeadBullet(this, atkRoll, atkAoe);
        medusaHeadBullet.init();
        this.spawnedBullet = medusaHeadBullet;
        this.spawnedBullet.initOrigin(this.get_shootX(), this.get_shootY());
        var setFrame2: AnimManager = this.owner.spr.get_anim().play("AtkBowlingEnd", null, null).setFrame(super.get_curSkillInf().hitFrame);
        var animSpd2: Float = cast(super.get_curSkillInf().animSpd, Float);
        if (!setFrame2.destroyed && setFrame2.stack.length > 0) {
            setFrame2.stack[setFrame2.stack.length - 1].speed = animSpd2;
        }
        var cd2: tool.Cooldown = this.cd;
        var var69: Float = Math.ffloor(cast(aoeSkillInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1340080128);
        if (get2 == null || var69 >= get2.frames || !false) {
            if (var69 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var69;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1340080128, var69);
                    cd2.fastCheck.set(1340080128, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return false;
    }

    public override function onOutOfAmmoTry(): Void {
        if (this.spawnedBullet == null) {
            this.reset();
            super.prepare(this.owner.weaponsManager.getWeaponAttackSpeed(this));
            return;
        }
        if (!this.cd.fastCheck.exists(1340080128)) {
            this.spawnedBullet.forceTrigger();
        }
    }

    public function reset(): Void {
        this.item.refillAmmo();
        this.spawnedBullet = null;
    }
}
