// This file has been completely decompiled.
package tool.weap;

import level.Platform;
class OilSword extends tool.Cooldown.Weapon {
    public var wasHot: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var var18: Null<Int>;
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null, false, null, null);
        }
        if (cinf.fxId != null) {
            var fx2: Fx = this.owner._level.fx;
            var owner2: en.Hero = this.owner;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var castSpeed: Float = super.get_curSkill().getCastSpeed();
            if (this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151))) {
                var18 = super.get_curSkillInf().props.color;
            } else {
                var18 = null;
            }
            fx2.playWeaponAnim(owner2, curSkillInf, castSpeed, null, var18, null);
        }
    }

    public override function onExecute(): Bool {
        var var49: Float;
        var var53: Float;
        var var55: Int;
        var pf: Platform;
        var var62: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var36: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var39: Int = (var36 > 0.0 ? 1 : -1);
            var var47: Float = 0.5 + (owner2.dx + owner2.bdx + (var36 < 0.0 ? -var36 : var36)) * 5.0;
            if (owner2.get_pf() == null) {
                var49 = 0.0;
            } else {
                var53 = owner2.cx + owner2.xr;
                if (var39 == -1) {
                    var55 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var62 = var53 - var55;
                var49 = (var62 < 0.0 ? -var62 : var62);
            }
            if (var47 < var49) {
                owner2.bump(var36, 0.0, true);
            }
        }
        this.owner._level.addAreaAffectS(this.owner.cx + this.owner.dir * 3, this.owner.cy, 5.0, 94, cast(super.get_curSkillInf().props.duration, Float), 0.0, null);
        this.owner.addTickAreaAffectInFront(94, null, cast(super.get_curSkillInf().props.duration, Float), 0.0);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var90: tool.Team = owner3._team;
            e = var90.opponentsIterator.reset(var90);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var ownerCd: tool.Cooldown;
        var var88: Int;
        var var98: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151)));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            e.setAffectS(94, cast(super.get_curSkillInf().props.duration, Float), cast 0, null);
        }
        if (atk.isSuccess()) {
            if (this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151))) {
                this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/weapon/hit_fire.wav", hxd.res.Sound) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, null, null, null);
            }
            if (e.affects[88].length > 0) {
                ownerCd = this.owner.cd;
                var88 = 1329594368 | (this.item.permanentId & 2097151);
                var98 = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(var88);
                if (get2 == null || !(var98 < get2.frames) || !false) {
                    if (var98 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var98;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var88, var98);
                            ownerCd.fastCheck.set(var88, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                super.setCritFeedback(this.itemInf.props.duration);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.wasHot && !this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151))) {
            this.owner.onBuffEnds();
        }
        this.wasHot = this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151));
    }

    public override function setWeaponGlow(): Void {
        if (this.owner.cd.fastCheck.exists(1329594368 | (this.item.permanentId & 2097151))) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: cast(this.itemInf.props.color, Int) });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
