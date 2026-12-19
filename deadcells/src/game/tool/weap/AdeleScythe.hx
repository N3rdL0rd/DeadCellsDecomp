// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import tool.weap.SprData;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class AdeleScythe extends tool.Cooldown.Weapon {
    public var delayer: Delayer;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner._level.levelSignals.bossTryToPreventDeath.add(this.onBossPreventDeath, null, null, null);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
        this.delayer = new Delayer(60.0);
    }

    public static function isExclude(mob: en.Mob): Bool {
        var var8: Bool;
        if (!mob.isTrashMob()) {
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            var8 = mob._infos.genTags & (cast 1 : Int) << 2 != 0;
        } else {
            var8 = true;
        }
        var var14: Bool;
        if (!var8) {
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            var14 = cast(mob._infos.props.cannotChangeDir, Bool);
        } else {
            var14 = true;
        }
        if (var14) {
            return true;
        }
        return false;
    }

    public static function createGhost(mob: en.Mob, item: tool.InventItem): Void {
        if (!(mob != null && mob._level != null && mob._level.fx != null && mob._level.game != null) || tool.weap.AdeleScythe.isExclude(mob)) {
            return;
        }
        var lvl: pr.Level = mob._level;
        lvl.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/purpleDLC_scytheGhost_spawn.wav", hxd.res.Sound) : hxd.res.Sound), (mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5, null, null, null);
        var var22: Null<Int> = 1;
        var var23: Null<Bool> = true;
        if (var23 == null) {
            var23 = false;
        }
        if (var22 == null) {
            var22 = 99999;
        }
        var p: HSprite = new HSprite(Assets.fxWeapon, "FXghostTransformation", 0, null);
        if (null != null) {
            null.addChild(p);
        }
        var pPivot: SpritePivot = p.pivot;
        pPivot.centerFactorX = 0.0;
        pPivot.centerFactorY = 0.0;
        pPivot.usingFactor = true;
        pPivot.isUndefined = false;
        if (null != null) {
            p.smooth = null;
        }
        p.get_anim().play("FXghostTransformation", var22, null);
        if (cast(var23, Bool)) {
            p.get_anim().killAfterPlay();
        }
        var pPivot2: SpritePivot = p.pivot;
        pPivot2.centerFactorX = 0.5;
        pPivot2.centerFactorY = 0.5;
        pPivot2.usingFactor = true;
        pPivot2.isUndefined = false;
        var anim: AnimManager = p.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.5;
        }
        p.get_anim().killAfterPlay();
        var var92: Float = mob.cx + mob.xr;
        p.posChanged = true;
        p.x = var92 * 24.0;
        var var105: Float = (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5;
        p.posChanged = true;
        p.y = var105;
        lvl.scroller.addChildAt(p, Const.DP_ROOM_BACK_FX);
        var sprData: SprData = new SprData();
        sprData.mob = mob;
        sprData.lib = mob.spr.lib;
        sprData.pivotY = mob.spr.pivot.centerFactorY;
        sprData.stateAnims = mob.spr.get_anim().stateAnims;
        lvl.delayer.addF(null, () -> {
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        lvl.viewport.shakeS(0.45, 0.45, 0.2);
        var tier: Int = lvl.game.hero.getRelevantTierFor(item);
        var ghost: en.pet.AdeleScytheGhost = new en.pet.AdeleScytheGhost(lvl, mob.cx, mob.cy, tier, tier, lvl.game.hero, item, sprData);
        ghost.init();
        var var37: Int = (mob.dir >= 0 ? 1 : -1);
        if (ghost.onDirChange != null && ghost.dir != var37) {
            ghost.onDirChange(var37);
        }
        ghost.dir = var37;
        ghost.setPosPixel((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - 1.0);
        ghost.set_sprAlpha(0.0);
        var ghostTw: Tweenie = ghost.tw;
        var var20: (Void -> Dynamic) = () -> ghost.sprAlpha;
        if (var20 == null) {
            var21 = null;
        } else {
            var21 = () -> __anon_6276(var20);
        }
        var var22: ((Dynamic) -> Void) = (_setV) -> ghost.set_sprAlpha(cast(_setV, Float));
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = (__lam0: Float) -> __anon_6278(var22, __lam0);
        }
        var _tween: Tween = Tweenie.inlineL357(ghostTw, var21, var23, cast 0, 0.85, 300.0);
        return;
    }, 22.0);
    }

    public override function onExecute(): Bool {
        var var84: Float;
        var var88: Float;
        var var90: Int;
        var pf: Platform;
        var var95: Float;
        var delayer2: Delayer;
        var var106: String;
        var var36: (Void -> Void);
        var var107: Float;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var delayer3: Delayer;
        var checkAreahit2: ((Entity, Int) -> Void);
        var cycle2: Int;
        var var131: String;
        var var132: (Void -> Void);
        var var133: Float;
        var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        super.onExecute();
        super.playReleaseSfx(null, null, false, null, null);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                this.owner._level.viewport.bumpDir(this.owner.dir, 1.3);
            case 1:
                this.owner._level.viewport.shakeS(0.3, 0.3, 0.2);
            case 2:
                this.owner._level.viewport.shakeS(0.65, 0.65, 0.2);
            case 3:
                this.owner._level.viewport.shakeS(0.4, 0.4, 0.2);
        }
        var owner2: en.Hero = this.owner;
        var var70: Float = (super.isLastCycle() ? 0.25 : 0.15) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var74: Int = (var70 > 0.0 ? 1 : -1);
            var var82: Float = 0.5 + (owner2.dx + owner2.bdx + (var70 < 0.0 ? -var70 : var70)) * 5.0;
            if (owner2.get_pf() == null) {
                var84 = 0.0;
            } else {
                var88 = owner2.cx + owner2.xr;
                if (var74 == -1) {
                    var90 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var90 = pf.left + pf.wid - 1 + 1;
                }
                var95 = var88 - var90;
                var84 = (var95 < 0.0 ? -var95 : var95);
            }
            if (var82 < var84) {
                owner2.bump(var70, 0.0, true);
            }
        }
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        if (super.get_cycle() == 3) {
            var var105: Int = cast(super.get_curSkillInf().props.count, Int) + 1;
            for (i in 1...var105) {
                delayer2 = this.delayer;
                var106 = "scythe_atk_Shake" + i;
                var36 = () -> this.owner._level.viewport.shakeS(0.4, 0.4, 0.2);
                var107 = i;
                curSkillInf = super.get_curSkillInf();
                props2 = curSkillInf.props;
                delayer2.addF(var106, var36, var107 * cast(curSkillInf.props.tick, Float));
            }
        }
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var114: tool.Team = owner3._team;
            e = var114.opponentsIterator.reset(var114);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.get_cycle() == 3) {
                var var125: Int = cast(super.get_curSkillInf().props.count, Int) + 1;
                for (i in 1...var125) {
                    delayer3 = this.delayer;
                    checkAreahit2 = this.checkAreahit;
                    cycle2 = super.get_cycle();
                    var131 = "scythe_atk" + i;
                    var132 = () -> checkAreahit2(e1, cycle2);
                    var133 = i;
                    curSkillInf2 = super.get_curSkillInf();
                    props3 = curSkillInf2.props;
                    delayer3.addF(var131, var132, var133 * cast(curSkillInf2.props.tick, Float));
                }
            }
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if ((atk.sourceWeapon == this || atk.sourceItem == this.item) && Std.is(target, en.Mob) && !Std.is(target, en.mob.Boss) && target.life <= 0 && !atk.hasTag(14)) {
            tool.weap.AdeleScythe.createGhost((cast target : en.Mob), this.item);
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        Splatter.singleHeavy(e);
        if (_cycle != -1) {
            super.incrementCycle();
        }
        if (super.get_cycle() != 3 && _cycle == -1) {
            var owner2: en.Hero = this.owner;
            var var25: Int;
            if (e == null) {
                var25 = owner2.dir;
            } else {
                var25 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
            }
            var var37: Float = var25 * 0.15;
            if (e.life > 0 && !e.destroyed) {
                var var41: Int;
                var41 = (var37 > 0.0 ? 1 : -1);
                var var49: Float;
                var49 = 0.5 + (e.dx + e.bdx + (var37 < 0.0 ? -var37 : var37)) * 5.0;
                var var51: Float;
                if (e.get_pf() == null) {
                    var51 = 0.0;
                } else {
                    var var55: Float;
                    var55 = e.cx + e.xr;
                    var var57: Int;
                    if (var41 == -1) {
                        var57 = e.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = e.get_pf();
                        var57 = pf.left + pf.wid - 1 + 1;
                    }
                    var var64: Float;
                    var64 = var55 - var57;
                    var51 = (var64 < 0.0 ? -var64 : var64);
                }
                if (var49 < var51) {
                    e.bump(var37, 0.0, true);
                }
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnAttackAnim(s, cinf);
        if (super.get_cycle() == 3) {
            this.lastFx = this.owner._level.fx.playWeaponFx(this.owner, "FXAtkReaperToolD", cinf.animSpd, null, null, null);
        }
    }

    public function checkAreahit(e: Entity, previousCycle: Int): Void {
        if (this.destroyed || this.owner == null || this.owner.destroyed || this.owner.isUnconscious() || pr.Game.ME.hasCinematic()) {
            return;
        }
        var cInfos: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = this.wInfos.strikeChain[previousCycle];
        var a: tool.Area = new tool.Area(0.5 * cInfos.area.width * 24.0, null);
        a.setRelativePos(this.owner, a.widPx * 0.5 + cInfos.area.offsetCaseX * 24.0, cInfos.area.offsetCaseY * 24.0);
        if (ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(a, null);
        }
        var var113: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            var113 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var113 = false;
        }
        var var117: Bool;
        if (var113) {
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (a.isCircle) {
                        var var120: Float;
                        if (a.relativeTo == null) {
                            var120 = a.x;
                        } else {
                            var aRelativeTo: Entity;
                            aRelativeTo = a.relativeTo;
                            var120 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var var34: Bool;
                        if (var120 >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var149: Float;
                            if (a.relativeTo == null) {
                                var149 = a.x;
                            } else {
                                var aRelativeTo2: Entity;
                                aRelativeTo2 = a.relativeTo;
                                var149 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var34 = var149 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var34 = false;
                        }
                        var var36: Bool;
                        if (var34) {
                            var var180: Float;
                            if (a.relativeTo == null) {
                                var180 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo3: Entity;
                                    aRelativeTo3 = a.relativeTo;
                                    var180 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo4: Entity;
                                    aRelativeTo4 = a.relativeTo;
                                    var180 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                }
                            }
                            var36 = var180 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var36 = false;
                        }
                        if (var36) {
                            var var240: Float;
                            if (a.relativeTo == null) {
                                var240 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo5: Entity;
                                    aRelativeTo5 = a.relativeTo;
                                    var240 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo6: Entity;
                                    aRelativeTo6 = a.relativeTo;
                                    var240 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                }
                            }
                            var117 = var240 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var117 = false;
                        }
                    } else {
                        var var302: Float;
                        if (a.relativeTo == null) {
                            var302 = a.x;
                        } else {
                            var aRelativeTo7: Entity;
                            aRelativeTo7 = a.relativeTo;
                            var302 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var var353: Bool;
                        if (var302 >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx * 0.5) {
                            var var328: Float;
                            if (a.relativeTo == null) {
                                var328 = a.x;
                            } else {
                                var aRelativeTo8: Entity;
                                aRelativeTo8 = a.relativeTo;
                                var328 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var353 = var328 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx * 0.5;
                        } else {
                            var353 = false;
                        }
                        var var408: Bool;
                        if (var353) {
                            var var355: Float;
                            if (a.relativeTo == null) {
                                var355 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo9: Entity;
                                    aRelativeTo9 = a.relativeTo;
                                    var355 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo10: Entity;
                                    aRelativeTo10 = a.relativeTo;
                                    var355 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                }
                            }
                            var408 = var355 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.heiPx * 0.5;
                        } else {
                            var408 = false;
                        }
                        if (var408) {
                            var var410: Float;
                            if (a.relativeTo == null) {
                                var410 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo11: Entity;
                                    aRelativeTo11 = a.relativeTo;
                                    var410 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo12: Entity;
                                    aRelativeTo12 = a.relativeTo;
                                    var410 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                }
                            }
                            var117 = var410 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.heiPx * 0.5;
                        } else {
                            var117 = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        var var468: Float;
                        if (a.relativeTo == null) {
                            var468 = a.x;
                        } else {
                            var aRelativeTo13: Entity;
                            aRelativeTo13 = a.relativeTo;
                            var468 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var var484: Float;
                        if (a.relativeTo == null) {
                            var484 = a.y;
                        } else {
                            if (a.relativeTo.affects[0].length > 0) {
                                var aRelativeTo14: Entity;
                                aRelativeTo14 = a.relativeTo;
                                var484 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                var aRelativeTo15: Entity;
                                aRelativeTo15 = a.relativeTo;
                                var484 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                            }
                        }
                        var var526: Float;
                        var526 = (e.cx + e.xr) * 24.0;
                        var var536: Float;
                        var536 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var117 = (var468 - var526) * (var468 - var526) + (var484 - var536) * (var484 - var536) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var var564: Float;
                        if (a.relativeTo == null) {
                            var564 = a.x;
                        } else {
                            var aRelativeTo16: Entity;
                            aRelativeTo16 = a.relativeTo;
                            var564 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var var622: Bool;
                        if ((e.cx + e.xr) * 24.0 >= var564 - a.widPx * 0.5 - e.radius * 0.75) {
                            var var594: Float;
                            if (a.relativeTo == null) {
                                var594 = a.x;
                            } else {
                                var aRelativeTo17: Entity;
                                aRelativeTo17 = a.relativeTo;
                                var594 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var622 = (e.cx + e.xr) * 24.0 < var594 + a.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            var622 = false;
                        }
                        var var680: Bool;
                        if (var622) {
                            var var625: Float;
                            if (a.relativeTo == null) {
                                var625 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo18: Entity;
                                    aRelativeTo18 = a.relativeTo;
                                    var625 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo19: Entity;
                                    aRelativeTo19 = a.relativeTo;
                                    var625 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                }
                            }
                            var680 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var625 - a.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            var680 = false;
                        }
                        if (var680) {
                            var var683: Float;
                            if (a.relativeTo == null) {
                                var683 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo20: Entity;
                                    aRelativeTo20 = a.relativeTo;
                                    var683 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo21: Entity;
                                    aRelativeTo21 = a.relativeTo;
                                    var683 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                }
                            }
                            var117 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var683 + a.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            var117 = false;
                        }
                    }
                }
            } else {
                var117 = false;
            }
        } else {
            var117 = false;
        }
        var var795: Bool;
        if (var117 && e.canBeHit()) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!(eCx < 0 || eCx >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[eCx + eCy * map2.wid] & 1 != 0)) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var var782: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var782 = false;
                } else {
                    var var42: LevelMap;
                    if (owner3._level == null) {
                        var42 = null;
                    } else {
                        var42 = owner3._level.map;
                    }
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    var782 = eCx2 < 0 || eCx2 >= var42.wid || eCy2 < 0 || eCy2 >= var42.hei || var42.collisions[eCx2 + eCy2 * var42.wid] & 1 != 0;
                }
                if (var782) {
                    var795 = owner3.sightCheckCase(e.cx - 1, e.cy, false, null) || owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
                } else {
                    var var804: Int;
                    var804 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                    var var817: Int;
                    var817 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                    var var826: Int;
                    var826 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var var839: Int;
                    var839 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var840: Int;
                        var840 = var804;
                        var var54: Int;
                        var54 = var817;
                        var var55: Int;
                        var55 = var826;
                        var var56: Int;
                        var56 = var839;
                        var var842: LevelMap;
                        if (owner3._level == null) {
                            var842 = null;
                        } else {
                            var842 = owner3._level.map;
                        }
                        var var49: LevelMap;
                        var var62: Bool;
                        if (var804 >= 0 && var804 < var842.wid && var817 >= 0 && var817 < var842.hei) {
                            if (var804 < 0 || var804 >= var842.wid || var817 < 0 || var817 >= var842.hei || var842.collisions[var804 + var817 * var842.wid] & 1 != 0 && var842.collisions[var804 + var817 * var842.wid] & 4 == 0) {
                                if (false) {
                                    if (owner3._level == null) {
                                        var49 = null;
                                    } else {
                                        var49 = owner3._level.map;
                                    }
                                    if (var804 >= 0 && var804 < var49.wid && var817 >= 0 && var817 < var49.hei) {
                                        if (var49.collisions[var804 + var817 * var49.wid] & 8 != 0) {
                                            if (var804 < 0 || var804 >= var49.wid || var817 + 1 < 0 || var817 + 1 >= var49.hei || var49.collisions[var804 + (var817 + 1) * var49.wid] & 1 != 0) {
                                                var62 = var804 >= 0 && var804 < var49.wid && var817 - 1 >= 0 && var817 - 1 < var49.hei && var49.collisions[var804 + (var817 - 1) * var49.wid] & 512 != 0;
                                            } else {
                                                var62 = true;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                } else {
                                    var62 = false;
                                }
                            } else {
                                var62 = true;
                            }
                        } else {
                            if (false) {
                                if (owner3._level == null) {
                                    var49 = null;
                                } else {
                                    var49 = owner3._level.map;
                                }
                                if (var804 >= 0 && var804 < var49.wid && var817 >= 0 && var817 < var49.hei) {
                                    if (var49.collisions[var804 + var817 * var49.wid] & 8 != 0) {
                                        if (var804 < 0 || var804 >= var49.wid || var817 + 1 < 0 || var817 + 1 >= var49.hei || var49.collisions[var804 + (var817 + 1) * var49.wid] & 1 != 0) {
                                            var62 = var804 >= 0 && var804 < var49.wid && var817 - 1 >= 0 && var817 - 1 < var49.hei && var49.collisions[var804 + (var817 - 1) * var49.wid] & 512 != 0;
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                } else {
                                    var62 = false;
                                }
                            } else {
                                var62 = false;
                            }
                        }
                        var var64: Bool;
                        if (!var62) {
                            var var928: LevelMap;
                            if (owner3._level == null) {
                                var928 = null;
                            } else {
                                var928 = owner3._level.map;
                            }
                            var var930: Int;
                            var930 = cast(null, Int);
                            var var933: Int;
                            var933 = var804 + var817 * var928.wid;
                            if (var933 >= var928.fastSpots.length) {
                                var64 = false;
                            } else {
                                var var65: SpotFlags;
                                var65 = var928.fastSpots[var933];
                                if (var65 != null) {
                                    var var941: Int;
                                    if (var930 > 31) {
                                        var941 = var65.high;
                                    } else {
                                        var941 = var65.low;
                                    }
                                    var64 = var941 & 1 << var930 != 0;
                                } else {
                                    var64 = false;
                                }
                            }
                        } else {
                            var64 = true;
                        }
                        var var1057: Bool;
                        if (var64) {
                            var var947: LevelMap;
                            if (owner3._level == null) {
                                var947 = null;
                            } else {
                                var947 = owner3._level.map;
                            }
                            var var60: LevelMap;
                            var var66: Bool;
                            if (var826 >= 0 && var826 < var947.wid && var839 >= 0 && var839 < var947.hei) {
                                if (var826 < 0 || var826 >= var947.wid || var839 < 0 || var839 >= var947.hei || var947.collisions[var826 + var839 * var947.wid] & 1 != 0 && var947.collisions[var826 + var839 * var947.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var60 = null;
                                        } else {
                                            var60 = owner3._level.map;
                                        }
                                        if (var826 >= 0 && var826 < var60.wid && var839 >= 0 && var839 < var60.hei) {
                                            if (var60.collisions[var826 + var839 * var60.wid] & 8 != 0) {
                                                if (var826 < 0 || var826 >= var60.wid || var839 + 1 < 0 || var839 + 1 >= var60.hei || var60.collisions[var826 + (var839 + 1) * var60.wid] & 1 != 0) {
                                                    var66 = var826 >= 0 && var826 < var60.wid && var839 - 1 >= 0 && var839 - 1 < var60.hei && var60.collisions[var826 + (var839 - 1) * var60.wid] & 512 != 0;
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
                                if (false) {
                                    if (owner3._level == null) {
                                        var60 = null;
                                    } else {
                                        var60 = owner3._level.map;
                                    }
                                    if (var826 >= 0 && var826 < var60.wid && var839 >= 0 && var839 < var60.hei) {
                                        if (var60.collisions[var826 + var839 * var60.wid] & 8 != 0) {
                                            if (var826 < 0 || var826 >= var60.wid || var839 + 1 < 0 || var839 + 1 >= var60.hei || var60.collisions[var826 + (var839 + 1) * var60.wid] & 1 != 0) {
                                                var66 = var826 >= 0 && var826 < var60.wid && var839 - 1 >= 0 && var839 - 1 < var60.hei && var60.collisions[var826 + (var839 - 1) * var60.wid] & 512 != 0;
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
                            var var67: Bool;
                            if (!var66) {
                                var var1038: LevelMap;
                                if (owner3._level == null) {
                                    var1038 = null;
                                } else {
                                    var1038 = owner3._level.map;
                                }
                                var var1040: Int;
                                var1040 = cast(null, Int);
                                var var1043: Int;
                                var1043 = var826 + var839 * var1038.wid;
                                if (var1043 >= var1038.fastSpots.length) {
                                    var67 = false;
                                } else {
                                    var var1048: SpotFlags;
                                    var1048 = var1038.fastSpots[var1043];
                                    if (var1048 != null) {
                                        var var1052: Int;
                                        if (var1040 > 31) {
                                            var1052 = var1048.high;
                                        } else {
                                            var1052 = var1048.low;
                                        }
                                        var67 = var1052 & 1 << var1040 != 0;
                                    } else {
                                        var67 = false;
                                    }
                                }
                            } else {
                                var67 = true;
                            }
                            var1057 = !var67;
                        } else {
                            var1057 = true;
                        }
                        if (var1057) {
                            var795 = false;
                        } else {
                            var var1060: Int;
                            var1060 = var839 - var817;
                            var var1061: Int;
                            var1061 = var826 - var804;
                            var var1063: Int;
                            var1063 = (var1060 < 0 ? -var1060 : var1060);
                            var var1065: Int;
                            var1065 = (var1061 < 0 ? -var1061 : var1061);
                            var var1066: Bool;
                            var1066 = var1063 > var1065;
                            if (var1063 > var1065) {
                                var840 = var817;
                                var54 = var804;
                                var55 = var839;
                                var56 = var826;
                            }
                            if (var55 < var840) {
                                var var1067: Int;
                                var1067 = var840;
                                var840 = var55;
                                var55 = var1067;
                                var var1068: Int;
                                var1068 = var54;
                                var54 = var56;
                                var56 = var1068;
                            }
                            var var1069: Int;
                            var1069 = var55 - var840;
                            var var1070: Int;
                            var1070 = var56 - var54;
                            var var1072: Int;
                            var1072 = Math.floor((var56 - var54 < 0 ? -var1070 : var1070));
                            var var1076: Int;
                            var1076 = Math.floor(var1069 / 2.0);
                            var var71: Int;
                            var71 = var54;
                            var var72: Int;
                            var72 = (var54 < var56 ? 1 : -1);
                            var var1077: Bool;
                            var1077 = true;
                            if (var1066) {
                                var var74: Int;
                                var74 = var55 + 1;
                                for (var1078 in var840...var74) {
                                    var var1080: LevelMap;
                                    if (owner3._level == null) {
                                        var1080 = null;
                                    } else {
                                        var1080 = owner3._level.map;
                                    }
                                    var var1113: LevelMap;
                                    var var1119: Array<Int>;
                                    var var1120: Int;
                                    var var1122: Int;
                                    var var1124: Int;
                                    var var80: Bool;
                                    if (var71 >= 0 && var71 < var1080.wid && var1078 >= 0 && var1078 < var1080.hei) {
                                        var var1099: Bool;
                                        if (var71 >= 0 && var71 < var1080.wid && var1078 >= 0 && var1078 < var1080.hei) {
                                            var wid2: Int;
                                            wid2 = var1080.wid;
                                            var1099 = var1080.collisions[var71 + var1078 * var1080.wid] & 1 != 0;
                                        } else {
                                            var1099 = true;
                                        }
                                        if (var1099) {
                                            var wid3: Int;
                                            wid3 = var1080.wid;
                                            if (var1080.collisions[var71 + var1078 * var1080.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner3._level == null) {
                                                        var1113 = null;
                                                    } else {
                                                        var1113 = owner3._level.map;
                                                    }
                                                    if (var71 >= 0 && var71 < var1113.wid && var1078 >= 0 && var1078 < var1113.hei) {
                                                        var1119 = var1113.collisions;
                                                        var1120 = var1113.wid;
                                                        var1122 = var71 + var1078 * var1120;
                                                        var1124 = var1119[var1122];
                                                        if (var1124 & 8 != 0) {
                                                            if (var71 < 0 || var71 >= var1113.wid || var1078 + 1 < 0 || var1078 + 1 >= var1113.hei || var1113.collisions[var71 + (var1078 + 1) * var1113.wid] & 1 != 0) {
                                                                var80 = var71 >= 0 && var71 < var1113.wid && var1078 - 1 >= 0 && var1078 - 1 < var1113.hei && var1113.collisions[var71 + (var1078 - 1) * var1113.wid] & 512 != 0;
                                                            } else {
                                                                var80 = true;
                                                            }
                                                        } else {
                                                            var80 = false;
                                                        }
                                                    } else {
                                                        var80 = false;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            } else {
                                                var80 = true;
                                            }
                                        } else {
                                            var80 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner3._level == null) {
                                                var1113 = null;
                                            } else {
                                                var1113 = owner3._level.map;
                                            }
                                            if (var71 >= 0 && var71 < var1113.wid && var1078 >= 0 && var1078 < var1113.hei) {
                                                var1119 = var1113.collisions;
                                                var1120 = var1113.wid;
                                                var1122 = var71 + var1078 * var1120;
                                                var1124 = var1119[var1122];
                                                if (var1124 & 8 != 0) {
                                                    if (var71 < 0 || var71 >= var1113.wid || var1078 + 1 < 0 || var1078 + 1 >= var1113.hei || var1113.collisions[var71 + (var1078 + 1) * var1113.wid] & 1 != 0) {
                                                        var80 = var71 >= 0 && var71 < var1113.wid && var1078 - 1 >= 0 && var1078 - 1 < var1113.hei && var1113.collisions[var71 + (var1078 - 1) * var1113.wid] & 512 != 0;
                                                    } else {
                                                        var80 = true;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            } else {
                                                var80 = false;
                                            }
                                        } else {
                                            var80 = false;
                                        }
                                    }
                                    var var82: Bool;
                                    if (!var80) {
                                        var var1167: LevelMap;
                                        if (owner3._level == null) {
                                            var1167 = null;
                                        } else {
                                            var1167 = owner3._level.map;
                                        }
                                        var var1169: Int;
                                        var1169 = cast(null, Int);
                                        var wid4: Int;
                                        wid4 = var1167.wid;
                                        var var1172: Int;
                                        var1172 = var71 + var1078 * var1167.wid;
                                        if (var1172 >= var1167.fastSpots.length) {
                                            var82 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            fastSpots2 = cast var1167.fastSpots;
                                            var var1177: SpotFlags;
                                            var1177 = var1167.fastSpots[var1172];
                                            if (var1177 != null) {
                                                var var1181: Int;
                                                if (var1169 > 31) {
                                                    var1181 = var1177.high;
                                                } else {
                                                    var1181 = var1177.low;
                                                }
                                                var82 = var1181 & 1 << var1169 != 0;
                                            } else {
                                                var82 = false;
                                            }
                                        }
                                    } else {
                                        var82 = true;
                                    }
                                    if (!var82) {
                                        var1077 = false;
                                        break;
                                    }
                                    var var1187: Int;
                                    var1187 = var1076 - var1072;
                                    var1076 = var1187;
                                    if (var1187 < 0) {
                                        var71 += var72;
                                        var1076 += var1069;
                                    }
                                }
                            } else {
                                var var1193: Int;
                                var1193 = var55 + 1;
                                for (var1194 in var840...var1193) {
                                    var var1196: LevelMap;
                                    if (owner3._level == null) {
                                        var1196 = null;
                                    } else {
                                        var1196 = owner3._level.map;
                                    }
                                    var var1232: LevelMap;
                                    var var1238: Array<Int>;
                                    var var1239: Int;
                                    var var1241: Int;
                                    var var1243: Int;
                                    var var1287: Bool;
                                    if (var1194 >= 0 && var1194 < var1196.wid && var71 >= 0 && var71 < var1196.hei) {
                                        var var1218: Bool;
                                        if (var1194 >= 0 && var1194 < var1196.wid && var71 >= 0 && var71 < var1196.hei) {
                                            var wid5: Int;
                                            wid5 = var1196.wid;
                                            var1218 = var1196.collisions[var1194 + var71 * var1196.wid] & 1 != 0;
                                        } else {
                                            var1218 = true;
                                        }
                                        if (var1218) {
                                            var wid6: Int;
                                            wid6 = var1196.wid;
                                            if (var1196.collisions[var1194 + var71 * var1196.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner3._level == null) {
                                                        var1232 = null;
                                                    } else {
                                                        var1232 = owner3._level.map;
                                                    }
                                                    if (var1194 >= 0 && var1194 < var1232.wid && var71 >= 0 && var71 < var1232.hei) {
                                                        var1238 = var1232.collisions;
                                                        var1239 = var1232.wid;
                                                        var1241 = var1194 + var71 * var1239;
                                                        var1243 = var1238[var1241];
                                                        if (var1243 & 8 != 0) {
                                                            if (var1194 < 0 || var1194 >= var1232.wid || var71 + 1 < 0 || var71 + 1 >= var1232.hei || var1232.collisions[var1194 + (var71 + 1) * var1232.wid] & 1 != 0) {
                                                                var1287 = var1194 >= 0 && var1194 < var1232.wid && var71 - 1 >= 0 && var71 - 1 < var1232.hei && var1232.collisions[var1194 + (var71 - 1) * var1232.wid] & 512 != 0;
                                                            } else {
                                                                var1287 = true;
                                                            }
                                                        } else {
                                                            var1287 = false;
                                                        }
                                                    } else {
                                                        var1287 = false;
                                                    }
                                                } else {
                                                    var1287 = false;
                                                }
                                            } else {
                                                var1287 = true;
                                            }
                                        } else {
                                            var1287 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner3._level == null) {
                                                var1232 = null;
                                            } else {
                                                var1232 = owner3._level.map;
                                            }
                                            if (var1194 >= 0 && var1194 < var1232.wid && var71 >= 0 && var71 < var1232.hei) {
                                                var1238 = var1232.collisions;
                                                var1239 = var1232.wid;
                                                var1241 = var1194 + var71 * var1239;
                                                var1243 = var1238[var1241];
                                                if (var1243 & 8 != 0) {
                                                    if (var1194 < 0 || var1194 >= var1232.wid || var71 + 1 < 0 || var71 + 1 >= var1232.hei || var1232.collisions[var1194 + (var71 + 1) * var1232.wid] & 1 != 0) {
                                                        var1287 = var1194 >= 0 && var1194 < var1232.wid && var71 - 1 >= 0 && var71 - 1 < var1232.hei && var1232.collisions[var1194 + (var71 - 1) * var1232.wid] & 512 != 0;
                                                    } else {
                                                        var1287 = true;
                                                    }
                                                } else {
                                                    var1287 = false;
                                                }
                                            } else {
                                                var1287 = false;
                                            }
                                        } else {
                                            var1287 = false;
                                        }
                                    }
                                    var var1297: Bool;
                                    if (!var1287) {
                                        var var1289: LevelMap;
                                        if (owner3._level == null) {
                                            var1289 = null;
                                        } else {
                                            var1289 = owner3._level.map;
                                        }
                                        var var1291: Int;
                                        var1291 = cast(null, Int);
                                        var wid7: Int;
                                        wid7 = var1289.wid;
                                        var var1294: Int;
                                        var1294 = var1194 + var71 * var1289.wid;
                                        if (var1294 >= var1289.fastSpots.length) {
                                            var1297 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var1289.fastSpots;
                                            var var1300: SpotFlags;
                                            var1300 = var1289.fastSpots[var1294];
                                            if (var1300 != null) {
                                                var var1304: Int;
                                                if (var1291 > 31) {
                                                    var1304 = var1300.high;
                                                } else {
                                                    var1304 = var1300.low;
                                                }
                                                var1297 = var1304 & 1 << var1291 != 0;
                                            } else {
                                                var1297 = false;
                                            }
                                        }
                                    } else {
                                        var1297 = true;
                                    }
                                    if (!var1297) {
                                        var1077 = false;
                                        break;
                                    }
                                    var var1310: Int;
                                    var1310 = var1076 - var1072;
                                    var1076 = var1310;
                                    if (var1310 < 0) {
                                        var71 += var72;
                                        var1076 += var1069;
                                    }
                                }
                            }
                            var795 = var1077;
                        }
                    } else {
                        var var1314: Int;
                        var1314 = var804;
                        var var1315: Int;
                        var1315 = var817;
                        var var1316: Int;
                        var1316 = var826;
                        var var1317: Int;
                        var1317 = var839;
                        var var83: ((Int, Int) -> Bool);
                        if (false) {
                            var83 = owner3.isPositionEmptyWithoutOneWay;
                        } else {
                            var83 = owner3.isPositionEmpty;
                        }
                        if (var83(var804, var817) && var83(var826, var839)) {
                            var var1321: Int;
                            var1321 = var839 - var817;
                            var var1322: Int;
                            var1322 = var826 - var804;
                            var var1324: Int;
                            var1324 = (var1321 < 0 ? -var1321 : var1321);
                            var var1326: Int;
                            var1326 = (var1322 < 0 ? -var1322 : var1322);
                            var var1327: Bool;
                            var1327 = var1324 > var1326;
                            if (var1324 > var1326) {
                                var1314 = var817;
                                var1315 = var804;
                                var1316 = var839;
                                var1317 = var826;
                            }
                            if (var1316 < var1314) {
                                var var1328: Int;
                                var1328 = var1314;
                                var1314 = var1316;
                                var1316 = var1328;
                                var var1329: Int;
                                var1329 = var1315;
                                var1315 = var1317;
                                var1317 = var1329;
                            }
                            var var1330: Int;
                            var1330 = var1316 - var1314;
                            var var1331: Int;
                            var1331 = var1317 - var1315;
                            var var1335: Int;
                            var1335 = Math.floor((var1317 - var1315 < 0 ? -var1331 : var1331));
                            var var1339: Int;
                            var1339 = Math.floor(var1330 / 2.0);
                            var var1340: Int;
                            var1340 = var1315;
                            var var1341: Int;
                            var1341 = (var1315 < var1317 ? 1 : -1);
                            var var1342: Bool;
                            var1342 = true;
                            if (var1327) {
                                var var1345: Int;
                                var1345 = var1316 + 1;
                                for (var1346 in var1314...var1345) {
                                    var var1347: Bool;
                                    var1347 = var83(var1340, var1346);
                                    if (!var1347) {
                                        var1342 = false;
                                        break;
                                    }
                                    var var1349: Int;
                                    var1349 = var1339 - var1335;
                                    var1339 = var1349;
                                    if (var1349 < 0) {
                                        var1340 += var1341;
                                        var1339 += var1330;
                                    }
                                }
                            } else {
                                var var1355: Int;
                                var1355 = var1316 + 1;
                                for (var1356 in var1314...var1355) {
                                    var var1357: Bool;
                                    var1357 = var83(var1356, var1340);
                                    if (!var1357) {
                                        var1342 = false;
                                        break;
                                    }
                                    var var1359: Int;
                                    var1359 = var1339 - var1335;
                                    var1339 = var1359;
                                    if (var1359 < 0) {
                                        var1340 += var1341;
                                        var1339 += var1330;
                                    }
                                }
                            }
                            var795 = var1342;
                        } else {
                            var795 = false;
                        }
                    }
                }
            } else {
                var795 = true;
            }
        } else {
            var795 = false;
        }
        if (var795) {
            this.hitFromWeapon(e, previousCycle);
        }
    }

    public function onBossPreventDeath(boss: en.mob.Boss, a: tool.atk.AttackData): Void {
        if (!Std.is(boss, en.mob.boss.Collector)) {
            this.owner.setAffectS(86, 99999.0);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.delayer != null && pr.Game.ME != null) {
            this.delayer.update(pr.Game.ME.tmod);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.delayer != null) {
            this.delayer.cancelEverything();
        }
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
        this.owner._level.levelSignals.bossTryToPreventDeath.remove(this.onBossPreventDeath);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }
}
