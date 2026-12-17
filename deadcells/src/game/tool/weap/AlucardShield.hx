// This file has been completely decompiled.
package tool.weap;

import level.ItemGen;
import level.Platform;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;

enum __ClosureCtx_22679 {
    Ctx(arg0: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, arg1: Null<Float>, arg2: Array<Dynamic>, arg3: tool.weap.AlucardShield);
}

class AlucardShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        var var13: Null<Int>;
        var itemGen: ItemGen;
        var newItem: tool.InventItem;
        var var30: Null<Float>;
        var var32: Null<Float>;
        var owner3: en.Hero;
        var owner2: en.Hero;
        var tile: h2d.Tile;
        super(o, i);
        var game: pr.Game = pr.Game.ME;
        if (game != null && game.curLevel != null && game.user != null && this.item.hasAffix("FullSet")) {
            var gameData: tool.GameData = game.data;
            if (gameData.gameFlags.exists("AlucardFullSet")) {
                var13 = gameData.gameFlags.get("AlucardFullSet");
            } else {
                var13 = 0;
            }
            if (var13 == 0) {
                itemGen = new ItemGen(game.curLevel.map.seed, game.isScoring());
                newItem = tool.InventItem.fromItem("TPSword", this.item.getRawItemLevel());
                itemGen.generateStats(newItem, game.user, this.item.getUpgradeLevel(), true, false, false, 0, null);
                itemGen.finalizeLegendary(newItem);
                var30 = 0.3;
                var32 = cast 2;
                if (var32 == null) {
                    var32 = 0.1;
                }
                if (var30 == null) {
                    var30 = 0.35;
                }
                this.owner._level.fx.customMask(15843890, cast(var30, Float), 0.04, cast(var32, Float), cast(var32, Float) * 1.5, null);
                owner3 = this.owner;
                owner2 = this.owner;
                this.owner._level.fx.dust((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 15843890);
                (new en.inter.ItemDrop(game.curLevel, this.owner.cx, this.owner.cy, newItem, false, false)).init();
                game.data.gameFlags.set("AlucardFullSet", 1);
            }
        }
        if (HUD.ME != null) {
            var tpSword: tool.Cooldown.Weapon = this.owner.weaponsManager.findItemKindInMain("TPSword");
            if (this.owner.inventory.getBackpackWeapon() != this.item && tpSword != null) {
                tile = Assets.ui.getTile("skillSlotAlucard", 0, (null : libs.heaps.slib.TileFlipMode));
                HUD.ME.setCustomWeaponsFg(tile);
            } else {
                HUD.ME.setCustomWeaponsFg(null);
            }
        }
    }

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
        var chargeS: Float = chainInf.charge;
        var partialPct: Float = this.item.getShieldAbsorb();
        var animDurationMultiplier: Null<Float> = chainInf.props.duration;
        var totalParryDurationS: Null<Float> = chainInf.props.duration2;
        var playedAnim: Array<Dynamic> = [false];
        s.dynOnChargeStart = () -> {
        var var1: Array<Dynamic> = playedAnim;
        var1[0] = false;
        if (this.get_cycle() != 2 && this.get_cycle() != 5) {
            this.parryForS(cast(totalParryDurationS, Float));
        }
        return;
    };
        s.dynOnCharging = function(__lam0: Float): Void { __anon_36153(__ClosureCtx_22679.Ctx(chainInf, animDurationMultiplier, playedAnim, this), __lam0); };
        s.dynOnAttackAnim = __anon_36154;
        s.dynOnInterrupt = function(r: Float) {
        if (pr.Game.ME == null) {
            return;
        }
        this.owner.removeAllAffects(96);
    };
    }

    public function parryForS(durationS: Float): Void {
        this.parriedSomething = false;
        this.owner.setAffectS(96, durationS, this.owner.getRelevantTierFor(this.item), null);
        this.owner.lastParryShield = this;
        this.owner._level.fx.shieldParryStart(this.owner, 4480637, null);
        super.onShieldStartParry();
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var fxId: String;
        var var14: Float;
        var var15: Float;
        var var22: Array<Int>;
        var hasAlucardSword: Bool = this.owner.weaponsManager.hasInMain(tool.weap.TPSword);
        if (super.get_cycle() < 3 && hasAlucardSword) {
            fxId = cinf.props.hitFx;
        } else {
            fxId = cinf.fxId;
        }
        if (fxId != null) {
            if (cinf.animSpd == null) {
                var14 = 1.0;
            } else {
                var15 = cast(cinf.animSpd, Float);
                var14 = (var15 < 0.0 ? -var15 : var15);
            }
            var fx2: Fx = this.owner._level.fx;
            var owner2: en.Hero = this.owner;
            var15 = var14 * super.get_curSkill().getCastSpeed();
            if (cinf.fxProps != null) {
                var22 = cinf.fxProps.fxOffset;
            } else {
                var22 = null;
            }
            this.lastFx = fx2.playWeaponFx(owner2, fxId, var15, var22, null, null);
        }
        if (super.get_cycle() == 2 || super.get_cycle() == 5) {
            this.parryForS(cast(cinf.props.duration2, Float));
        }
    }

    public override function onExecute(): Bool {
        var var56: Float;
        var var60: Float;
        var var62: Int;
        var pf: Platform;
        var var69: Float;
        var var96: Int;
        var var106: Float;
        var var109: Float;
        var var113: Float;
        var var116: Int;
        var pf2: Platform;
        var var125: Float;
        var var147: Int;
        var var157: Float;
        var var160: Float;
        var var164: Float;
        var var167: Int;
        var pf3: Platform;
        var var176: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var210: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        super.playReleaseSfx(null, null, false, null, null);
        var owner2: en.Hero = this.owner;
        var var43: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var46: Int = (var43 > 0.0 ? 1 : -1);
            var var54: Float = 0.5 + (owner2.dx + owner2.bdx + (var43 < 0.0 ? -var43 : var43)) * 5.0;
            if (owner2.get_pf() == null) {
                var56 = 0.0;
            } else {
                var60 = owner2.cx + owner2.xr;
                if (var46 == -1) {
                    var62 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var62 = pf.left + pf.wid - 1 + 1;
                }
                var69 = var60 - var62;
                var56 = (var69 < 0.0 ? -var69 : var69);
            }
            if (var54 < var56) {
                owner2.bump(var43, 0.0, true);
            }
        }
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 1:
                this.owner._level.viewport.shakeS(0.4, 0.25, 0.2);
                this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
                var owner3: en.Hero = this.owner;
                var var91: Float = 0.2 * this.owner.dir;
                if (owner3.life > 0 && !owner3.destroyed) {
                    var96 = (var91 > 0.0 ? 1 : -1);
                    var106 = 0.5 + (owner3.dx + owner3.bdx + (var91 < 0.0 ? -var91 : var91)) * 5.0;
                    if (owner3.get_pf() == null) {
                        var109 = 0.0;
                    } else {
                        var113 = owner3.cx + owner3.xr;
                        if (var96 == -1) {
                            var116 = owner3.get_pf().left;
                        } else {
                            pf2 = owner3.get_pf();
                            var116 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var125 = var113 - var116;
                        var109 = (var125 < 0.0 ? -var125 : var125);
                    }
                    if (var106 < var109) {
                        owner3.bump(var91, 0.0, true);
                    }
                }
            case 2:
                this.owner._level.viewport.shakeS(0.3, 0.6, 0.3);
            case 4:
                var owner4: en.Hero = this.owner;
                var var142: Float = 0.2 * this.owner.dir;
                if (owner4.life > 0 && !owner4.destroyed) {
                    var147 = (var142 > 0.0 ? 1 : -1);
                    var157 = 0.5 + (owner4.dx + owner4.bdx + (var142 < 0.0 ? -var142 : var142)) * 5.0;
                    if (owner4.get_pf() == null) {
                        var160 = 0.0;
                    } else {
                        var164 = owner4.cx + owner4.xr;
                        if (var147 == -1) {
                            var167 = owner4.get_pf().left;
                        } else {
                            pf3 = owner4.get_pf();
                            var167 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var176 = var164 - var167;
                        var160 = (var176 < 0.0 ? -var176 : var176);
                    }
                    if (var157 < var160) {
                        owner4.bump(var142, 0.0, true);
                    }
                }
                this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
                this.owner._level.viewport.shakeS(0.6, 0.4, 0.25);
            case 5:
                this.owner._level.viewport.shakeS(0.4, 0.9, 0.4);
        }
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        if (owner5._team == null) {
            e = null;
        } else {
            var var203: tool.Team = owner5._team;
            e = var203.opponentsIterator.reset(var203);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, super.get_cycle());
                anyHit = true;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item.hasTag("LongerComboWindow")) {
            var210 = 1.5;
        } else {
            var210 = cast 1;
        }
        var var218: Float = Math.ffloor(var210 * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1325400064);
        if (get2 == null || !(var218 < get2.frames) || !false) {
            if (var218 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var218;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1325400064, var218);
                    cd2.fastCheck.set(1325400064, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1346371584) || _cycle >= 3);
        atk.addTag(30);
        tool.atk.AttackUtils.hit(atk, e);
        if (this.isLastCycle()) {
            e.bump(this.owner.dir * 0.1, -0.15, null);
        }
    }

    public override function isLastCycle(): Bool {
        return super.isLastCycle() || super.get_cycle() == 2;
    }

    public override function onShieldEndParry(): Void {
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onShieldBlock(sourceAtk, fullParry);
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var25: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1346371584);
        if (get2 != null && var25 < get2.frames && false) {} else {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1346371584, var25);
                    ownerCd.fastCheck.set(1346371584, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function counterGrenade(source: en.Grenade): Void {
        var repelled: Array<Entity> = cast source.counter(this.item, this.owner.getRelevantTierFor(this.item));
        for (e in repelled) {
            e.addAllAffixesFrom(this.item);
        }
        this.onShieldBlock(null, true);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.inventory.getBackpackWeapon() == this.item || super.hasCycleLossCD() || super.get_cycle() > 0) {
            return;
        }
        var tpSword: tool.Cooldown.Weapon = this.owner.weaponsManager.findInMain(tool.weap.TPSword);
        if (tpSword != null && tpSword.cd.fastCheck.exists(1325400064)) {
            super.set_cycle(3);
            super.setCycleLossCD();
        }
    }

    public override function postUpdate(): Void {
        var var44: Float;
        var var50: Float;
        var animId: String;
        var var27: LibGroup;
        var var32: AnimInstance;
        var var68: Float;
        var var71: Float;
        super.postUpdate();
        if (this.owner.inventory.getBackpackWeapon() == this.item) {
            return;
        }
        if ((super.get_cycle() == 0 || super.get_cycle() == 3) && this.parriedSomething && 0.0 < super.get_curSkill().chargeF && this.owner.weaponsManager.hasButtonPressedForWeapon(this)) {
            var curSkill2: tool.Weapon.WeaponSkill = super.get_curSkill();
            if (curSkill2.chargeF > 0.0) {
                var44 = curSkill2.chargeF - curSkill2.secToFrames(-0.2);
                curSkill2.chargeF = (var44 > 1.0 ? var44 : 1.0);
            }
            var curSkill3: tool.Weapon.WeaponSkill = super.get_curSkill();
            if (curSkill3.chargeF > 0.0) {
                var50 = curSkill3.framesToSec(curSkill3.chargeF);
            } else {
                var50 = 0.0;
            }
            this.parryForS(var50);
            var hasAlucardSword: Bool = this.owner.weaponsManager.hasInMain(tool.weap.TPSword);
            if (super.get_cycle() < 3 && hasAlucardSword) {
                animId = super.get_curSkillInf().props.altAnim;
            } else {
                animId = super.get_curSkillInf().animId;
            }
            var play2: AnimManager = this.owner.spr.get_anim().play(animId, null, null);
            var sprLib: SpriteLib = this.owner.spr.lib;
            if (animId == null) {
                var27 = sprLib.currentGroup;
            } else {
                var27 = sprLib.groups.get(animId);
            }
            var animLength: Int = var27.anim.length;
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            if (!play2.destroyed && play2.stack.length > 0) {
                var32 = play2.stack[play2.stack.length - 1];
                var68 = animLength;
                if (curSkill.chargeF > 0.0) {
                    var71 = curSkill.chargeF;
                } else {
                    var71 = 0.0;
                }
                var32.speed = var68 / (var71 * 0.5);
            }
        }
    }

    public static function __anon_36153(chainInf: __ClosureCtx_22679, animDurationMultiplier: Float): Void {
        var animId: String;
        var var22: LibGroup;
        var var25: AnimInstance;
        var animLength: Int;
        var var53: Float;
        var var6: Bool = (switch (chainInf) { case __ClosureCtx_22679.Ctx(_, _, __param, _): __param; })[0];
        if (!var6) {
            var hasAlucardSword: Bool = (switch (chainInf) { case __ClosureCtx_22679.Ctx(_, _, _, __param): __param; }).owner.weaponsManager.hasInMain(tool.weap.TPSword);
            if ((switch (chainInf) { case __ClosureCtx_22679.Ctx(_, _, _, __param): __param; }).get_cycle() < 3 && hasAlucardSword) {
                animId = (switch (chainInf) { case __ClosureCtx_22679.Ctx(__param, _, _, _): __param; }).props.altAnim;
            } else {
                animId = (switch (chainInf) { case __ClosureCtx_22679.Ctx(__param, _, _, _): __param; }).animId;
            }
            var play2: AnimManager = (switch (chainInf) { case __ClosureCtx_22679.Ctx(_, _, _, __param): __param; }).owner.spr.get_anim().play(animId, null, null);
            var sprLib: SpriteLib = (switch (chainInf) { case __ClosureCtx_22679.Ctx(_, _, _, __param): __param; }).owner.spr.lib;
            if (animId == null) {
                var22 = sprLib.currentGroup;
            } else {
                var22 = sprLib.groups.get(animId);
            }
            if (!play2.destroyed && play2.stack.length > 0) {
                var25 = play2.stack[play2.stack.length - 1];
                animLength = var22.anim.length;
                var53 = cast((switch (chainInf) { case __ClosureCtx_22679.Ctx(_, __param, _, _): __param; }), Float) * 30.0;
                var25.speed = animLength / var53;
            }
            var var55: Array<Dynamic> = (switch (chainInf) { case __ClosureCtx_22679.Ctx(_, _, __param, _): __param; });
            var55[0] = true;
        }
    }

    public static function __anon_36154(): Void {
    }
}
