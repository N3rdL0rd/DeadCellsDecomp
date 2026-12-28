// This file has been completely decompiled.
package tool.weap;

enum __ClosureCtx_23193 {
    Ctx(arg0: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, arg1: Array<Dynamic>, arg2: tool.weap.ThrowingAxeWeapon);
}

class ThrowingAxeWeapon extends tool.Cooldown.Weapon {
    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - cast(this.itemInf.props.height, Float);
    }

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
        var hitDone = false;
        s.dynOnChargeStart = function(): Void { hitDone = false; };
        s.dynOnCharging = function(__lam0: Float): Void {
            if (!hitDone) {
                if (cast(chainInf.props.threshold, Float) < __lam0) {
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var e: tool.Team.TeamIterator;
                    if (owner2._team == null) {
                        e = null;
                    } else {
                        var var21: tool.Team;
                        var21 = owner2._team;
                        e = var21.opponentsIterator.reset(var21);
                    }
                    while (e.hasNext()) {
                        var e1: Entity;
                        e1 = e.next();
                        if (this.canHit(e1, null)) {
                            this.hitFromWeapon(e1);
                        }
                    }
                    hitDone = true;
                }
            }
        };
    }

    public override function updateAmmoHud(): Void {
        super.updateAmmoHud();
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.chargeStarFree((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, 0.3, 9742526);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner.tryToPlayAtkSound();
        super.consumeAmmo();
        var axe: en.ThrowingAxeEntity = new en.ThrowingAxeEntity(this.owner, this, cast(this.itemInf.props.ang, Float));
        axe.init();
        if (this.item.hasAffix("DoubleBullets")) {
            (new en.ThrowingAxeEntity(this.owner, this, cast(this.itemInf.props.ang, Float) + 0.2)).init();
        }
        return false;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public static function __anon_36282(chainInf: __ClosureCtx_23193, hitDone: Float): Void {
        var var6: Bool = (switch (chainInf) { case __ClosureCtx_23193.Ctx(_, __param, _): __param; })[0];
        if (!var6) {
            var propsThreshold: Float = cast((switch (chainInf) { case __ClosureCtx_23193.Ctx(__param, _, _): __param; }).props.threshold, Float);
            if (propsThreshold < hitDone) {
                var owner2: en.Hero;
                owner2 = (switch (chainInf) { case __ClosureCtx_23193.Ctx(_, _, __param): __param; }).owner;
                var e: tool.Team.TeamIterator;
                if (owner2._team == null) {
                    e = null;
                } else {
                    var var21: tool.Team;
                    var21 = owner2._team;
                    e = var21.opponentsIterator.reset(var21);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    if ((switch (chainInf) { case __ClosureCtx_23193.Ctx(_, _, __param): __param; }).canHit(e1, null)) {
                        (switch (chainInf) { case __ClosureCtx_23193.Ctx(_, _, __param): __param; }).hitFromWeapon(e1);
                    }
                }
                var var28: Array<Dynamic>;
                var28 = (switch (chainInf) { case __ClosureCtx_23193.Ctx(_, __param, _): __param; });
                var28[0] = true;
            }
        }
    }
}
