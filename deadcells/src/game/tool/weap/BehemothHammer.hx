// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GradientHiLo;

enum __ClosureCtx_12071 {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}

enum __ClosureCtx_22721 {
    Ctx(arg0: Array<Dynamic>, arg1: Array<Dynamic>, arg2: tool.weap.BehemothHammer);
}

class BehemothHammer extends tool.Cooldown.Weapon {
    public var animations: Array<{ var animSpd: Float; var atkAnim: String; var atkFx: String; var loadAnim: String; var loadFx: String; var preloadFrames: Int; var preloadFx: String; var preloadTing: Int; }>;
    public var animIndex: Int;
    public var hammerChargeF: Int;
    public var preloadFxF: Int;
    public var preloadFx: HSprite;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.customSoundManagement = true;
        this.animations = ([{ animSpd: cast 1, loadAnim: "loadAtkMinimothHammerB", atkAnim: "atkMinimothHammerB", preloadTing: 12, preloadFrames: 15, preloadFx: "fxMinimothHammerPreLoadB", loadFx: "fxMinimothHammerLoadB", atkFx: "fxAtkMinimothHammerA" }, { animSpd: cast 1, loadAnim: "loadAtkMinimothHammerA", atkAnim: "atkMinimothHammerA", preloadTing: 12, preloadFrames: 15, preloadFx: "fxMinimothHammerPreLoadA", loadFx: "fxMinimothHammerLoadA", atkFx: "fxAtkMinimothHammerA" }] : Array<{ var animSpd: Float; var atkAnim: String; var atkFx: String; var loadAnim: String; var loadFx: String; var preloadFrames: Int; var preloadFx: String; var preloadTing: Int; }>);
        this.animIndex = 0;
        for (skill in this.skills) {
            var wasDeclaredReady: Bool = false;
            var loadFX: HSprite = null;
            skill.dynOnChargeStart = function() {
        this.playChargeSfx(null, null, (null : Null<Bool>), null, null);
        if (this.animIndex == 1) {
            this.owner.spr.get_anim().play("atkALoadAtkBMinimothHammerB", null, null).play(this.animations[this.animIndex].loadAnim, 1, true);
        } else {
            this.owner.spr.get_anim().play(this.animations[this.animIndex].loadAnim, null, null).loop(null);
        }
        this.preloadFx = this.owner._level.fx.playWeaponFx(this.owner, this.animations[this.animIndex].preloadFx, 0.0, null, null, null);
        this.preloadFxF = 0;
    };
            skill.dynOnCharging = function(__lam0: Float): Void {
                var sprGroupName: String = this.owner.spr.groupName;
                var var11: { var animSpd: Float; var atkAnim: String; var atkFx: String; var loadAnim: String; var loadFx: String; var preloadFrames: Int; var preloadFx: String; var preloadTing: Int; } = this.animations[this.animIndex];
                if (sprGroupName != var11.loadAnim) {
                    this.owner.spr.get_anim().play(this.animations[this.animIndex].loadAnim, null, null).loop(null);
                }
                var frame: Int = Math.floor(this.preloadFxF / 30.0 / (cast(this.get_curSkillInf().props.threshold, Float) - this.get_curSkillInf().charge) * cast(this.get_curSkillInf().props.fullCharge, Float) * this.animations[this.animIndex].preloadTing);
                if (frame >= 0 && frame < this.animations[this.animIndex].preloadFrames) {
                    this.preloadFx.setFrame(frame);
                } else {
                    if (this.preloadFx != null) {
                        var var97: HSprite = this.preloadFx;
                        if (var97 != null && var97.parent != null) {
                            var97.parent.removeChild(var97);
                        }
                    }
                }
                var var109: Float = this.hammerChargeF / 30.0 / cast(this.get_curSkillInf().props.threshold, Float);
                var var119: Bool;
                var var159: HSprite;
                if ((var109 < 0.0 ? 0.0 : (var109 > 1.0 ? 1.0 : var109)) >= 1.0 || this.item.hasAffix("InstantCharge")) {
                    var119 = wasDeclaredReady;
                    if (!var119) {
                        if (!this.item.hasAffix("InstantCharge")) {
                            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                        }
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_behemoth_cc_charge2.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                        wasDeclaredReady = true;
                        var159 = this.owner._level.fx.playWeaponFx(this.owner, this.animations[this.animIndex].loadFx, (null : Array<Int>), null, null);
                        loadFX = var159;
                        loadFX.get_anim().loop(null);
                        this.setCritFeedback(null);
                    }
                }
            };
            skill.dynOnInterrupt = function(__lam0: Float): Void {
                wasDeclaredReady = false;
                this.owner.spr.get_anim().play(this.animations[this.animIndex].atkAnim, null, null);
                var var29: HSprite = loadFX;
                if (var29 != null) {
                    loadFX.get_anim().stopWithStateAnims();
                    if (loadFX != null && loadFX.parent != null) {
                        loadFX.parent.removeChild(loadFX);
                    }
                }
                if (this.preloadFx != null) {
                    var preloadFx2: HSprite = this.preloadFx;
                    if (preloadFx2 != null && preloadFx2.parent != null) {
                        preloadFx2.parent.removeChild(preloadFx2);
                    }
                }
            };
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.isCharging()) {
            this.hammerChargeF++;
        }
        var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
        var var13: Float;
        if (curSkill.chargeF <= 0.01) {
            var13 = 1.0;
        } else {
            var var17: Float = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
            var13 = (var17 < 0.0 ? 0.0 : (var17 > 1.0 ? 1.0 : var17));
        }
        if (var13 >= 1.0 && this.preloadFx != null) {
            this.preloadFxF++;
        }
    }

    public override function interrupt(): Void {
        var dynamicCharge2: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge2 == 3) {
            this.dynamicChargeExecute();
        }
        super.stopCritFeedback();
        super.interrupt();
    }

    public function dynamicChargeExecute(): Void {
        this.owner.lockControlFromSkill(super.get_curSkillInf().lockCtrlAfter);
        var cd2: Pkg_libs_Cooldown = super.get_curSkill().cd;
        var cd3: Pkg_libs_Cooldown = super.get_curSkill().cd;
        cd2._setCd(524288000, super.get_curSkillInf().hitFrame / 30.0 * cd3.baseFps, false, null);
        var var65: CdInst = super.get_curSkill().cd._getCdObject(524288000);
        if (var65 == null) {
            throw 'cannot bind onComplete(${524288000}): cooldown ${524288000} isn\'t running';
        }
        var onExecute2: (Void -> Bool) = this.onExecute;
        var var81: (Void -> Void);
        var81 = onExecute2;
        var65.cb = var81;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var atkDmgMultiplier: Float = atk.dmgMultiplier;
        var var27: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        var var32: Float;
        if (!((var27 < 0.0 ? 0.0 : (var27 > 1.0 ? 1.0 : var27)) >= 1.0) && !this.item.hasAffix("InstantCharge")) {
            var var40: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            var32 = (var40 < 0.0 ? 0.0 : (var40 > 1.0 ? 1.0 : var40));
        } else {
            var32 = 1.0;
        }
        atk.dmgMultiplier = atkDmgMultiplier * (1.0 + var32);
        var var54: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        atk.setTag(2, (var54 < 0.0 ? 0.0 : (var54 > 1.0 ? 1.0 : var54)) >= 1.0 || this.item.hasAffix("InstantCharge"));
        tool.atk.AttackUtils.hit(atk, e);
        e.bump(0.2 * this.owner.dir * e.getDiminishingFactor(38, 2, 10, null), 0.0, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        var var94: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        if (!((var94 < 0.0 ? 0.0 : (var94 > 1.0 ? 1.0 : var94)) >= 1.0) && !this.item.hasAffix("InstantCharge")) {
            this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        } else {
            this.owner._level.viewport.shakeS(0.7, 1.0, 0.6);
        }
        var owner3: en.Hero = this.owner;
        var var113: Float = 0.2 * this.owner.dir;
        var var7: Int = owner3.life;
        var var132: Int;
        var cx: Int;
        if (var7 > 0 && !owner3.destroyed) {
            var7 = (var113 > 0.0 ? 1 : -1);
            var var124: Float = 0.5 + (owner3.dx + owner3.bdx + (var113 < 0.0 ? -var113 : var113)) * 5.0;
            var var126: Float;
            if (owner3.get_pf() == null) {
                var126 = 0.0;
            } else {
                var var130: Float;
                var130 = owner3.cx + owner3.xr;
                if (var7 == -1) {
                    var132 = owner3.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner3.get_pf();
                    var132 = pf.left + pf.wid - 1 + 1;
                }
                var var139: Float;
                var139 = var130 - var132;
                var126 = (var139 < 0.0 ? -var139 : var139);
            }
            if (var124 < var126) {
                (cast owner3 : Entity).bump(var113, 0.0, true);
            }
        }
        if (super.checkGroundHit(3)) {
            var owner4: en.Hero = this.owner;
            var owner5: en.Hero = this.owner;
            this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 3.5, (owner5.cy + owner5.yr) * 24.0, null, null);
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var35: String;
            switch (kind2) {
                case Weapon(enumParam399):
                    var35 = enumParam399;
                case Active(enumParam400):
                    var35 = enumParam400;
                case Talisman(enumParam401):
                    var35 = enumParam401;
                case BagItem(enumParam402):
                    var35 = enumParam402;
                case __D_Passive:
                    var35 = null;
                case Consumable(enumParam403):
                    var35 = enumParam403;
                case PreciousLoot(enumParam404):
                    var35 = enumParam404;
                case Meta(enumParam405):
                    var35 = enumParam405;
                case Perk(enumParam406):
                    var35 = enumParam406;
                case Skin(enumParam407):
                    var35 = enumParam407;
                case Head(enumParam408):
                    var35 = enumParam408;
                case Aspect(enumParam409):
                    var35 = enumParam409;
                case BossRushStatueUnlock(enumParam410):
                    var35 = enumParam410;
            }
            item3._itemData = dataItem.byId.get(var35);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var var180: tool.Team = owner6._team;
            e = var180.opponentsIterator.reset(var180);
        }
        var e1: Entity;
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        super.stopCritFeedback();
        super.get_hudSkill().stopPoweredFeedback();
        if (this.owner.inventory.getBackpackWeapon() != this.item) {
            var atkFx2: String = this.animations[this.animIndex].atkFx;
            var var189: Null<Int> = 1;
            var var191: Null<Bool> = true;
            var ownerSpr: h2d.Object<Dynamic> = this.owner.spr;
            if (var191 == null) {
                var191 = false;
            }
            if (var189 == null) {
                var189 = 99999;
            }
            var p: HSprite = new HSprite(Assets.fxWeapon, atkFx2);
            if (ownerSpr != null) {
                ownerSpr.addChild(p);
            }
            var pPivot: SpritePivot = p.pivot;
            pPivot.centerFactorX = 0.0;
            pPivot.centerFactorY = 0.0;
            pPivot.usingFactor = true;
            pPivot.isUndefined = false;
            if (null != null) {
                p.smooth = null;
            }
            p.get_anim().play(atkFx2, var189, null);
            if (cast(var191, Bool)) {
                p.get_anim().killAfterPlay();
            }
            p.posChanged = true;
            p.x += 25.0;
            var pPivot2: SpritePivot = p.pivot;
            pPivot2.centerFactorX = 0.5;
            pPivot2.centerFactorY = 0.5;
            pPivot2.usingFactor = true;
            pPivot2.isUndefined = false;
            (cast p.addShader(new GradientHiLo(13243412, 16754944, null)) : GradientHiLo);
        }
        if (!this.disableSounds && this.skills != null && super.get_curSkill() != null) {
            super.playReleaseSfx(null, null, false, null, null);
        }
        var var228: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        var var265: Bool;
        if (!((var228 < 0.0 ? 0.0 : (var228 > 1.0 ? 1.0 : var228)) >= 1.0) && !this.item.hasAffix("InstantCharge") || super.get_curSkill() == null) {
            var265 = false;
        } else {
            var cd2: tool.Cooldown = this.cd;
            var var240: Float = super.get_curSkill().chargeMaxF - 1.0;
            var var70: Bool;
            if (cd2.fastCheck.exists(1459617792)) {
                var70 = true;
            } else {
                cd2._setF(1459617792, var240, false);
                var70 = false;
            }
            var265 = !var70;
        }
        if (var265) {
            var map2: LevelMap;
            var shockWaveHit: ((Float, Float) -> Void) = (this_, x) -> {
        var area: tool.LevelAreaAffect;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var88: Float;
        var var95: Float;
        var var132: Bool;
        this.owner._level.fx.behemothAttack(this_, x);
        var cx: Int = Math.floor(this_ / 24.0);
        var cy: Int = Math.floor(x / 24.0) - 1;
        var ownerSpr: pr.Level = this.owner._level;
        if (cx >= 0 && cx < ownerSpr.map.wid && cy >= 0 && cy < ownerSpr.map.hei) {
            area = ownerSpr.fastAoeAccess[cx + cy * ownerSpr.map.wid];
        } else {
            area = null;
        }
        if (area != null && area.a == 94) {
            this.owner._level.addAreaAffectS(cx, cy, 1.0, 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), null);
        }
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var map2: tool.Team = owner2._team;
            e = map2.opponentsIterator.reset(map2);
        }
        while (e.hasNext()) {
            e1 = e.next();
            var88 = (e1.cx + e1.xr) * 24.0 - this_;
            var95 = (e1.cy + e1.yr) * 24.0 - x;
            if (var88 * var88 + var95 * var95 <= 2304.0 && x >= (e1.cy + e1.yr) * 24.0 && !e1.cd._hasSetF(1461714944, 0.5 * e1.cd.baseFps, false)) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this.owner, this.itemInf.props.power, this.owner.getRelevantTierFor(this.item));
                a.addTag(1);
                a.addTag(14);
                a.useItemAffixes(this.item);
                a.dmgMultiplier += this.item.getDamageBonus();
                a.addTag(7);
                a.addTag(9);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
        return;
    };
            this.owner.breakBreakableGround(this.owner.cx + Std.int(this.owner.dir * 3.5), this.owner.cy);
            var owner7: en.Hero = this.owner;
            var owner8: en.Hero = this.owner;
            this.owner._level.fx.dispLine((owner7.cx + owner7.xr) * 24.0, (owner8.cy + owner8.yr) * 24.0 - owner8.hei * 0.5, (this.owner.dir == 1 ? 0.85 : 2.29), 96.0);
            var var315: Int = Std.int(cast(super.get_curSkillInf().props.limit, Float) + cast(super.get_curSkillInf().props.range, Float));
            for (d in 0...var315) {
                cx = this.owner.cx + d * this.owner.dir;
                map2 = this.owner._level.map;
                var var323: Int;
                var323 = this.owner.cy + 1;
                var var356: Bool;
                if (map2.hasColl(cx, var323)) {
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var ownerCy: Int;
                    ownerCy = this.owner.cy;
                    var356 = map3.hasColl(cx, ownerCy);
                } else {
                    var356 = true;
                }
                if (var356) {
                    break;
                }
                var var357: Float;
                var357 = d;
                var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                curSkillInf = super.get_curSkillInf();
                var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                props2 = curSkillInf.props;
                if (cast(curSkillInf.props.range, Float) < var357) {
                    this.owner.delayer.addS(null, () -> __anon_36164(__ClosureCtx_12071.Ctx(shockWaveHit, (cx + 0.5) * 24.0, (this.owner._level.map.getGroundY(cx, this.owner.cy) + 1) * 24)), (d - 1) * 0.05);
                }
            }
        }
        this.hammerChargeF = 0;
        super.executeAffixes();
        this.affixesDone = false;
        this.animIndex = ((this.animIndex + 1) : Int) % (this.animations.length : Int);
        return anyHit;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
    }

    public static function __anon_36161(wasDeclaredReady: __ClosureCtx_22721, loadFX: Float): Void {
        var sprGroupName: String = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).owner.spr.groupName;
        var var11: { var animSpd: Float; var atkAnim: String; var atkFx: String; var loadAnim: String; var loadFx: String; var preloadFrames: Int; var preloadFx: String; var preloadTing: Int; } = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animations[(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animIndex];
        if (sprGroupName != var11.loadAnim) {
            (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animations[(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animIndex].loadAnim, null, null).loop(null);
        }
        var frame: Int = Math.floor((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFxF / 30.0 / (cast((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).get_curSkillInf().props.threshold, Float) - (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).get_curSkillInf().charge) * cast((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).get_curSkillInf().props.fullCharge, Float) * (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animations[(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animIndex].preloadTing);
        var var97: HSprite;
        if (frame >= 0) {
            var var88: { var animSpd: Float; var atkAnim: String; var atkFx: String; var loadAnim: String; var loadFx: String; var preloadFrames: Int; var preloadFx: String; var preloadTing: Int; } = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animations[(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animIndex];
            if (frame < var88.preloadFrames) {
                (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFx.setFrame(frame);
            } else {
                if ((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFx != null) {
                    var97 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFx;
                    if (var97 != null && var97.parent != null) {
                        var97.parent.removeChild(var97);
                    }
                }
            }
        } else {
            if ((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFx != null) {
                var97 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFx;
                if (var97 != null && var97.parent != null) {
                    var97.parent.removeChild(var97);
                }
            }
        }
        var var109: Float = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).hammerChargeF / 30.0 / cast((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).get_curSkillInf().props.threshold, Float);
        var var119: Bool;
        var var139: Array<Dynamic>;
        var var159: HSprite;
        var var160: Array<Dynamic>;
        if (!((var109 < 0.0 ? 0.0 : (var109 > 1.0 ? 1.0 : var109)) >= 1.0)) {
            if ((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).item.hasAffix("InstantCharge")) {
                var119 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(__param, _, _): __param; })[0];
                if (!var119) {
                    if (!(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).item.hasAffix("InstantCharge")) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                    }
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_behemoth_cc_charge2.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                    var139 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(__param, _, _): __param; });
                    var139[0] = true;
                    var159 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).owner._level.fx.playWeaponFx((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).owner, (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animations[(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animIndex].loadFx, 1.0, null, null, null);
                    var160 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; });
                    var160[0] = var159;
                    (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0].get_anim().loop(null);
                    (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).setCritFeedback(null);
                }
            }
        } else {
            var119 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(__param, _, _): __param; })[0];
            if (!var119) {
                if (!(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).item.hasAffix("InstantCharge")) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                }
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_behemoth_cc_charge2.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                var139 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(__param, _, _): __param; });
                var139[0] = true;
                var159 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).owner._level.fx.playWeaponFx((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).owner, (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animations[(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animIndex].loadFx, 1.0, null, null, null);
                var160 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; });
                var160[0] = var159;
                (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0].get_anim().loop(null);
                (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).setCritFeedback(null);
            }
        }
    }

    public static function __anon_36162(wasDeclaredReady: __ClosureCtx_22721, loadFX: Float): Void {
        var var2: Array<Dynamic> = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(__param, _, _): __param; });
        var2[0] = false;
        (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).owner.spr.get_anim().play((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animations[(switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).animIndex].atkAnim, null, null);
        var var29: HSprite = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0];
        if (var29 != null) {
            (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0].get_anim().stopWithStateAnims();
            var var42: HSprite = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0];
            if (var42 != null) {
                var var48: HSprite;
                var48 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0];
                if (var48.parent != null) {
                    var parent2: h2d.Object<Dynamic>;
                    parent2 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0].parent;
                    var var61: HSprite;
                    var61 = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, __param, _): __param; })[0];
                    parent2.removeChild(var61);
                }
            }
        }
        if ((switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFx != null) {
            var preloadFx2: HSprite = (switch (wasDeclaredReady) { case __ClosureCtx_22721.Ctx(_, _, __param): __param; }).preloadFx;
            if (preloadFx2 != null && preloadFx2.parent != null) {
                preloadFx2.parent.removeChild(preloadFx2);
            }
        }
    }

    public static function __anon_36164(f: __ClosureCtx_12071): Void {
        (switch (f) { case __ClosureCtx_12071.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_12071.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_12071.Ctx(_, _, __param): __param; }));
    }
}
