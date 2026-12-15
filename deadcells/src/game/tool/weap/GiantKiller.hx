// This file has been completely decompiled.
package tool.weap;

import level.Platform;
class GiantKiller extends tool.Cooldown.Weapon {
    public var godSlayerBuff: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.godSlayerBuff = 0.0;
        super(o, i);
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var var29: Int;
        var var37: Float;
        var var39: Float;
        var var43: Float;
        var var45: Int;
        var pf: Platform;
        var var52: Float;
        super.dynOnAttackAnim(s, cinf);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null && !super.isLastCycle()) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var26: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var29 = (var26 > 0.0 ? 1 : -1);
                var37 = 0.5 + (owner2.dx + owner2.bdx + (var26 < 0.0 ? -var26 : var26)) * 5.0;
                if (owner2.get_pf() == null) {
                    var39 = 0.0;
                } else {
                    var43 = owner2.cx + owner2.xr;
                    if (var29 == -1) {
                        var45 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var45 = pf.left + pf.wid - 1 + 1;
                    }
                    var52 = var43 - var45;
                    var39 = (var52 < 0.0 ? -var52 : var52);
                }
                if (var37 < var39) {
                    owner2.bump(var26, 0.0, true);
                }
            }
        }
    }

    public override function onExecute(): Bool {
        var var42: Int;
        var var50: Float;
        var var52: Float;
        var var56: Float;
        var var58: Int;
        var pf: Platform;
        var var65: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null && super.isLastCycle()) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var39: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var42 = (var39 > 0.0 ? 1 : -1);
                var50 = 0.5 + (owner2.dx + owner2.bdx + (var39 < 0.0 ? -var39 : var39)) * 5.0;
                if (owner2.get_pf() == null) {
                    var52 = 0.0;
                } else {
                    var56 = owner2.cx + owner2.xr;
                    if (var42 == -1) {
                        var58 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var58 = pf.left + pf.wid - 1 + 1;
                    }
                    var65 = var56 - var58;
                    var52 = (var65 < 0.0 ? -var65 : var65);
                }
                if (var50 < var52) {
                    owner2.bump(var39, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var70: tool.Team = owner3._team;
            e = var70.opponentsIterator.reset(var70);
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
        var var38: en.Mob;
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        if (Std.is(e, en.Mob)) {
            if (!(cast e : en.Mob).elite) {
                var38 = (cast e : en.Mob);
                if (var38._infos == null) {
                    var38._infos = Data.mob.byId.get(var38.type);
                }
                var17 = var38._infos.genTags & 1 << 2 != 0;
            } else {
                var17 = true;
            }
        } else {
            var17 = false;
        }
        atk.setTag(2, var17);
        if (this.item.hasAffix("GodSlayer") && super.isLastCycle()) {
            atk.dmgMultiplier += this.godSlayerBuff;
        }
        tool.atk.AttackUtils.hit(atk, e);
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var var53: Float = ownerDir * propsBump;
        var var55: Float = (atk.isSuccess() ? 1.0 : 0.5);
        e.bump(var53 * var55, 0.0, null);
        if (this.item.hasAffix("GodSlayer") && super.isLastCycle() && atk.isSuccess()) {
            this.godSlayerBuff += cast((cast Data.affix.byId.get("GodSlayer") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.multiplier, Float);
            var cd2: tool.Cooldown = this.cd;
            var var86: Float = Math.ffloor(cast((cast Data.affix.byId.get("GodSlayer") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1547698176);
            if (get2 == null || !(var86 < get2.frames) || !false) {
                if (var86 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var86;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1547698176, var86);
                        cd2.fastCheck.set(1547698176, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function resetGodSlayerBuff(): Void {
        this.godSlayerBuff = 0.0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "godSlayerBuff") {
            this.resetGodSlayerBuff();
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        if (a.isSuccess()) {
            this.resetGodSlayerBuff();
        }
    }
}
