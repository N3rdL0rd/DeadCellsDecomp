// This file has been completely decompiled.
package tool.weap.bow;

import level.Platform;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_23431;
class MultiCrossBowOffHand extends tool.weap.dual.OffHandRanged {
    public var minCYhit: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.minCYhit = 0;
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onBowChargeStart(): Void {
        super.onBowChargeStart();
        if (super.getMainWeapon() == null || super.getMainWeapon().item.ammo <= 0 && (pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo)) {
            super.interrupt();
        }
        this.minCYhit = this.owner.cy - 3;
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 10, this.get_shootY(), 20.0, r, 14768158, null);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        var pivot2: SpritePivot;
        var var186: LibGroup;
        var var190: LibGroup;
        var var63: FrameData;
        var var295: Int;
        var var305: Float;
        var var307: Float;
        var var311: Float;
        var var314: Int;
        var pf: Platform;
        var var323: Float;
        var n: Null<Int> = super.get_curSkillInf().props.count;
        var i: Int = 0;
        var minAng: Float = cast(this.itemInf.props.ang, Float) - cast(this.itemInf.props.range, Float) / 2.0;
        var maxAng: Float = cast(this.itemInf.props.ang, Float) + cast(this.itemInf.props.range, Float) / 2.0;
        var diffAngMax: Float = (maxAng - minAng) / cast(n, Int);
        var diffAngMin: Float = diffAngMax * 0.75;
        var var18: hl.NativeArray<Null<Float>> = new hl.NativeArray<Null<Float>>(1);
        var18[0] = this.itemInf.props.duration;
        var rootDuration: Array<Null<Float>> = cast hl.types.ArrayObj.alloc(var18);
        var shouldRoot: Bool = cast(rootDuration[0], Float) > 0.0;
        var baseSpeed: Null<Float> = this.itemInf.props.speed;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.onHit = (__lam0: Entity, __lam1: Entity) -> __anon_36345(__ClosureCtx_23431.Ctx(rootDuration, shouldRoot, atk, this), __lam0, __lam1);
        while (i < cast(n, Int)) {
            if (!super.consumeAmmo()) {
                break;
            }
            var var111: Float = cast(baseSpeed, Float);
            var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = this.itemInf.props;
            var buff2: Null<Float> = itemInfProps.buff;
            var buff3: Float = cast(itemInfProps.buff, Float);
            var var30: Float = i;
            var speed: Float = var111 + buff3 * var30;
            var var118: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var30 = this.owner.dir;
            var var122: Float = i * (diffAngMin + Math.random() * (diffAngMax - diffAngMin));
            var30 *= minAng + var122;
            var a: Float = var118 - var30;
            var var123: Null<Float> = speed;
            if (var123 == null) {
                var123 = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this.owner, atk, a, var123, "smallArrow");
            b.init();
            b.enableDefaultGravity(speed);
            var var130: Float = i * (1.0 + Math.random());
            b.shootFromWeapon(this, 3.0 - var130);
            var mainWeapon: tool.Cooldown.Weapon = super.getMainWeapon();
            var item3: tool.InventItem = mainWeapon.item;
            b.itemAmmoRef = mainWeapon.item;
            b.maxDist = (cast 11) * 10.0 * 24.0;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var fxProps2: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; } = curSkillInf.fxProps;
            var fxPropsFxInnerColor: Int = cast(curSkillInf.fxProps.fxInnerColor, Int);
            var var45: en.BulletTail = en.BulletTail.Line(fxPropsFxInnerColor, 0.1 + Math.random() * 0.30000000000000004, null);
            b.tail = var45;
            var bSpr: HSprite = b.spr;
            var lib2: SpriteLib = bSpr.lib;
            if (0 < 0 || !lib2.groups.exists("smallBolt") || (lib2.groups.get("smallBolt") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "smallBolt";
            }
            var var56: ((Int) -> Int) = (Std.random == null ? Std.random : Std.random);
            var groups2: haxe.ds.StringMap<LibGroup> = lib2.groups;
            var get2: Dynamic = lib2.groups.get("smallBolt");
            var var157: LibGroup = get2;
            var frames2: Array<FrameData> = cast var157.frames;
            var var160: Int = var56(var157.frames.length);
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = null;
                if (bSpr.allocated) {
                    bSpr.lib.addChild(bSpr);
                }
                if (bSpr.pivot.isUndefined) {
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (bSpr.groupName != "smallBolt") {
                bSpr.groupName = "smallBolt";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                var lib4: SpriteLib = bSpr.lib;
                var groupName2: String = bSpr.groupName;
                if (groupName2 == null) {
                    var186 = lib4.currentGroup;
                } else {
                    var186 = lib4.groups.get(groupName2);
                }
                bSpr.group = var186;
                var lib3: SpriteLib = bSpr.lib;
                var groupName3: String = bSpr.groupName;
                if (groupName3 == null) {
                    var190 = lib3.currentGroup;
                } else {
                    var190 = lib3.groups.get(groupName3);
                }
                if (var190 == null) {
                    var63 = null;
                } else {
                    var63 = var190.frames[var160];
                }
                bSpr.frameData = var63;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}($var160)';
                }
                if (bSpr.rawTile == null) {
                    bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
                } else {
                    bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
                }
                if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                    bSpr.onPageChange();
                }
                bSpr.lastPage = bSpr.frameData.page;
                bSpr.setFrame(var160);
            } else {
                bSpr.setEmptyTexture();
            }
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor2: Null<Int> = curSkillInf2.glowColor;
            var glowColor3: Int = cast(curSkillInf2.glowColor, Int);
            var var233: Null<Float> = cast 1;
            if (var233 == null) {
                var233 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(glowColor3, 1.2 * cast(var233, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
            this.owner.onInvisibilityBreakingAction();
            var fx2: Fx = this.owner._level.fx;
            var shootX: Float = super.get_shootX();
            var shootY: Float = this.get_shootY();
            var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var fxProps3: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; } = curSkillInf3.fxProps;
            fx2.shoot(shootX, shootY, a, cast(curSkillInf3.fxProps.fxOuterColor, Int));
            i++;
        }
        if (i > 0) {
            if (!this.disableSounds) {
                super.playReleaseSfx(null, null, false, null, null);
            }
            super.executeAffixes();
            this.affixesDone = false;
            this.owner._level.viewport.bumpDir(-this.owner.dir, 0.4 + i * 0.1);
            FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
            var owner2: en.Hero = this.owner;
            var var290: Float = -this.owner.dir * 0.3;
            if (owner2.life > 0 && !owner2.destroyed) {
                var295 = (var290 > 0.0 ? 1 : -1);
                var305 = 0.5 + (owner2.dx + owner2.bdx + (var290 < 0.0 ? -var290 : var290)) * 5.0;
                if (owner2.get_pf() == null) {
                    var307 = 0.0;
                } else {
                    var311 = owner2.cx + owner2.xr;
                    if (var295 == -1) {
                        var314 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var314 = pf.left + pf.wid - 1 + 1;
                    }
                    var323 = var311 - var314;
                    var307 = (var323 < 0.0 ? -var323 : var323);
                }
                if (var305 < var307) {
                    owner2.bump(var290, 0.0, true);
                }
            }
        }
    }

    public static function __anon_36345(rootDuration: __ClosureCtx_23431, shouldRoot: Entity, atk: Entity): Void {
        var var22: Bool;
        var var56: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if ((switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, __param, _, _): __param; }) && (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, __param, _): __param; }).isSuccess() && Std.is(atk, en.Mob) && atk.life > 0) {
            var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast (switch (rootDuration) { case __ClosureCtx_23431.Ctx(__param, _, _, _): __param; }) : hl.types.ArrayObj<Dynamic>).array);
            var var12: Float = cast(array2[0], Float);
            var diminishingFactor: Float = atk.getDiminishingFactor(32, 2, 5, null);
            array2[0] = var12 * diminishingFactor;
            var var50: Float = cast((switch (rootDuration) { case __ClosureCtx_23431.Ctx(__param, _, _, _): __param; })[0], Float);
            atk.setAffectS(15, var50);
            var trueRootDuration: Float = atk.getHighestAffectDurationS(15);
            var atkCd: tool.Cooldown = atk.cd;
            var cdBaseFps: Float = atk.cd.baseFps;
            if (atkCd.fastCheck.exists(1524629504)) {
                var22 = true;
            } else {
                var56 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = atkCd.fastCheck.get(1524629504);
                if (get2 == null || !(var56 < get2.frames) || !false) {
                    if (var56 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            atkCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            atkCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var56;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1524629504, var56);
                            atkCd.fastCheck.set(1524629504, cdInst);
                            atkCd.cdList.push(cdInst);
                        }
                    }
                }
                var22 = false;
            }
            if (!var22) {
                (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).owner._level.fx.groundRoot((atk.cx + atk.xr) * 24.0, (atk.cy + atk.yr) * 24.0 - atk.hei * 0.5, 5211568, trueRootDuration);
            }
            var dpsValue: Float = Const.scaleHeroValueToTier((switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).itemInf.props.dps, (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).owner.getRelevantTierFor((switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).item)) * (1.0 + (switch (rootDuration) { case __ClosureCtx_23431.Ctx(_, _, _, __param): __param; }).item.getDamageBonus());
            atk.setAffectS(102, trueRootDuration, dpsValue, null);
            atk.dx *= 0.5;
            atk.dy *= 0.5;
        }
    }
}
