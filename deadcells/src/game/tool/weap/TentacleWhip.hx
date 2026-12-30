// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.DefLighted;
import shader.DirLighted;
import shader.NormalMap;

enum __ClosureCtx_23173 {
    Ctx(arg0: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, arg1: tool.weap.TentacleWhip);
}

enum __ClosureCtx_23181 {
    Ctx(arg0: NormalMap, arg1: tool.weap.TentacleWhip);
}

class TentacleWhip extends tool.Cooldown.Weapon {
    public var hookX: Null<Float>;
    public var spr: HSprite;
    public var cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
    public var chain: tool.HookChain;
    public var lastGrapX: Float;
    public var sprLevel: pr.Level;
    public var lastX: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.lastX = 0.0;
        this.lastGrapX = -1.0;
        this.hookX = null;
        super(o, i);
        var get2: SpriteLib = Assets.lib.get("atlas/TentacleWhip.atlas");
        var var11: Int = Const.DP_ROOM_FRONT_HERO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        this.initSprite(get2, null, 0.5, 0.5, var11, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/TentacleWhip0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprLevel = this.owner._level;
        this.spr.set_visible(false);
    }

    public override function prepare(attackSpeed: Float): Void {
        if (super.get_cycle() != 2 && (this.owner.cd.fastCheck.exists(1241513984 | (this.item.permanentId & 2097151)) || this.owner.cd.fastCheck.exists(1455423488 | (this.item.permanentId & 2097151)))) {
            super.set_cycle(2);
            this.stopPull();
        }
        super.prepare(attackSpeed);
    }

