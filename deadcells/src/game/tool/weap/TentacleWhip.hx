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
        var var32: AnimInstance;
        var propsSpeed: Null<Float>;
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null, false, null, null);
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
                var32 = play2.stack[play2.stack.length - 1];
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
        var var26: LevelMap;
        var var80: LevelMap;
        var cx2: Int;
        var var83: Int;
        var yr2: Float;
        var var30: LevelMap;
        var groundYr: Float;
        var var37: Bool;
        var var109: LevelMap;
        var var111: Int;
        var var112: Int;
        var cdInst: tool.Cooldown.CdInst;
        this.chain = new tool.HookChain(this.owner, "hookChain", "kunai", cast(cinf.props.range, Float) * 24.0, () -> pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068));
        this.chain.item = this.item;
        this.chain.visible = false;
        this.chain.audible = false;
        this.chain.hookRadius = 7.0;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.addTag(7);
        a.addTag(14);
        this.chain.onUpdateCb = function() {
        var e: tool.Team.TeamIterator;
        var cdInst: Float;
        var var18: Bool;
        var var21: Bool;
        var arg0Chain2: tool.HookChain;
        var var107: Float;
        var var115: Float;
        var ownerShootY: Float;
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
            if (!Std.is(e1, en.Mob) && e1.canBeHitBy(this.owner) && this.owner.isOpponent(e1)) {
                if (e1.affects[3].length <= 0) {
                    cdInst = e1.cx - this.owner.cx;
                    var18 = (cdInst < 0.0 ? -cdInst : cdInst) < 15.0;
                } else {
                    var18 = false;
                }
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
                var var87: Float = Math.sqrt((var72 - var65) * (var72 - var65) + (var80 - shootY) * (var80 - shootY));
                if (!(e1.radius + this.chain.hookRadius >= var87)) {
                    arg0Chain2 = this.chain;
                    var107 = (e1.cx + e1.xr) * 24.0 - (arg0Chain2.owner.get_shootX() + arg0Chain2.dir * arg0Chain2.maxChainLength * arg0Chain2.ratio);
                    var115 = (e1.cx + e1.xr) * 24.0 - this.lastGrapX;
                    if ((var107 > 0.0 ? 1 : (var107 < 0.0 ? -1 : 0)) != (var115 > 0.0 ? 1 : (var115 < 0.0 ? -1 : 0)) && this.chain.owner.get_shootY() >= (e1.cy + e1.yr) * 24.0 - e1.hei) {
                        ownerShootY = this.chain.owner.get_shootY();
                        var29 = (e1.cy + e1.yr) * 24.0 >= ownerShootY;
                    } else {
                        var29 = false;
                    }
                } else {
                    var29 = true;
                }
            } else {
                var29 = false;
            }
            if (var29) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                tool.atk.AttackUtils.hit(atk, e1);
            }
        }
        var arg0Chain3: tool.HookChain = this.chain;
        this.lastGrapX = arg0Chain3.owner.get_shootX() + arg0Chain3.dir * arg0Chain3.maxChainLength * arg0Chain3.ratio;
    };
        this.chain.onHook = (__anon_36269).bind(__ClosureCtx_23173.Ctx(cinf, this), _);
        this.chain.onReachWall = (__anon_36271).bind(__ClosureCtx_23173.Ctx(cinf, this));
        this.chain.onReachNothing = (__anon_36273).bind(__ClosureCtx_23173.Ctx(cinf, this));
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
        if (owner2._level != null) {
            if (owner2._level == null) {
                var26 = null;
            } else {
                var26 = owner2._level.map;
            }
            if (var26 != null) {
                if (owner2._level == null) {
                    var80 = null;
                } else {
                    var80 = owner2._level.map;
                }
                cx2 = owner2.cx;
                var83 = owner2.cy + 1;
                if (cx2 < 0 || cx2 >= var80.wid || var83 < 0 || var83 >= var80.hei || var80.collisions[cx2 + var83 * var80.wid] & 1 != 0) {
                    yr2 = owner2.yr;
                    if (owner2._level == null) {
                        var30 = null;
                    } else {
                        var30 = owner2._level.map;
                    }
                    groundYr = var30.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                    if (yr2 >= groundYr && owner2.dy == 0.0) {
                        var37 = true;
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            if (owner2._level == null) {
                                var109 = null;
                            } else {
                                var109 = owner2._level.map;
                            }
                            var111 = owner2.cx;
                            var112 = owner2.cy;
                            var37 = var111 >= 0 && var111 < var109.wid && var112 >= 0 && var112 < var109.hei && var109.collisions[var111 + var112 * var109.wid] & 512 != 0;
                        } else {
                            var37 = false;
                        }
                    }
                } else {
                    if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                        if (owner2._level == null) {
                            var109 = null;
                        } else {
                            var109 = owner2._level.map;
                        }
                        var111 = owner2.cx;
                        var112 = owner2.cy;
                        var37 = var111 >= 0 && var111 < var109.wid && var112 >= 0 && var112 < var109.hei && var109.collisions[var111 + var112 * var109.wid] & 512 != 0;
                    } else {
                        var37 = false;
                    }
                }
            } else {
                var37 = false;
            }
        } else {
            var37 = false;
        }
        if (!var37) {
            this.owner.setAffectS(4, super.get_curSkillInf().charge + super.get_curSkillInf().lockCtrlAfter, 0.0, null);
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var146: Float = Math.ffloor((super.get_curSkillInf().charge + super.get_curSkillInf().lockCtrlAfter) * ownerCd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1231028224);
        if (get2 == null || var146 >= get2.frames || !false) {
            if (var146 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var146;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1231028224, var146);
                    ownerCd.fastCheck.set(1231028224, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        this.chain.launch(a, null);
    }

    public override function onExecute(): Bool {
        var e: tool.Team.TeamIterator;
        var var51: tool.Team;
        var e1: Entity;
        var cdInst: tool.Cooldown.CdInst;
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
            if (owner2._team == null) {
                e = null;
            } else {
                var51 = owner2._team;
                e = var51.opponentsIterator.reset(var51);
            }
            while (e.hasNext()) {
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
            var var75: Float = Math.ffloor(cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd3.fastCheck.get(var66);
            if (get3 == null || var75 >= get3.frames || !false) {
                if (var75 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var75;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var66, var75);
                        ownerCd3.fastCheck.set(var66, cdInst);
                        ownerCd3.cdList.push(cdInst);
                    }
                }
            }
        } else {
            return false;
        }
        this.owner.bump(this.owner.dir * cast(this.itemInf.props.bump, Float), 0.0, null);
        this.owner.setAffectS(4, cast(super.get_curSkillInf().props.duration, Float), 0.0, null);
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
        if (!super.isLastCycle() && super.get_cycle() != 1) {
            super.set_cycle(super.get_cycle() + 1);
        } else {
            super.set_cycle(0);
        }
    }

    public function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        var curLayer: Null<Int>;
        if (layer == null) {
            curLayer = Const.DP_ROOM_MAIN;
        } else {
            curLayer = layer;
        }
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            if (spr2 != null && spr2.parent != null) {
                spr2.parent.removeChild(spr2);
            }
        }
        this.spr = new HSprite(lib, group, 0, null);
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
        this.spr.onAnimManAlloc = (a) -> a.genSpeed = 0.5;
        var spr3: HSprite = this.spr;
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        spr3.posChanged = true;
        spr3.x = (owner3.cx + owner3.xr) * 24.0;
        spr3.posChanged = true;
        spr3.y = (owner2.cy + owner2.yr) * 24.0;
        if (this.spr.lib.pages.length > 1 && nrmShader != null) {
            this.spr.onFrameChange = (__anon_36278).bind(__ClosureCtx_23181.Ctx(nrmShader, this));
            this.spr.onFrameChange();
        }
    }

    public function punchHit(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var25: Bool;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var67: Bool;
        var owner3: en.Hero;
        var var88: Float;
        var var93: Int;
        var var102: Float;
        var var104: Float;
        var var108: Float;
        var var110: Int;
        var pf: Platform;
        var var117: Float;
        var inf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = this.wInfos.strikeChain[2];
        var canHit: ((Entity) -> Bool) = function(e: Entity): Bool {
        var var73: Bool;
        var var79: tool.Area;
        var var14: Float;
        var relativeTo2: Entity;
        var var115: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var146: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var21: Bool;
        var var206: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var85: Bool;
        var var268: Float;
        var relativeTo8: Entity;
        var var294: Float;
        var relativeTo9: Entity;
        var var319: Bool;
        var var321: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var374: Bool;
        var var376: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var13: Float;
        var relativeTo14: Entity;
        var var449: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var491: Float;
        var var501: Float;
        var var529: Float;
        var relativeTo17: Entity;
        var var559: Float;
        var relativeTo18: Entity;
        var var587: Bool;
        var var590: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var645: Bool;
        var var648: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var721: Bool;
        var arg0Owner2: en.Hero;
        var var723: Bool;
        var var32: Null<Int>;
        var var724: Entity;
        var var745: Bool;
        var get2: LevelMap;
        var eCx2: Int;
        var eCy2: Int;
        var var805: LevelMap;
        var var36: LevelMap;
        var var48: Bool;
        var var891: LevelMap;
        var var893: Int;
        var var896: Int;
        var var50: Bool;
        var var51: SpotFlags;
        var var904: Int;
        var var910: LevelMap;
        var var46: LevelMap;
        var var52: Bool;
        var var1001: LevelMap;
        var var1003: Int;
        var var1006: Int;
        var var53: Bool;
        var var1011: SpotFlags;
        var var1015: Int;
        var var1020: Bool;
        var var1030: Int;
        var var1031: Int;
        var var60: Int;
        var var1043: LevelMap;
        var wid2: Int;
        var var1062: Bool;
        var wid3: Int;
        var var1076: LevelMap;
        var var66: Bool;
        var var1130: LevelMap;
        var var1132: Int;
        var wid4: Int;
        var var1135: Int;
        var var68: Bool;
        var fastSpots2: Array<Dynamic>;
        var var1140: SpotFlags;
        var var1144: Int;
        var var1150: Int;
        var var1156: Int;
        var var1159: LevelMap;
        var wid5: Int;
        var var1181: Bool;
        var wid6: Int;
        var var1195: LevelMap;
        var var1250: Bool;
        var var1252: LevelMap;
        var var1254: Int;
        var wid7: Int;
        var var1257: Int;
        var var1260: Bool;
        var fastSpots3: Array<Dynamic>;
        var var1263: SpotFlags;
        var var1267: Int;
        var var1273: Int;
        var var69: ((Int, Int) -> Bool);
        var var1285: Int;
        var var1287: Int;
        var var1312: Int;
        var var1322: Int;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var arg0Owner: en.Hero = this.owner;
            var73 = arg0Owner.life > 0 && !arg0Owner.destroyed;
        } else {
            var73 = false;
        }
        if (var73) {
            if (this.areas[2] != null) {
                var79 = this.areas[2];
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (var79.isCircle) {
                            if (var79.relativeTo == null) {
                                var14 = var79.x;
                            } else {
                                relativeTo2 = var79.relativeTo;
                                var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            if (var14 >= (e.cx + e.xr) * 24.0 - e.radius - var79.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (var79.relativeTo == null) {
                                    var115 = var79.x;
                                } else {
                                    relativeTo3 = var79.relativeTo;
                                    var115 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                                }
                                var19 = var115 < (e.cx + e.xr) * 24.0 + e.radius + var79.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var19 = false;
                            }
                            if (var19) {
                                if (var79.relativeTo == null) {
                                    var146 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = var79.relativeTo;
                                        var146 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        relativeTo5 = var79.relativeTo;
                                        var146 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + var79.y;
                                    }
                                }
                                var21 = var146 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - var79.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                if (var79.relativeTo == null) {
                                    var206 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = var79.relativeTo;
                                        var206 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        relativeTo7 = var79.relativeTo;
                                        var206 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + var79.y;
                                    }
                                }
                                var85 = var206 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + var79.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var85 = false;
                            }
                        } else {
                            if (var79.relativeTo == null) {
                                var268 = var79.x;
                            } else {
                                relativeTo8 = var79.relativeTo;
                                var268 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            if (var268 >= (e.cx + e.xr) * 24.0 - e.radius - var79.widPx * 0.5) {
                                if (var79.relativeTo == null) {
                                    var294 = var79.x;
                                } else {
                                    relativeTo9 = var79.relativeTo;
                                    var294 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                                }
                                var319 = var294 < (e.cx + e.xr) * 24.0 + e.radius + var79.widPx * 0.5;
                            } else {
                                var319 = false;
                            }
                            if (var319) {
                                if (var79.relativeTo == null) {
                                    var321 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = var79.relativeTo;
                                        var321 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        relativeTo11 = var79.relativeTo;
                                        var321 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + var79.y;
                                    }
                                }
                                var374 = var321 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - var79.heiPx * 0.5;
                            } else {
                                var374 = false;
                            }
                            if (var374) {
                                if (var79.relativeTo == null) {
                                    var376 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = var79.relativeTo;
                                        var376 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        relativeTo13 = var79.relativeTo;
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
                            if (var79.relativeTo == null) {
                                var13 = var79.x;
                            } else {
                                relativeTo14 = var79.relativeTo;
                                var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            if (var79.relativeTo == null) {
                                var449 = var79.y;
                            } else {
                                if (var79.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = var79.relativeTo;
                                    var449 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                } else {
                                    relativeTo16 = var79.relativeTo;
                                    var449 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + var79.y;
                                }
                            }
                            var491 = (e.cx + e.xr) * 24.0;
                            var501 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            var85 = (var13 - var491) * (var13 - var491) + (var449 - var501) * (var449 - var501) <= (var79.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (var79.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            if (var79.relativeTo == null) {
                                var529 = var79.x;
                            } else {
                                relativeTo17 = var79.relativeTo;
                                var529 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                            }
                            if ((e.cx + e.xr) * 24.0 >= var529 - var79.widPx * 0.5 - e.radius * 0.75) {
                                if (var79.relativeTo == null) {
                                    var559 = var79.x;
                                } else {
                                    relativeTo18 = var79.relativeTo;
                                    var559 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + var79.x * var79.relativeTo.dir;
                                }
                                var587 = (e.cx + e.xr) * 24.0 < var559 + var79.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                var587 = false;
                            }
                            if (var587) {
                                if (var79.relativeTo == null) {
                                    var590 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = var79.relativeTo;
                                        var590 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        relativeTo20 = var79.relativeTo;
                                        var590 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + var79.y;
                                    }
                                }
                                var645 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var590 - var79.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                var645 = false;
                            }
                            if (var645) {
                                if (var79.relativeTo == null) {
                                    var648 = var79.y;
                                } else {
                                    if (var79.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = var79.relativeTo;
                                        var648 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - var79.relativeTo.hei * 0.5 + var79.y;
                                    } else {
                                        relativeTo22 = var79.relativeTo;
                                        var648 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + var79.y;
                                    }
                                }
                                var85 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var648 + var79.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                var85 = false;
                            }
                        }
                    }
                } else {
                    var85 = false;
                }
            } else {
                var85 = false;
            }
        } else {
            var85 = false;
        }
        if (var85 && e.canBeHit()) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var721 = eCx < 0 || eCx >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[eCx + eCy * map2.wid] & 1 != 0;
        } else {
            return false;
        }
        if (!var721) {
            arg0Owner2 = this.owner;
            var723 = false;
            var32 = null;
            var724 = arg0Owner2;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var745 = false;
            } else {
                if (arg0Owner2._level == null) {
                    get2 = null;
                } else {
                    get2 = arg0Owner2._level.map;
                }
                eCx2 = e.cx;
                eCy2 = e.cy;
                var745 = eCx2 < 0 || eCx2 >= get2.wid || eCy2 < 0 || eCy2 >= get2.hei || get2.collisions[eCx2 + eCy2 * get2.wid] & 1 != 0;
            }
        } else {
            return true;
        }
        if (var745) {
            if (!arg0Owner2.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return arg0Owner2.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var767: Int = Std.int((arg0Owner2.cx + arg0Owner2.xr) * 24.0 / 24.0);
        var var780: Int = Std.int(((arg0Owner2.cy + arg0Owner2.yr) * 24.0 - arg0Owner2.hei * 0.5) / 24.0);
        var var789: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var802: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var32 != null) {
            var var803: Int = var767;
            var var40: Int = var780;
            var var41: Int = var789;
            var var42: Int = var802;
            if (arg0Owner2._level == null) {
                var805 = null;
            } else {
                var805 = arg0Owner2._level.map;
            }
            if (var767 >= 0 && var767 < var805.wid && var780 >= 0 && var780 < var805.hei) {
                if (var767 < 0 || var767 >= var805.wid || var780 < 0 || var780 >= var805.hei || var805.collisions[var767 + var780 * var805.wid] & 1 != 0 && var805.collisions[var767 + var780 * var805.wid] & 4 == 0) {
                    if (var723) {
                        if (arg0Owner2._level == null) {
                            var36 = null;
                        } else {
                            var36 = arg0Owner2._level.map;
                        }
                        if (var767 >= 0 && var767 < var36.wid && var780 >= 0 && var780 < var36.hei) {
                            if (var36.collisions[var767 + var780 * var36.wid] & 8 != 0) {
                                if (var767 < 0 || var767 >= var36.wid || var780 + 1 < 0 || var780 + 1 >= var36.hei || var36.collisions[var767 + (var780 + 1) * var36.wid] & 1 != 0) {
                                    var48 = var767 >= 0 && var767 < var36.wid && var780 - 1 >= 0 && var780 - 1 < var36.hei && var36.collisions[var767 + (var780 - 1) * var36.wid] & 512 != 0;
                                } else {
                                    var48 = true;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = false;
                    }
                } else {
                    var48 = true;
                }
            } else {
                if (var723) {
                    if (arg0Owner2._level == null) {
                        var36 = null;
                    } else {
                        var36 = arg0Owner2._level.map;
                    }
                    if (var767 >= 0 && var767 < var36.wid && var780 >= 0 && var780 < var36.hei) {
                        if (var36.collisions[var767 + var780 * var36.wid] & 8 != 0) {
                            if (var767 < 0 || var767 >= var36.wid || var780 + 1 < 0 || var780 + 1 >= var36.hei || var36.collisions[var767 + (var780 + 1) * var36.wid] & 1 != 0) {
                                var48 = var767 >= 0 && var767 < var36.wid && var780 - 1 >= 0 && var780 - 1 < var36.hei && var36.collisions[var767 + (var780 - 1) * var36.wid] & 512 != 0;
                            } else {
                                var48 = true;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = false;
                    }
                } else {
                    var48 = false;
                }
            }
            if (!var48) {
                if (arg0Owner2._level == null) {
                    var891 = null;
                } else {
                    var891 = arg0Owner2._level.map;
                }
                var893 = cast(var32, Int);
                var896 = var767 + var780 * var891.wid;
                if (var896 >= var891.fastSpots.length) {
                    var50 = false;
                } else {
                    var51 = var891.fastSpots[var896];
                    if (var51 != null) {
                        if (var893 > 31) {
                            var904 = var51.high;
                        } else {
                            var904 = var51.low;
                        }
                        var50 = var904 & 1 << var893 != 0;
                    } else {
                        var50 = false;
                    }
                }
            } else {
                var50 = true;
            }
            if (var50) {
                if (arg0Owner2._level == null) {
                    var910 = null;
                } else {
                    var910 = arg0Owner2._level.map;
                }
                if (var789 >= 0 && var789 < var910.wid && var802 >= 0 && var802 < var910.hei) {
                    if (var789 < 0 || var789 >= var910.wid || var802 < 0 || var802 >= var910.hei || var910.collisions[var789 + var802 * var910.wid] & 1 != 0 && var910.collisions[var789 + var802 * var910.wid] & 4 == 0) {
                        if (var723) {
                            if (arg0Owner2._level == null) {
                                var46 = null;
                            } else {
                                var46 = arg0Owner2._level.map;
                            }
                            if (var789 >= 0 && var789 < var46.wid && var802 >= 0 && var802 < var46.hei) {
                                if (var46.collisions[var789 + var802 * var46.wid] & 8 != 0) {
                                    if (var789 < 0 || var789 >= var46.wid || var802 + 1 < 0 || var802 + 1 >= var46.hei || var46.collisions[var789 + (var802 + 1) * var46.wid] & 1 != 0) {
                                        var52 = var789 >= 0 && var789 < var46.wid && var802 - 1 >= 0 && var802 - 1 < var46.hei && var46.collisions[var789 + (var802 - 1) * var46.wid] & 512 != 0;
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    var52 = false;
                                }
                            } else {
                                var52 = false;
                            }
                        } else {
                            var52 = false;
                        }
                    } else {
                        var52 = true;
                    }
                } else {
                    if (var723) {
                        if (arg0Owner2._level == null) {
                            var46 = null;
                        } else {
                            var46 = arg0Owner2._level.map;
                        }
                        if (var789 >= 0 && var789 < var46.wid && var802 >= 0 && var802 < var46.hei) {
                            if (var46.collisions[var789 + var802 * var46.wid] & 8 != 0) {
                                if (var789 < 0 || var789 >= var46.wid || var802 + 1 < 0 || var802 + 1 >= var46.hei || var46.collisions[var789 + (var802 + 1) * var46.wid] & 1 != 0) {
                                    var52 = var789 >= 0 && var789 < var46.wid && var802 - 1 >= 0 && var802 - 1 < var46.hei && var46.collisions[var789 + (var802 - 1) * var46.wid] & 512 != 0;
                                } else {
                                    var52 = true;
                                }
                            } else {
                                var52 = false;
                            }
                        } else {
                            var52 = false;
                        }
                    } else {
                        var52 = false;
                    }
                }
                if (!var52) {
                    if (arg0Owner2._level == null) {
                        var1001 = null;
                    } else {
                        var1001 = arg0Owner2._level.map;
                    }
                    var1003 = cast(var32, Int);
                    var1006 = var789 + var802 * var1001.wid;
                    if (var1006 >= var1001.fastSpots.length) {
                        var53 = false;
                    } else {
                        var1011 = var1001.fastSpots[var1006];
                        if (var1011 != null) {
                            if (var1003 > 31) {
                                var1015 = var1011.high;
                            } else {
                                var1015 = var1011.low;
                            }
                            var53 = var1015 & 1 << var1003 != 0;
                        } else {
                            var53 = false;
                        }
                    }
                } else {
                    var53 = true;
                }
                var1020 = !var53;
            } else {
                var1020 = true;
            }
            if (var1020) {
                return false;
            }
            var var1023: Int = var802 - var780;
            var var1024: Int = var789 - var767;
            var var1026: Int = (var1023 < 0 ? -var1023 : var1023);
            var var1028: Int = (var1024 < 0 ? -var1024 : var1024);
            var var1029: Bool = var1026 > var1028;
            if (var1026 > var1028) {
                var803 = var780;
                var40 = var767;
                var41 = var802;
                var42 = var789;
            }
            if (var41 < var803) {
                var1030 = var803;
                var803 = var41;
                var41 = var1030;
                var1031 = var40;
                var40 = var42;
                var42 = var1031;
            }
            var var1032: Int = var41 - var803;
            var var1033: Int = var42 - var40;
            var var1035: Int = Math.floor((var42 - var40 < 0 ? -var1033 : var1033));
            var var1039: Int = Math.floor(var1032 / 2.0);
            var var57: Int = var40;
            var var58: Int = (var40 < var42 ? 1 : -1);
            var var1040: Bool = true;
            if (var1029) {
                var60 = var41 + 1;
                for (var1041 in var803...var60) {
                    if (var724._level == null) {
                        var1043 = null;
                    } else {
                        var1043 = var724._level.map;
                    }
                    if (var57 >= 0 && var57 < var1043.wid && var1041 >= 0 && var1041 < var1043.hei) {
                        if (var57 >= 0 && var57 < var1043.wid && var1041 >= 0 && var1041 < var1043.hei) {
                            wid2 = var1043.wid;
                            var1062 = var1043.collisions[var57 + var1041 * var1043.wid] & 1 != 0;
                        } else {
                            var1062 = true;
                        }
                        if (var1062) {
                            wid3 = var1043.wid;
                            if (var1043.collisions[var57 + var1041 * var1043.wid] & 4 == 0) {
                                if (var723) {
                                    if (var724._level == null) {
                                        var1076 = null;
                                    } else {
                                        var1076 = var724._level.map;
                                    }
                                    if (var57 >= 0 && var57 < var1076.wid && var1041 >= 0 && var1041 < var1076.hei) {
                                        if (var1076.collisions[var57 + var1041 * var1076.wid] & 8 != 0) {
                                            if (var57 < 0 || var57 >= var1076.wid || var1041 + 1 < 0 || var1041 + 1 >= var1076.hei || var1076.collisions[var57 + (var1041 + 1) * var1076.wid] & 1 != 0) {
                                                var66 = var57 >= 0 && var57 < var1076.wid && var1041 - 1 >= 0 && var1041 - 1 < var1076.hei && var1076.collisions[var57 + (var1041 - 1) * var1076.wid] & 512 != 0;
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                } else {
                                    var66 = false;
                                }
                            } else {
                                var66 = true;
                            }
                        } else {
                            var66 = true;
                        }
                    } else {
                        if (var723) {
                            if (var724._level == null) {
                                var1076 = null;
                            } else {
                                var1076 = var724._level.map;
                            }
                            if (var57 >= 0 && var57 < var1076.wid && var1041 >= 0 && var1041 < var1076.hei) {
                                if (var1076.collisions[var57 + var1041 * var1076.wid] & 8 != 0) {
                                    if (var57 < 0 || var57 >= var1076.wid || var1041 + 1 < 0 || var1041 + 1 >= var1076.hei || var1076.collisions[var57 + (var1041 + 1) * var1076.wid] & 1 != 0) {
                                        var66 = var57 >= 0 && var57 < var1076.wid && var1041 - 1 >= 0 && var1041 - 1 < var1076.hei && var1076.collisions[var57 + (var1041 - 1) * var1076.wid] & 512 != 0;
                                    } else {
                                        var66 = true;
                                    }
                                } else {
                                    var66 = false;
                                }
                            } else {
                                var66 = false;
                            }
                        } else {
                            var66 = false;
                        }
                    }
                    if (!var66) {
                        if (var724._level == null) {
                            var1130 = null;
                        } else {
                            var1130 = var724._level.map;
                        }
                        var1132 = cast(var32, Int);
                        wid4 = var1130.wid;
                        var1135 = var57 + var1041 * var1130.wid;
                        if (var1135 >= var1130.fastSpots.length) {
                            var68 = false;
                        } else {
                            fastSpots2 = var1130.fastSpots;
                            var1140 = var1130.fastSpots[var1135];
                            if (var1140 != null) {
                                if (var1132 > 31) {
                                    var1144 = var1140.high;
                                } else {
                                    var1144 = var1140.low;
                                }
                                var68 = var1144 & 1 << var1132 != 0;
                            } else {
                                var68 = false;
                            }
                        }
                    } else {
                        var68 = true;
                    }
                    if (!var68) {
                        var1040 = false;
                        break;
                    }
                    var1150 = var1039 - var1035;
                    var1039 = var1150;
                    if (var1150 < 0) {
                        var57 += var58;
                        var1039 += var1032;
                    }
                }
            } else {
                var1156 = var41 + 1;
                for (var1157 in var803...var1156) {
                    if (var724._level == null) {
                        var1159 = null;
                    } else {
                        var1159 = var724._level.map;
                    }
                    if (var1157 >= 0 && var1157 < var1159.wid && var57 >= 0 && var57 < var1159.hei) {
                        if (var1157 >= 0 && var1157 < var1159.wid && var57 >= 0 && var57 < var1159.hei) {
                            wid5 = var1159.wid;
                            var1181 = var1159.collisions[var1157 + var57 * var1159.wid] & 1 != 0;
                        } else {
                            var1181 = true;
                        }
                        if (var1181) {
                            wid6 = var1159.wid;
                            if (var1159.collisions[var1157 + var57 * var1159.wid] & 4 == 0) {
                                if (var723) {
                                    if (var724._level == null) {
                                        var1195 = null;
                                    } else {
                                        var1195 = var724._level.map;
                                    }
                                    if (var1157 >= 0 && var1157 < var1195.wid && var57 >= 0 && var57 < var1195.hei) {
                                        if (var1195.collisions[var1157 + var57 * var1195.wid] & 8 != 0) {
                                            if (var1157 < 0 || var1157 >= var1195.wid || var57 + 1 < 0 || var57 + 1 >= var1195.hei || var1195.collisions[var1157 + (var57 + 1) * var1195.wid] & 1 != 0) {
                                                var1250 = var1157 >= 0 && var1157 < var1195.wid && var57 - 1 >= 0 && var57 - 1 < var1195.hei && var1195.collisions[var1157 + (var57 - 1) * var1195.wid] & 512 != 0;
                                            } else {
                                                var1250 = true;
                                            }
                                        } else {
                                            var1250 = false;
                                        }
                                    } else {
                                        var1250 = false;
                                    }
                                } else {
                                    var1250 = false;
                                }
                            } else {
                                var1250 = true;
                            }
                        } else {
                            var1250 = true;
                        }
                    } else {
                        if (var723) {
                            if (var724._level == null) {
                                var1195 = null;
                            } else {
                                var1195 = var724._level.map;
                            }
                            if (var1157 >= 0 && var1157 < var1195.wid && var57 >= 0 && var57 < var1195.hei) {
                                if (var1195.collisions[var1157 + var57 * var1195.wid] & 8 != 0) {
                                    if (var1157 < 0 || var1157 >= var1195.wid || var57 + 1 < 0 || var57 + 1 >= var1195.hei || var1195.collisions[var1157 + (var57 + 1) * var1195.wid] & 1 != 0) {
                                        var1250 = var1157 >= 0 && var1157 < var1195.wid && var57 - 1 >= 0 && var57 - 1 < var1195.hei && var1195.collisions[var1157 + (var57 - 1) * var1195.wid] & 512 != 0;
                                    } else {
                                        var1250 = true;
                                    }
                                } else {
                                    var1250 = false;
                                }
                            } else {
                                var1250 = false;
                            }
                        } else {
                            var1250 = false;
                        }
                    }
                    if (!var1250) {
                        if (var724._level == null) {
                            var1252 = null;
                        } else {
                            var1252 = var724._level.map;
                        }
                        var1254 = cast(var32, Int);
                        wid7 = var1252.wid;
                        var1257 = var1157 + var57 * var1252.wid;
                        if (var1257 >= var1252.fastSpots.length) {
                            var1260 = false;
                        } else {
                            fastSpots3 = var1252.fastSpots;
                            var1263 = var1252.fastSpots[var1257];
                            if (var1263 != null) {
                                if (var1254 > 31) {
                                    var1267 = var1263.high;
                                } else {
                                    var1267 = var1263.low;
                                }
                                var1260 = var1267 & 1 << var1254 != 0;
                            } else {
                                var1260 = false;
                            }
                        }
                    } else {
                        var1260 = true;
                    }
                    if (!var1260) {
                        var1040 = false;
                        break;
                    }
                    var1273 = var1039 - var1035;
                    var1039 = var1273;
                    if (var1273 < 0) {
                        var57 += var58;
                        var1039 += var1032;
                    }
                }
            }
            return var1040;
        }
        var var1277: Int = var767;
        var var1278: Int = var780;
        var var1279: Int = var789;
        var var1280: Int = var802;
        if (var723) {
            var69 = arg0Owner2.isPositionEmptyWithoutOneWay;
        } else {
            var69 = arg0Owner2.isPositionEmpty;
        }
        if (var69(var767, var780) && var69(var789, var802)) {
            var var1284: Int = var802 - var780;
            var1285 = var789 - var767;
            var1287 = (var1284 < 0 ? -var1284 : var1284);
        } else {
            return false;
        }
        var var1289: Int = (var1285 < 0 ? -var1285 : var1285);
        var var1290: Bool = var1287 > var1289;
        if (var1287 > var1289) {
            var1277 = var780;
            var1278 = var767;
            var1279 = var802;
            var1280 = var789;
        }
        if (var1279 < var1277) {
            var var1291: Int = var1277;
            var1277 = var1279;
            var1279 = var1291;
            var var1292: Int = var1278;
            var1278 = var1280;
            var1280 = var1292;
        }
        var var1293: Int = var1279 - var1277;
        var var1294: Int = var1280 - var1278;
        var var1298: Int = Math.floor((var1280 - var1278 < 0 ? -var1294 : var1294));
        var var1302: Int = Math.floor(var1293 / 2.0);
        var var1303: Int = var1278;
        var var1304: Int = (var1278 < var1280 ? 1 : -1);
        var var1305: Bool = true;
        if (var1290) {
            var var1308: Int = var1279 + 1;
            for (var1309 in var1277...var1308) {
                if (!var69(var1303, var1309)) {
                    var1305 = false;
                    break;
                }
                var1312 = var1302 - var1298;
                var1302 = var1312;
                if (var1312 < 0) {
                    var1303 += var1304;
                    var1302 += var1293;
                }
            }
        } else {
            var var1318: Int = var1279 + 1;
            for (var1319 in var1277...var1318) {
                if (!var69(var1319, var1303)) {
                    var1305 = false;
                    break;
                }
                var1322 = var1302 - var1298;
                var1302 = var1322;
                if (var1322 < 0) {
                    var1303 += var1304;
                    var1302 += var1293;
                }
            }
        }
        return var1305;
    };
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var40: tool.Team = owner2._team;
            e = var40.opponentsIterator.reset(var40);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (canHit(e1)) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var44: Float = cast(inf.props.duration, Float) * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(1457520640)) {
                    var25 = true;
                } else {
                    var49 = Math.ffloor(var44 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(1457520640);
                    if (get2 == null || var49 >= get2.frames || !false) {
                        if (var49 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var49;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1457520640, var49);
                                e1Cd.fastCheck.set(1457520640, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var25 = false;
                }
                var67 = !var25;
            } else {
                var67 = false;
            }
            if (var67) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(7);
                atk.addTag(2);
                tool.atk.AttackUtils.hit(atk, e1);
                if (atk.isSuccess()) {
                    if (e1.life > 0 && !e1.destroyed) {
                        e1.bump(this.owner.dir * cast(inf.props.bump, Float), 0.0, null);
                    } else {
                        owner3 = this.owner;
                        var88 = this.owner.dir * cast(inf.props.bump, Float);
                        if (owner3.life > 0 && !owner3.destroyed) {
                            var93 = (var88 > 0.0 ? 1 : -1);
                            var102 = 0.5 + (owner3.dx + owner3.bdx + (var88 < 0.0 ? -var88 : var88)) * 5.0;
                            if (owner3.get_pf() == null) {
                                var104 = 0.0;
                            } else {
                                var108 = owner3.cx + owner3.xr;
                                if (var93 == -1) {
                                    var110 = owner3.get_pf().left;
                                } else {
                                    pf = owner3.get_pf();
                                    var110 = pf.left + pf.wid - 1 + 1;
                                }
                                var117 = var108 - var110;
                                var104 = (var117 < 0.0 ? -var117 : var117);
                            }
                            if (var102 < var104) {
                                owner3.bump(var88, 0.0, true);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var otherPlaying: Bool;
        var anim: AnimManager;
        var var37: AnimManager;
        var var79: Bool;
        var spr2: HSprite;
        var spr3: HSprite;
        var owner2: en.Hero;
        var var104: Float;
        var owner3: en.Hero;
        var var119: Float;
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
            otherPlaying = weapon != null && weapon != this && weapon.get_curSkill().chargeF > 0.0;
        }
        if (this.spr.visible) {
            if (this.cinf != null && !otherPlaying1) {
                anim = this.owner.spr.get_anim();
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
                    spr2 = this.spr;
                    spr2.posChanged = true;
                    spr2.scaleX = this.owner.dir;
                    spr3 = this.spr;
                    owner2 = this.owner;
                    var104 = (owner2.cx + owner2.xr) * 24.0 + cast(this.cinf.fxProps.fxOffset[0], Float) * this.owner.dir;
                    owner3 = this.owner;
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
        var owner3: en.Hero;
        var var13: Bool;
        var dir: Int;
        var owner4: en.Hero;
        var owner2: en.Hero;
        var var50: Int;
        var owner5: en.Hero;
        if (this.owner.cd.fastCheck.exists(1241513984 | (this.item.permanentId & 2097151))) {
            if (this.hookX != null && Math.abs(this.owner.cx - cast(this.hookX, Float)) > 1.0) {
                owner3 = this.owner;
                var13 = Math.abs((owner3.cx + owner3.xr) * 24.0 - this.lastX) > 5.0;
            } else {
                var13 = false;
            }
            if (var13) {
                dir = (cast(this.hookX, Float) < this.owner.cx ? -1 : 1);
                owner4 = this.owner;
                this.lastX = (owner4.cx + owner4.xr) * 24.0;
                owner2 = this.owner;
                var50 = (dir >= 0 ? 1 : -1);
                if (owner2.onDirChange != null && owner2.dir != var50) {
                    owner2.onDirChange(var50);
                }
                owner2.dir = var50;
                this.owner.dx = dir * cast(this.itemInf.props.speed, Float);
                this.owner.dy = 0.0;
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
        var cdInst: tool.Cooldown.CdInst;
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
            var var64: Float = Math.ffloor(cast(this.wInfos.strikeChain[2].props.duration2, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(var52);
            if (get3 == null || var64 >= get3.frames || !false) {
                if (var64 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var64;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var52, var64);
                        ownerCd2.fastCheck.set(var52, cdInst);
                        ownerCd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function pullOwnerTo(hookX: Int, canChainWithCrit: Bool): Void {
        var var16: LevelMap;
        var var67: LevelMap;
        var cx2: Int;
        var var70: Int;
        var yr2: Float;
        var var20: LevelMap;
        var groundYr: Float;
        var var29: Bool;
        var var94: LevelMap;
        var var96: Int;
        var var97: Int;
        var cdInst: tool.Cooldown.CdInst;
        var dir: Int = (hookX < this.owner.cx ? -1 : 1);
        var owner3: en.Hero = this.owner;
        this.lastX = (owner3.cx + owner3.xr) * 24.0 - 6 * dir;
        this.hookX = (hookX : Float);
        var t: Float = 1.0 / cast(this.itemInf.props.speed, Float);
        var owner2: en.Hero = this.owner;
        if (owner2._level != null) {
            if (owner2._level == null) {
                var16 = null;
            } else {
                var16 = owner2._level.map;
            }
            if (var16 != null) {
                if (owner2._level == null) {
                    var67 = null;
                } else {
                    var67 = owner2._level.map;
                }
                cx2 = owner2.cx;
                var70 = owner2.cy + 1;
                if (cx2 < 0 || cx2 >= var67.wid || var70 < 0 || var70 >= var67.hei || var67.collisions[cx2 + var70 * var67.wid] & 1 != 0) {
                    yr2 = owner2.yr;
                    if (owner2._level == null) {
                        var20 = null;
                    } else {
                        var20 = owner2._level.map;
                    }
                    groundYr = var20.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                    if (yr2 >= groundYr && owner2.dy == 0.0) {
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
            this.owner.setAffectS(4, t, 0.0, null);
        }
        this.owner.setAffectS(5, t, 0.0, null);
        var anim: AnimManager = this.owner.spr.get_anim();
        if (60.0 * t > 0.0) {
            anim.play("PullTentacleWhip", null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = 60.0 * t;
            }
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var137: Int = 1241513984 | (this.item.permanentId & 2097151);
        var var145: Float = Math.ffloor(t * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(var137);
        if (get2 == null || var145 >= get2.frames || !false) {
            if (var145 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var145;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var137, var145);
                    ownerCd.fastCheck.set(var137, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        if (canChainWithCrit) {
            super.setCritFeedback(t + cast(super.get_curSkillInf().props.duration, Float));
        }
    }

    public static function __anon_10341(var0: (Void -> Bool)): Void {
        var0();
    }

    public static function __anon_36269(cinf: __ClosureCtx_23173, this_: Entity): Void {
        var var28: (Void -> Void);
        var var83: Float;
        var var84: Float;
        var var88: Float;
        var var36: Float;
        var owner2: en.Hero;
        var var41: LevelMap;
        var var109: LevelMap;
        var cx2: Int;
        var var113: Int;
        var yr2: Float;
        var var44: LevelMap;
        var var50: Bool;
        var var138: LevelMap;
        var var140: Int;
        var var141: Int;
        var var156: Bool;
        var owner4: en.Hero;
        var var162: LevelMap;
        var var165: LevelMap;
        var cx3: Int;
        var var170: Int;
        var yr3: Float;
        var var190: LevelMap;
        var var224: Bool;
        var var204: LevelMap;
        var var206: Int;
        var var207: Int;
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
        var28 = var27;
        setPlayRatio2.onEnd(var28);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).playHitSfx(null, null, false, null, null);
        if (Std.is(this_, en.Mob)) {
            var owner3: en.Hero = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner;
            if (this_ == null) {
                var83 = 99999.0;
            } else {
                if (this_ == null) {
                    var84 = 99999.0;
                } else {
                    var88 = owner3.cx + owner3.xr - (this_.cx + this_.xr);
                    var36 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (this_.cy + this_.yr - 0.020833333333333332 * this_.hei);
                    var84 = var88 * var88 + var36 * var36;
                }
                var83 = Math.sqrt(var84);
            }
            var var33: Float = cast((switch (cinf) { case __ClosureCtx_23173.Ctx(__param, _): __param; }).props.limit, Float);
            if (!(var33 < var83)) {
                owner2 = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner;
                if (owner2._level != null) {
                    if (owner2._level == null) {
                        var41 = null;
                    } else {
                        var41 = owner2._level.map;
                    }
                    if (var41 != null) {
                        if (owner2._level == null) {
                            var109 = null;
                        } else {
                            var109 = owner2._level.map;
                        }
                        cx2 = owner2.cx;
                        var113 = owner2.cy + 1;
                        if (cx2 < 0 || cx2 >= var109.wid || var113 < 0 || var113 >= var109.hei || var109.collisions[cx2 + var113 * var109.wid] & 1 != 0) {
                            yr2 = owner2.yr;
                            if (owner2._level == null) {
                                var44 = null;
                            } else {
                                var44 = owner2._level.map;
                            }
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
                owner4 = (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).owner;
                if (owner4._level != null) {
                    if (owner4._level == null) {
                        var162 = null;
                    } else {
                        var162 = owner4._level.map;
                    }
                    if (var162 != null) {
                        if (owner4._level == null) {
                            var165 = null;
                        } else {
                            var165 = owner4._level.map;
                        }
                        cx3 = owner4.cx;
                        var170 = owner4.cy + 1;
                        if (cx3 < 0 || cx3 >= var165.wid || var170 < 0 || var170 >= var165.hei || var165.collisions[cx3 + var170 * var165.wid] & 1 != 0) {
                            yr3 = owner4.yr;
                            if (owner4._level == null) {
                                var190 = null;
                            } else {
                                var190 = owner4._level.map;
                            }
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
        var var27: (Void -> Void);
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
        var var24: (Void -> Void);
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
        var24 = var23;
        play2.onEnd(var24);
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).anticipateNext = false;
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain.destroyed = true;
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).chain = null;
        (switch (cinf) { case __ClosureCtx_23173.Ctx(_, __param): __param; }).cancelChain();
    }

    public static function __anon_36278(nrmShader: __ClosureCtx_23181): Void {
        var curPage: Int;
        var normalMapFromSprite: h3d.mat.Texture;
        if ((switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr != null && (switch (nrmShader) { case __ClosureCtx_23181.Ctx(__param, _): __param; }) != null) {
            var spr2: HSprite = (switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr;
            if (spr2.frameData != null) {
                curPage = (switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr.frameData.page;
                normalMapFromSprite = (switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr.lib.getNormalMapFromSprite((switch (nrmShader) { case __ClosureCtx_23181.Ctx(_, __param): __param; }).spr);
                (switch (nrmShader) { case __ClosureCtx_23181.Ctx(__param, _): __param; }).texture__ = normalMapFromSprite;
            }
        }
    }
}