    public override function isReady(): Bool {
        var castingTentacle: Bool = this.skills[0].chargeF > 0.0 || this.chain != null;
        return (super.isReady() ? !castingTentacle : false);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        } else {
            this.cinf = cinf;
            this.spr.set_visible(true);
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = this.owner.dir;
            this.owner.spr.get_anim().pauseCurrentAnim();
            var spr3: HSprite = this.spr;
            var owner2: en.Hero = this.owner;
            var var59: Float = (owner2.cx + owner2.xr) * 24.0 + cast(cinf.fxProps.fxOffset[0], Float) * this.owner.dir;
            var owner3: en.Hero = this.owner;
            var var76: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 + cast(cinf.fxProps.fxOffset[1], Float);
            spr3.posChanged = true;
            spr3.x = var59;
            spr3.posChanged = true;
            spr3.y = var76;
            var play2: AnimManager = this.spr.get_anim().play("TentacleOut", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                var var32: AnimInstance;
                var32 = play2.stack[play2.stack.length - 1];
                var propsSpeed: Null<Float>;
                propsSpeed = cinf.props.speed;
                var32.speed = cast(propsSpeed, Float);
            }
        }
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        this.spr.set_visible(false);
        if (this.chain != null) {
            this.chain.destroyed = true;
        }
        this.chain = null;
    }

    public function launchTentacle(cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        this.chain = new tool.HookChain(this.owner, "hookChain", "kunai", cast(cinf.props.range, Float) * 24.0, () -> pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068));
        this.chain.item = this.item;
        this.chain.visible = false;
        this.chain.audible = false;
        this.chain.hookRadius = 7.0;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.addTag(7);
        a.addTag(14);
        var var80: LevelMap;
        this.chain.onUpdateCb = function() {
        var e: tool.Team.TeamIterator;
        var cdInst: tool.Cooldown.CdInst;
        var var18: Bool;
        var var21: Bool;
        var var29: Bool;
        if (this.chain == null) {
            this.lastGrapX = -1.0;
            return;
        }
        var arg0Owner: en.Hero = this.owner;
        if (arg0Owner._team == null) {
            e = null;
        } else {
            var var33: tool.Team = arg0Owner._team;
            e = var33.opponentsIterator.reset(var33);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if ((!Std.is(e1, en.Mob) && e1.canBeHitBy(this.owner) && this.owner.isOpponent(e1)) && (e1.affects[3].length <= 0)) {
                var cdInst: Float = e1.cx - this.owner.cx;
                var18 = (cdInst < 0.0 ? -cdInst : cdInst) < 15.0;
            } else {
                var18 = false;
            }
            if (var18) {
                var var53: Float = e1.cy - this.owner.cy;
                var21 = (var53 < 0.0 ? -var53 : var53) < 5.0;
            } else {
                var21 = false;
            }
            if (var21) {
                var arg0Chain: tool.HookChain = this.chain;
                var var65: Float = arg0Chain.owner.get_shootX() + arg0Chain.dir * arg0Chain.maxChainLength * arg0Chain.ratio;
                var shootY: Float = this.chain.owner.get_shootY();
                var var72: Float = (e1.cx + e1.xr) * 24.0;
                var var80: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                if (!(Math.sqrt((var72 - var65) * (var72 - var65) + (var80 - shootY) * (var80 - shootY)) <= e1.radius + this.chain.hookRadius)) {
                    var arg0Chain2: tool.HookChain = this.chain;
                    var var107: Float = (e1.cx + e1.xr) * 24.0 - (arg0Chain2.owner.get_shootX() + arg0Chain2.dir * arg0Chain2.maxChainLength * arg0Chain2.ratio);
                    var var115: Float = (e1.cx + e1.xr) * 24.0 - this.lastGrapX;
                    var29 = (var107 > 0.0 ? 1 : (var107 < 0.0 ? -1 : 0)) != (var115 > 0.0 ? 1 : (var115 < 0.0 ? -1 : 0)) && this.chain.owner.get_shootY() >= (e1.cy + e1.yr) * 24.0 - e1.hei && this.chain.owner.get_shootY() <= (e1.cy + e1.yr) * 24.0;
                } else {
                    var29 = true;
                }
            } else {
                var29 = false;
            }
            if (var29) {
                tool.atk.AttackUtils.hit(tool.atk.AttackUtils.createFromHeroWeapon(this, null), e1);
            }
        }
        var arg0Chain3: tool.HookChain = this.chain;
        this.lastGrapX = arg0Chain3.owner.get_shootX() + arg0Chain3.dir * arg0Chain3.maxChainLength * arg0Chain3.ratio;
    };
        this.chain.onHook = function(__lam0: Entity): Void {
            if (this.chain == null) {
                return;
            }
            this.owner._level.fx.hooked(this.chain, true);
            this.owner.spr.get_anim().resumeCurrentAnim();
            var setPlayRatio2: AnimManager = this.spr.get_anim().play("TentacleIn", null, null).setPlayRatio(1.0 - this.chain.ratio);
            if (!setPlayRatio2.destroyed && setPlayRatio2.stack.length > 0) {
                setPlayRatio2.stack[setPlayRatio2.stack.length - 1].speed = cast((cinf.props.speed : Null<Float>), Float);
            }
            setPlayRatio2.onEnd(() -> this.spr.set_visible(false));
            this.playHitSfx(null, null, (null : Null<Bool>), null, null);
            if (Std.is(__lam0, en.Mob)) {
                var owner3: en.Hero = this.owner;
                var var83: Float;
                var var36: Float;
                if (__lam0 == null) {
                    var83 = 99999.0;
                } else {
                    var var84: Float;
                    if (__lam0 == null) {
                        var84 = 99999.0;
                    } else {
                        var var88: Float = owner3.cx + owner3.xr - (__lam0.cx + __lam0.xr);
                        var36 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (__lam0.cy + __lam0.yr - 0.020833333333333332 * __lam0.hei);
                        var84 = var88 * var88 + var36 * var36;
                    }
                    var83 = Math.sqrt(var84);
                }
                var var33: Float = cast(cinf.props.limit, Float);
                var var156: Bool;
                if (!(var33 < var83)) {
                    var owner2: en.Hero = this.owner;
                    var var50: Bool;
                    var50 = (owner2._level != null) && ((owner2._level == null ? null : owner2._level.map) != null) && (((owner2._level == null ? null : owner2._level.map)).hasColl(owner2.cx, owner2.cy + 1) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0 || !owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1 && ({ var var138: LevelMap = (owner2._level == null ? null : owner2._level.map); var var140: Int = owner2.cx; var var141: Int = owner2.cy; var140 >= 0 && var140 < var138.wid && var141 >= 0 && var141 < var138.hei && var138.collisions[var140 + var141 * var138.wid] & 512 != 0; }));
                    var156 = !var50;
                } else {
                    var156 = true;
                }
                if (var156) {
                    var owner4: en.Hero = this.owner;
                    var var224: Bool;
                    var224 = (owner4._level != null) && ((owner4._level == null ? null : owner4._level.map) != null) && ((owner4._level == null ? null : owner4._level.map).hasColl(owner4.cx, owner4.cy + 1) && owner4.yr >= (owner4._level == null ? null : owner4._level.map).getGroundYr(owner4.cx, owner4.cy, owner4.xr, owner4.yr) && owner4.dy == 0.0 || !owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1 && ({ var var204: LevelMap = (owner4._level == null ? null : owner4._level.map); var var206: Int = owner4.cx; var var207: Int = owner4.cy; var206 >= 0 && var206 < var204.wid && var207 >= 0 && var207 < var204.hei && var204.collisions[var206 + var207 * var204.wid] & 512 != 0; }));
                    if (!var224) {
                        this.owner.setPosCase(this.owner.cx, __lam0.cy, this.owner.xr, 0.9);
                    }
                    this.pullOwnerTo(__lam0.cx - this.owner.dir, true);
                }
            } else {
                this.anticipateNext = false;
            }
            if (this.chain != null) {
                this.chain.destroyed = true;
            }
            this.chain = null;
        };
        this.chain.onReachWall = function(): Void {
            if (this.chain == null) {
                return;
            }
            this.owner._level.fx.hooked(this.chain, false);
            this.owner.spr.get_anim().resumeCurrentAnim();
            var setPlayRatio2: AnimManager = this.spr.get_anim().play("TentacleIn", null, null).setPlayRatio(1.0 - this.chain.ratio);
            if (!setPlayRatio2.destroyed && setPlayRatio2.stack.length > 0) {
                setPlayRatio2.stack[setPlayRatio2.stack.length - 1].speed = cast((cinf.props.speed : Null<Float>), Float);
            }
            setPlayRatio2.onEnd(() -> this.spr.set_visible(false));
            var chain2: tool.HookChain = this.chain;
            this.pullOwnerTo(Std.int((chain2.owner.get_shootX() + chain2.dir * chain2.maxChainLength * chain2.ratio) / 24.0), false);
            this.playHitSfx(null, null, (null : Null<Bool>), null, null);
            this.anticipateNext = false;
            if (this.chain != null) {
                this.chain.destroyed = true;
            }
            this.chain = null;
        };
        this.chain.onReachNothing = function(): Void {
            if (this.chain == null) {
                return;
            }
            this.owner.spr.get_anim().resumeCurrentAnim();
            var play2: AnimManager = this.spr.get_anim().play("TentacleIn", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast((cinf.props.speed : Null<Float>), Float);
            }
            play2.onEnd(() -> this.spr.set_visible(false));
            this.anticipateNext = false;
            this.chain.destroyed = true;
            this.chain = null;
            this.cancelChain();
        };
        this.chain.onRetractStart = this.chain.onReachNothing;
        this.chain.onRetractComplete = function(_arg: Bool) {
        if (this.chain != null) {
            this.chain.onReachNothing();
        }
    };
        this.chain.onBlockedBy = function(e: Entity) {
        if (this.chain != null) {
            this.chain.onReachNothing();
        }
    };
        var chain2: tool.HookChain = this.chain;
        this.lastGrapX = chain2.owner.get_shootX() + chain2.dir * chain2.maxChainLength * chain2.ratio;
        var owner2: en.Hero = this.owner;
        var var37: Bool;
        var37 = (owner2._level != null) && ((owner2._level == null ? null : owner2._level.map) != null) && (((owner2._level == null ? null : owner2._level.map).hasColl(owner2.cx, owner2.cy + 1)) && ((owner2.yr : Float) >= ((owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) : Float) && owner2.dy == 0.0) || !owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1 && ({ var var109: LevelMap = (owner2._level == null ? null : owner2._level.map); var var111: Int = owner2.cx; var var112: Int = owner2.cy; var111 >= 0 && var111 < var109.wid && var112 >= 0 && var112 < var109.hei && var109.collisions[var111 + var112 * var109.wid] & 512 != 0; }));
        if (!var37) {
            this.owner.setAffectS(4, super.get_curSkillInf().charge + super.get_curSkillInf().lockCtrlAfter);
        }
        var cd2: tool.Cooldown = this.owner.cd;
        var cdFps: tool.Cooldown = this.owner.cd;
        cd2._setF(1231028224, (super.get_curSkillInf().charge + super.get_curSkillInf().lockCtrlAfter) * cdFps.baseFps, false);
        this.chain.launch(a, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var ownerCd: tool.Cooldown = this.owner.cd;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1241513984 | (this.item.permanentId & 2097151));
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() == 0) {
            this.launchTentacle(super.get_curSkillInf());
            return false;
        }
        if (super.get_cycle() == 1) {
            var anyHit: Bool = false;
            var owner2: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner2._team == null) {
                e = null;
            } else {
                var var51: tool.Team;
                var51 = owner2._team;
                e = var51.opponentsIterator.reset(var51);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (super.canHit(e1, null)) {
                    this.hitFromWeapon(e1);
                    anyHit = true;
                }
            }
            this.anticipateNext = false;
            return anyHit;
        }
        if (super.get_cycle() == 2) {
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var var66: Int = 1327497216 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd3._setF(var66, cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps, false);
        } else {
            return false;
        }
        this.owner.bump(this.owner.dir * cast(this.itemInf.props.bump, Float), 0.0, null);
        this.owner.setAffectS(4, cast(super.get_curSkillInf().props.duration, Float));
        return false;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, -0.37, null);
        }
    }

    public override function incrementCycle(): Void {
        if (super.isLastCycle() || super.get_cycle() == 1) {
            super.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        var curLayer: Null<Int> = (layer == null ? Const.DP_ROOM_MAIN : layer);
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            if (spr2 != null && spr2.parent != null) {
                spr2.parent.removeChild(spr2);
            }
        }
        this.spr = new HSprite(lib, group);
        var nrmShader: NormalMap = null;
        if (cast(lighted, Bool)) {
            if (depth == null) {
                (cast this.spr.addShader(new DirLighted()) : DirLighted);
            } else {
                (cast this.spr.addShader(new DefLighted(depth)) : DefLighted);
                this.spr.blendMode = h2d.BlendMode.None;
            }
            if (nrmTex != null) {
                nrmShader = new NormalMap(nrmTex);
                (cast this.spr.addShader(nrmShader) : NormalMap);
            }
        }
        this.owner._level.scroller.addChildAt(this.spr, cast(curLayer, Int));
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = cast(xr, Float);
        sprPivot.centerFactorY = cast(yr, Float);
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.spr.onAnimManAlloc = function(a) { a.genSpeed = 0.5; };
        var spr3: HSprite = this.spr;
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        spr3.posChanged = true;
        spr3.x = (owner3.cx + owner3.xr) * 24.0;
        spr3.posChanged = true;
        spr3.y = (owner2.cy + owner2.yr) * 24.0;
        if (this.spr.lib.pages.length > 1 && nrmShader != null) {
            this.spr.onFrameChange = () -> {
                if (this.spr != null && nrmShader != null) {
                    var spr2: HSprite = this.spr;
                    if (spr2.frameData != null) {
                        var curPage: Int = this.spr.frameData.page;
                        var normalMapFromSprite: h3d.mat.Texture = this.spr.lib.getNormalMapFromSprite(this.spr);
                        nrmShader.texture__ = normalMapFromSprite;
                    }
                }
            };
            this.spr.onFrameChange();
        }
    }

    public function punchHit(): Void {
        var inf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = this.wInfos.strikeChain[2];
        var e: tool.Team.TeamIterator;
        var canHit: ((Entity) -> Bool) = function(e: Entity): Bool {
        var var73: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var arg0Owner: en.Hero = this.owner;
            var73 = arg0Owner.life > 0 && !arg0Owner.destroyed;
        } else {
            var73 = false;
        }
        var var85: Bool;
            if (var73 && this.areas[2] != null) {
                var var79: tool.Area = this.areas[2];
                    if (e.life <= 0 || e.destroyed) {
                        var85 = false;
                    } else {
                    if (e.useRectHitbox) {
                        if (var79.isCircle) {
                            var var14: Float;
                            if (var79.relativeTo == null) {
                                var14 = var79.x;
                            } else {
                                var relativeTo2: Entity = var79.relativeTo;
                                var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            var var19: Bool;
                            if (var14 >= (e.cx + e.xr) * 24.0 - e.radius - var79.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var115: Float;
                                if (var79.relativeTo == null) {
                                    var115 = var79.x;
                                } else {
                                    var relativeTo3: Entity = var79.relativeTo;
                                    var115 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                                }
                                var19 = var115 < (e.cx + e.xr) * 24.0 + e.radius + var79.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var19 = false;
                            }
                            var var21: Bool;
                            if (var19) {
                                var var146: Float;
                                if (var79.relativeTo == null) {
                                    var146 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = var79.relativeTo;
                                        var146 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        var relativeTo5: Entity = var79.relativeTo;
                                        var146 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + var79.y;
                                    }
                                }
                                var21 = var146 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - var79.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                var var206: Float;
                                if (var79.relativeTo == null) {
                                    var206 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = var79.relativeTo;
                                        var206 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        var relativeTo7: Entity = var79.relativeTo;
                                        var206 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + var79.y;
                                    }
                                }
                                var85 = var206 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + var79.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var85 = false;
                            }
                        } else {
                            var var268: Float;
                            if (var79.relativeTo == null) {
                                var268 = var79.x;
                            } else {
                                var relativeTo8: Entity = var79.relativeTo;
                                var268 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            var var319: Bool;
                            if (var268 >= (e.cx + e.xr) * 24.0 - e.radius - var79.widPx * 0.5) {
                                var var294: Float;
                                if (var79.relativeTo == null) {
                                    var294 = var79.x;
                                } else {
                                    var relativeTo9: Entity = var79.relativeTo;
                                    var294 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                                }
                                var319 = var294 < (e.cx + e.xr) * 24.0 + e.radius + var79.widPx * 0.5;
                            } else {
                                var319 = false;
                            }
                            var var374: Bool;
                            if (var319) {
                                var var321: Float;
                                if (var79.relativeTo == null) {
                                    var321 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = var79.relativeTo;
                                        var321 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        var relativeTo11: Entity = var79.relativeTo;
                                        var321 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + var79.y;
                                    }
                                }
                                var374 = var321 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - var79.heiPx * 0.5;
                            } else {
                                var374 = false;
                            }
                            if (var374) {
                                var var376: Float;
                                if (var79.relativeTo == null) {
                                    var376 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = var79.relativeTo;
                                        var376 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        var relativeTo13: Entity = var79.relativeTo;
                                        var376 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + var79.y;
                                    }
                                }
                                var85 = var376 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + var79.heiPx * 0.5;
                            } else {
                                var85 = false;
                            }
                        }
                    } else {
                        if (var79.isCircle) {
                            var var13: Float;
                            if (var79.relativeTo == null) {
                                var13 = var79.x;
                            } else {
                                var relativeTo14: Entity = var79.relativeTo;
                                var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            var var449: Float;
                            if (var79.relativeTo == null) {
                                var449 = var79.y;
                            } else {
                                if (var79.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = var79.relativeTo;
                                    var449 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                } else {
                                    var relativeTo16: Entity = var79.relativeTo;
                                    var449 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + var79.y;
                                }
                            }
                            var var491: Float = (e.cx + e.xr) * 24.0;
                            var var501: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            var85 = (var13 - var491) * (var13 - var491) + (var449 - var501) * (var449 - var501) <= (var79.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (var79.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var var529: Float;
                            if (var79.relativeTo == null) {
                                var529 = var79.x;
                            } else {
                                var relativeTo17: Entity = var79.relativeTo;
                                var529 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            var var587: Bool;
                            if ((e.cx + e.xr) * 24.0 >= var529 - var79.widPx * 0.5 - e.radius * 0.75) {
                                var var559: Float;
                                if (var79.relativeTo == null) {
                                    var559 = var79.x;
                                } else {
                                    var relativeTo18: Entity = var79.relativeTo;
                                    var559 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                                }
                                var587 = (e.cx + e.xr) * 24.0 < var559 + var79.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                var587 = false;
                            }
                            var var645: Bool;
                            if (var587) {
                                var var590: Float;
                                if (var79.relativeTo == null) {
                                    var590 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = var79.relativeTo;
                                        var590 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        var relativeTo20: Entity = var79.relativeTo;
                                        var590 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + var79.y;
                                    }
                                }
                                var645 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var590 - var79.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                var645 = false;
                            }
                            if (var645) {
                                var var648: Float;
                                if (var79.relativeTo == null) {
                                    var648 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = var79.relativeTo;
                                        var648 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        var relativeTo22: Entity = var79.relativeTo;
                                        var648 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + var79.y;
                                    }
                                }
                                var85 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var648 + var79.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                var85 = false;
                            }
                        }
                    }
                }
        } else {
            var85 = false;
        }
        if (var85 && e.canBeHit()) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!map2.hasColl(eCx, eCy)) {
                var g: Entity = this.owner;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = g;
                var tr0_var13: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (g._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = g._level.map;
                    }
                    var tr0_eCx: Int = e.cx;
                    var tr0_eCy: Int = e.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    return g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var tr0_var215: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var tr0_var322: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            return false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            return tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            return false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            return tr0_var626;
                        }
                    }
                }
            }
            return true;
            }
            return false;
    };
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var40: tool.Team = owner2._team;
            e = var40.opponentsIterator.reset(var40);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (canHit(e1) && !e1.cd._hasSetF(1457520640, cast(inf.props.duration, Float) * e1.cd.baseFps, false)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(7);
                atk.addTag(2);
                tool.atk.AttackUtils.hit(atk, e1);
                if (atk.isSuccess()) {
                    if (e1.life > 0 && !e1.destroyed) {
                        e1.bump(this.owner.dir * cast(inf.props.bump, Float), 0.0, null);
                    } else {
                        var owner3: en.Hero = this.owner;
                        var var88: Float = this.owner.dir * cast(inf.props.bump, Float);
                        if (owner3.life > 0 && !owner3.destroyed) {
                            var var93: Int = (var88 > 0.0 ? 1 : -1);
                            var var102: Float = 0.5 + (owner3.dx + owner3.bdx + (var88 < 0.0 ? -var88 : var88)) * 5.0;
                            var var104: Float;
                            if (owner3.get_pf() == null) {
                                var104 = 0.0;
                            } else {
                                var var108: Float = owner3.cx + owner3.xr;
                                var var110: Int;
                                if (var93 == -1) {
                                    var110 = owner3.get_pf().left;
                                } else {
                                    var pf: Platform = owner3.get_pf();
                                    var110 = pf.left + pf.wid - 1 + 1;
                                }
                                var var117: Float = var108 - var110;
                                var104 = (var117 < 0.0 ? -var117 : var117);
                            }
                            if (var102 < var104) {
                                (owner3 : Entity).bump(var88, 0.0, true);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var sprLevel2: pr.Level = this.sprLevel;
        if (sprLevel2 != this.owner._level) {
            var get2: SpriteLib = Assets.lib.get("atlas/TentacleWhip.atlas");
            var var9: Int = Const.DP_ROOM_FRONT_HERO;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            this.initSprite(get2, null, 0.5, 0.5, var9, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/TentacleWhip0_n.png", hxd.res.Image) : hxd.res.Image)));
            this.sprLevel = this.owner._level;
        }
        var otherPlaying1: Bool = false;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            var otherPlaying: Bool;
            otherPlaying = weapon != null && weapon != this && weapon.get_curSkill().chargeF > 0.0;
        }
        if (this.spr.visible) {
            var var79: Bool;
            if (this.cinf != null && !otherPlaying1) {
                var anim: AnimManager;
                anim = this.owner.spr.get_anim();
                var var37: AnimManager;
                if (!anim.destroyed && anim.stack.length > 0) {
                    if (anim.stack[0].group != this.cinf.animId) {
                        var37 = this.owner.spr.get_anim();
                        var79 = !(!var37.destroyed && var37.stack.length > 0 && var37.stack[0].group == "PullTentacleWhip");
                    } else {
                        var79 = false;
                    }
                } else {
                    var37 = this.owner.spr.get_anim();
                    var79 = !(!var37.destroyed && var37.stack.length > 0 && var37.stack[0].group == "PullTentacleWhip");
                }
            } else {
                var79 = true;
            }
            if (var79) {
                this.spr.set_visible(false);
            } else {
                if (this.cinf != null) {
                    var spr2: HSprite;
                    spr2 = this.spr;
                    spr2.posChanged = true;
                    spr2.scaleX = this.owner.dir;
                    var spr3: HSprite;
                    spr3 = this.spr;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var var104: Float;
                    var104 = (owner2.cx + owner2.xr) * 24.0 + cast(this.cinf.fxProps.fxOffset[0], Float) * this.owner.dir;
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var var119: Float;
                    var119 = (owner3.cy + owner3.yr) * 24.0 + cast(this.cinf.fxProps.fxOffset[1], Float);
                    spr3.posChanged = true;
                    spr3.x = var104;
                    spr3.posChanged = true;
                    spr3.y = var119;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (this.owner.cd.fastCheck.exists(1241513984 | (this.item.permanentId & 2097151))) {
            var var13: Bool;
            if (this.hookX != null && Math.abs(this.owner.cx - cast(this.hookX, Float)) > 1.0) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var13 = Math.abs((owner3.cx + owner3.xr) * 24.0 - this.lastX) > 5.0;
            } else {
                var13 = false;
            }
            if (var13) {
                var dir: Int;
                dir = (cast(this.hookX, Float) < this.owner.cx ? -1 : 1);
                var owner4: en.Hero;
                owner4 = this.owner;
                this.lastX = (owner4.cx + owner4.xr) * 24.0;
                var owner2: en.Hero;
                owner2 = this.owner;
                var var50: Int;
                var50 = (dir >= 0 ? 1 : -1);
                if (owner2.onDirChange != null && owner2.dir != var50) {
                    owner2.onDirChange(var50);
                }
                owner2.dir = var50;
                this.owner.dx = dir * cast(this.itemInf.props.speed, Float);
                this.owner.dy = 0.0;
                var owner5: en.Hero;
                owner5 = this.owner;
                owner5.bdx *= 0.1;
                this.owner.bdy = 0.0;
            } else {
                this.stopPull();
            }
        } else {
            if (this.owner.cd.fastCheck.exists(1327497216 | (this.item.permanentId & 2097151))) {
                this.punchHit();
            } else {
                if (!this.owner.cd.fastCheck.exists(1455423488 | (this.item.permanentId & 2097151))) {
                    super.stopCritFeedback();
                }
            }
        }
        super.fixedUpdate();
    }

    public function stopPull(): Void {
        if (!this.owner.cd.fastCheck.exists(1241513984 | (this.item.permanentId & 2097151))) {
            return;
        }
        this.hookX = null;
        this.owner.removeAllAffects(4);
        this.owner.spr.get_anim().stopWithStateAnims();
        var ownerCd: tool.Cooldown = this.owner.cd;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1241513984 | (this.item.permanentId & 2097151));
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
        if (super.get_cycle() != 2) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var52: Int = 1455423488 | (this.item.permanentId & 2097151);
            ownerCd2._setF(var52, cast(this.wInfos.strikeChain[2].props.duration2, Float) * this.owner.cd.baseFps, false);
        }
    }

    public function pullOwnerTo(hookX: Int, canChainWithCrit: Bool): Void {
        var dir: Int = (hookX < this.owner.cx ? -1 : 1);
        var owner3: en.Hero = this.owner;
        this.lastX = (owner3.cx + owner3.xr) * 24.0 - 6 * dir;
        this.hookX = (hookX : Float);
        var t: Float = 1.0 / cast(this.itemInf.props.speed, Float);
        var owner2: en.Hero = this.owner;
        var var29: Bool;
        if (owner2._level != null) {
            var var16: LevelMap = (owner2._level == null ? null : owner2._level.map);
            if (var16 != null) {
                var var67: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var cx2: Int;
                cx2 = owner2.cx;
                var var70: Int;
                var70 = owner2.cy + 1;
                var var94: LevelMap;
                var var96: Int;
                var var97: Int;
                if ((cx2 >= 0 && cx2 < var67.wid && var70 >= 0 && var70 < var67.hei ? var67.collisions[cx2 + var70 * var67.wid] & 1 != 0 : true) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                    var29 = true;
                } else {
                    if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                        if (owner2._level == null) {
                            var94 = null;
                        } else {
                            var94 = owner2._level.map;
                        }
                        var96 = owner2.cx;
                        var97 = owner2.cy;
                        var29 = var96 >= 0 && var96 < var94.wid && var97 >= 0 && var97 < var94.hei && var94.collisions[var96 + var97 * var94.wid] & 512 != 0;
                    } else {
                        var29 = false;
                    }
                }
            } else {
                var29 = false;
            }
        } else {
            var29 = false;
        }
        if (!var29) {
            this.owner.setAffectS(4, t);
        }
        this.owner.setAffectS(5, t);
        var anim: AnimManager = this.owner.spr.get_anim();
        if (60.0 * t > 0.0) {
            anim.play("PullTentacleWhip", null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = 60.0 * t;
            }
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var137: Int = 1241513984 | (this.item.permanentId & 2097151);
        ownerCd._setF(var137, t * this.owner.cd.baseFps, false);
        if (canChainWithCrit) {
            super.setCritFeedback(t + cast(super.get_curSkillInf().props.duration, Float));
        }
    }

    public static function __anon_10341(var0: (Void -> Bool)): Void {
        var0();
    }

    public static function __anon_36269(cinf: __ClosureCtx_23173, this_: Entity): Void {
        if ((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain == null) {
            return;
        }
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner._level.fx.hooked((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain, true);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner.spr.get_anim().resumeCurrentAnim();
        var setPlayRatio2: AnimManager = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).spr.get_anim().play("TentacleIn", null, null).setPlayRatio(1.0 - (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain.ratio);
        if (!setPlayRatio2.destroyed && setPlayRatio2.stack.length > 0) {
            var var22: AnimInstance = setPlayRatio2.stack[setPlayRatio2.stack.length - 1];
            var propsSpeed: Null<Float> = (switch (cinf) { case __ClosureCtx_23173.Ctx(__param, _): __param; }).props.speed;
            var22.speed = cast(propsSpeed, Float);
        }
        var var27: (Void -> Bool) = () -> (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).spr.set_visible(false);
        var var28: (Void -> Void);
        var28 = var27;
        setPlayRatio2.onEnd(var28);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).playHitSfx(null, null, false, null, null);
        if (Std.is(this_, en.Mob)) {
            var owner3: en.Hero = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner;
            var var83: Float;
            var var36: Float;
            if (this_ == null) {
                var83 = 99999.0;
            } else {
                var var84: Float;
                if (this_ == null) {
                    var84 = 99999.0;
                } else {
                    var var88: Float;
                    var88 = owner3.cx + owner3.xr - (this_.cx + this_.xr);
                    var36 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (this_.cy + this_.yr - 0.020833333333333332 * this_.hei);
                    var84 = var88 * var88 + var36 * var36;
                }
                var83 = Math.sqrt(var84);
            }
            var var33: Float = cast((switch (cinf) { case __ClosureCtx_23173.Ctx(__param, _): __param; }).props.limit, Float);
            var var156: Bool;
            if (!(var33 < var83)) {
                var owner2: en.Hero;
                owner2 = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner;
                var var50: Bool;
                if (owner2._level != null) {
                    var var41: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    if (var41 != null) {
                        var var109: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var cx2: Int;
                        cx2 = owner2.cx;
                        var var113: Int;
                        var113 = owner2.cy + 1;
                        var var138: LevelMap;
                        var var140: Int;
                        var var141: Int;
                        if (var109.hasColl(cx2, var113)) {
                            var yr2: Float;
                            yr2 = owner2.yr;
                            var var44: LevelMap = (owner2._level == null ? null : owner2._level.map);
                            var33 = var44.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                            if (yr2 >= var33 && owner2.dy == 0.0) {
                                var50 = true;
                            } else {
                                if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                    if (owner2._level == null) {
                                        var138 = null;
                                    } else {
                                        var138 = owner2._level.map;
                                    }
                                    var140 = owner2.cx;
                                    var141 = owner2.cy;
                                    var50 = var140 >= 0 && var140 < var138.wid && var141 >= 0 && var141 < var138.hei && var138.collisions[var140 + var141 * var138.wid] & 512 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    var138 = null;
                                } else {
                                    var138 = owner2._level.map;
                                }
                                var140 = owner2.cx;
                                var141 = owner2.cy;
                                var50 = var140 >= 0 && var140 < var138.wid && var141 >= 0 && var141 < var138.hei && var138.collisions[var140 + var141 * var138.wid] & 512 != 0;
                            } else {
                                var50 = false;
                            }
                        }
                    } else {
                        var50 = false;
                    }
                } else {
                    var50 = false;
                }
                var156 = !var50;
            } else {
                var156 = true;
            }
            if (var156) {
                var owner4: en.Hero;
                owner4 = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner;
                var var224: Bool;
                if (owner4._level != null) {
                    var var162: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    if (var162 != null) {
                        var var165: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var cx3: Int;
                        cx3 = owner4.cx;
                        var var170: Int;
                        var170 = owner4.cy + 1;
                        var var204: LevelMap;
                        var var206: Int;
                        var var207: Int;
                        if (var165.hasColl(cx3, var170)) {
                            var yr3: Float;
                            yr3 = owner4.yr;
                            var var190: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var36 = var190.getGroundYr(owner4.cx, owner4.cy, owner4.xr, owner4.yr);
                            if (yr3 >= var36 && owner4.dy == 0.0) {
                                var224 = true;
                            } else {
                                if (!owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1) {
                                    if (owner4._level == null) {
                                        var204 = null;
                                    } else {
                                        var204 = owner4._level.map;
                                    }
                                    var206 = owner4.cx;
                                    var207 = owner4.cy;
                                    var224 = var206 >= 0 && var206 < var204.wid && var207 >= 0 && var207 < var204.hei && var204.collisions[var206 + var207 * var204.wid] & 512 != 0;
                                } else {
                                    var224 = false;
                                }
                            }
                        } else {
                            if (!owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1) {
                                if (owner4._level == null) {
                                    var204 = null;
                                } else {
                                    var204 = owner4._level.map;
                                }
                                var206 = owner4.cx;
                                var207 = owner4.cy;
                                var224 = var206 >= 0 && var206 < var204.wid && var207 >= 0 && var207 < var204.hei && var204.collisions[var206 + var207 * var204.wid] & 512 != 0;
                            } else {
                                var224 = false;
                            }
                        }
                    } else {
                        var224 = false;
                    }
                } else {
                    var224 = false;
                }
                if (!var224) {
                    (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner.setPosCase((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner.cx, this_.cy, (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner.xr, 0.9);
                }
                (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).pullOwnerTo(this_.cx - (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner.dir, true);
            }
        } else {
            (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).anticipateNext = false;
        }
        if ((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain != null) {
            (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain.destroyed = true;
        }
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain = null;
    }

    public static function __anon_36271(cinf: __ClosureCtx_23173): Void {
        if ((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain == null) {
            return;
        }
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner._level.fx.hooked((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain, false);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner.spr.get_anim().resumeCurrentAnim();
        var setPlayRatio2: AnimManager = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).spr.get_anim().play("TentacleIn", null, null).setPlayRatio(1.0 - (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain.ratio);
        if (!setPlayRatio2.destroyed && setPlayRatio2.stack.length > 0) {
            var var21: AnimInstance = setPlayRatio2.stack[setPlayRatio2.stack.length - 1];
            var propsSpeed: Null<Float> = (switch (cinf) { case __ClosureCtx_23173.Ctx(__param, _): __param; }).props.speed;
            var21.speed = cast(propsSpeed, Float);
        }
        var var26: (Void -> Bool) = () -> (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).spr.set_visible(false);
        var var27: (Void -> Void);
        var27 = var26;
        setPlayRatio2.onEnd(var27);
        var chain2: tool.HookChain = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain;
        var var65: Int = Std.int((chain2.owner.get_shootX() + chain2.dir * chain2.maxChainLength * chain2.ratio) / 24.0);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).pullOwnerTo(var65, false);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).playHitSfx(null, null, false, null, null);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).anticipateNext = false;
        if ((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain != null) {
            (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain.destroyed = true;
        }
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain = null;
    }

    public static function __anon_36273(cinf: __ClosureCtx_23173): Void {
        if ((switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain == null) {
            return;
        }
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner.spr.get_anim().resumeCurrentAnim();
        var play2: AnimManager = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).spr.get_anim().play("TentacleIn", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            var var17: AnimInstance = play2.stack[play2.stack.length - 1];
            var propsSpeed: Null<Float> = (switch (cinf) { case __ClosureCtx_23173.Ctx(__param, _): __param; }).props.speed;
            var17.speed = cast(propsSpeed, Float);
        }
        var var23: (Void -> Bool) = () -> (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).spr.set_visible(false);
        var var24: (Void -> Void);
        var24 = var23;
        play2.onEnd(var24);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).anticipateNext = false;
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain.destroyed = true;
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain = null;
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).cancelChain();
    }

    public static function __anon_36278(nrmShader: __ClosureCtx_23181): Void {
        if ((switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr != null && (switch (nrmShader) { case __ClosureCtx_23181.Ctx(__param, _): __param; }) != null) {
            var spr2: HSprite = (switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr;
            if (spr2.frameData != null) {
                var curPage: Int;
                curPage = (switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr.frameData.page;
                var normalMapFromSprite: h3d.mat.Texture;
                normalMapFromSprite = (switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr.lib.getNormalMapFromSprite((switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr);
                (switch (nrmShader) { case __ClosureCtx_23181.Ctx(__param, _): __param; }).texture__ = normalMapFromSprite;
            }
        }
    }
}
