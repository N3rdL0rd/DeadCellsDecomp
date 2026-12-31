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
            skill.dynOnCharging = function(value: Float): Void {
                var sprGroupName: String = this.owner.spr.groupName;
                var animation: { var animSpd: Float; var atkAnim: String; var atkFx: String; var loadAnim: String; var loadFx: String; var preloadFrames: Int; var preloadFx: String; var preloadTing: Int; } = this.animations[this.animIndex];
                if (sprGroupName != animation.loadAnim) {
                    this.owner.spr.get_anim().play(this.animations[this.animIndex].loadAnim, null, null).loop(null);
                }
                var frame: Int = Math.floor(this.preloadFxF / 30.0 / (cast(this.get_curSkillInf().props.threshold, Float) - this.get_curSkillInf().charge) * cast(this.get_curSkillInf().props.fullCharge, Float) * this.animations[this.animIndex].preloadTing);
                if (frame >= 0 && frame < this.animations[this.animIndex].preloadFrames) {
                    this.preloadFx.setFrame(frame);
                } else {
                    if (this.preloadFx != null) {
                        var preloadFx3: HSprite = this.preloadFx;
                        if (preloadFx3 != null && preloadFx3.parent != null) {
                            preloadFx3.parent.removeChild(preloadFx3);
                        }
                    }
                }
                var value2: Float = this.hammerChargeF / 30.0 / cast(this.get_curSkillInf().props.threshold, Float);
                var wasDeclaredReady2: Bool;
                var playWeaponFx: HSprite;
                if ((value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2)) >= 1.0 || this.item.hasAffix("InstantCharge")) {
                    wasDeclaredReady2 = wasDeclaredReady;
                    if (!wasDeclaredReady2) {
                        if (!this.item.hasAffix("InstantCharge")) {
                            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                        }
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_behemoth_cc_charge2.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.3);
                        wasDeclaredReady = true;
                        playWeaponFx = this.owner._level.fx.playWeaponFx(this.owner, this.animations[this.animIndex].loadFx, (null : Array<Int>), null, null);
                        loadFX = playWeaponFx;
                        loadFX.get_anim().loop(null);
                        this.setCritFeedback(null);
                    }
                }
            };
            skill.dynOnInterrupt = function(value: Float): Void {
                wasDeclaredReady = false;
                this.owner.spr.get_anim().play(this.animations[this.animIndex].atkAnim, null, null);
                var fx: HSprite = loadFX;
                if (fx != null) {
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
        var value: Float;
        if (curSkill.chargeF <= 0.01) {
            value = 1.0;
        } else {
            var value2: Float = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
            value = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
        }
        if (value >= 1.0 && this.preloadFx != null) {
            this.preloadFxF++;
        }
    }

    public override function interrupt(): Void {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge;
        if (dynamicCharge == 3) {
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
        var getCdObject: CdInst = super.get_curSkill().cd._getCdObject(524288000);
        if (getCdObject == null) {
            throw 'cannot bind onComplete(${524288000}): cooldown ${524288000} isn\'t running';
        }
        var onExecute: (Void -> Bool) = this.onExecute;
        var onExecute3: (Void -> Void);
        onExecute3 = onExecute;
        getCdObject.cb = onExecute3;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var atkDmgMultiplier: Float = atk.dmgMultiplier;
        var value: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        var value2: Float;
        if (!((value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)) >= 1.0) && !this.item.hasAffix("InstantCharge")) {
            var value3: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            value2 = (value3 < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3));
        } else {
            value2 = 1.0;
        }
        atk.dmgMultiplier = atkDmgMultiplier * (1.0 + value2);
        var value4: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        atk.setTag(2, (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4)) >= 1.0 || this.item.hasAffix("InstantCharge"));
        tool.atk.AttackUtils.hit(atk, e);
        e.bump(0.2 * this.owner.dir * e.getDiminishingFactor(38, 2, 10, null), 0.0, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        var value: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        if (((value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)) >= 1.0) || this.item.hasAffix("InstantCharge")) {
            this.owner._level.viewport.shakeS(0.7, 1.0, 0.6);
        } else {
            this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        }
        var owner3: en.Hero = this.owner;
        var value2: Float = 0.2 * this.owner.dir;
        var left: Int;
        if (owner3.life > 0 && !owner3.destroyed) {
            var value3 = (value2 > 0.0 ? 1 : -1);
            var value4: Float = 0.5 + (owner3.dx + owner3.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
            var value5: Float;
            if (owner3.get_pf() == null) {
                value5 = 0.0;
            } else {
                var value6: Float = owner3.cx + owner3.xr;
                if (value3 == -1) {
                    left = owner3.get_pf().left;
                } else {
                    var pf: Platform = owner3.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value7: Float = value6 - left;
                value5 = (value7 < 0.0 ? -value7 : value7);
            }
            if (value4 < value5) {
                (cast owner3 : Entity).bump(value2, 0.0, true);
            }
        }
        if (super.checkGroundHit(3)) {
            var owner4: en.Hero = this.owner;
            var owner5: en.Hero = this.owner;
            this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 3.5, (owner5.cy + owner5.yr) * 24.0, null, null);
        }
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam399):
                    enumParam = enumParam399;
                case Active(enumParam400):
                    enumParam = enumParam400;
                case Talisman(enumParam401):
                    enumParam = enumParam401;
                case BagItem(enumParam402):
                    enumParam = enumParam402;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam403):
                    enumParam = enumParam403;
                case PreciousLoot(enumParam404):
                    enumParam = enumParam404;
                case Meta(enumParam405):
                    enumParam = enumParam405;
                case Perk(enumParam406):
                    enumParam = enumParam406;
                case Skin(enumParam407):
                    enumParam = enumParam407;
                case Head(enumParam408):
                    enumParam = enumParam408;
                case Aspect(enumParam409):
                    enumParam = enumParam409;
                case BossRushStatueUnlock(enumParam410):
                    enumParam = enumParam410;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner6._team;
            e = team.opponentsIterator.reset(team);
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
            var atkFx: String = this.animations[this.animIndex].atkFx;
            var n: Null<Int> = 1;
            var flag: Null<Bool> = true;
            var ownerSpr: h2d.Object = this.owner.spr;
            if (flag == null) {
                flag = false;
            }
            if (n == null) {
                n = 99999;
            }
            var rpSoftp: Null<Bool> = null;
            var p: HSprite = new HSprite(Assets.fxWeapon, atkFx, 0);
            if (ownerSpr != null) {
                ownerSpr.addChild(p);
            }
            var pPivot: SpritePivot = p.pivot;
            pPivot.centerFactorX = 0.0;
            pPivot.centerFactorY = 0.0;
            pPivot.usingFactor = true;
            pPivot.isUndefined = false;
            if (rpSoftp != null) {
                p.smooth = rpSoftp;
            }
            p.get_anim().play(atkFx, n, null);
            if (cast(flag, Bool)) {
                p.get_anim().killAfterPlay();
            }
            p.x += 25.0;
            var pPivot2: SpritePivot = p.pivot;
            pPivot2.centerFactorX = 0.5;
            pPivot2.centerFactorY = 0.5;
            pPivot2.usingFactor = true;
            pPivot2.isUndefined = false;
            (cast p.addShader(new GradientHiLo(13243412, 16754944, null)) : GradientHiLo);
        }
        if (!this.disableSounds && this.skills != null && super.get_curSkill() != null) {
            super.playReleaseSfx(null, null);
        }
        var value8: Float = this.hammerChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
        var flag2: Bool;
        if ((((value8 < 0.0 ? 0.0 : (value8 > 1.0 ? 1.0 : value8)) >= 1.0) || this.item.hasAffix("InstantCharge")) && super.get_curSkill() != null) {
            var cd2: tool.Cooldown = this.cd;
            var value9: Float = super.get_curSkill().chargeMaxF - 1.0;
            var flag3: Bool;
            if (cd2.fastCheck.exists(1459617792)) {
                flag3 = true;
            } else {
                cd2._setF(1459617792, value9, false);
                flag3 = false;
            }
            flag2 = !flag3;
        } else { flag2 = false; }
        if (flag2) {
            var map2: LevelMap;
            var shockWaveHit: ((Float, Float) -> Void) = (this_, x) -> {
        var area: tool.LevelAreaAffect;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var left: Bool;
        this.owner._level.fx.behemothAttack(this_, x);
        var cx: Int = Math.floor(this_ / 24.0);
        var cy: Int = Math.floor(x / 24.0) - 1;
        var ownerSpr: pr.Level = this.owner._level;
                var rpMap = ownerSpr.map;
        if (cx >= 0 && cx < rpMap.wid && cy >= 0 && cy < rpMap.hei) {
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
            var value10: Float = (e1.cx + e1.xr) * 24.0 - this_;
            var value11: Float = (e1.cy + e1.yr) * 24.0 - x;
            if (value10 * value10 + value11 * value11 <= 2304.0 && x >= (e1.cy + e1.yr) * 24.0 && !e1.cd._hasSetF(1461714944, 0.5 * e1.cd.baseFps, false)) {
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
            for (d in 0...Std.int(cast(super.get_curSkillInf().props.limit, Float) + cast(super.get_curSkillInf().props.range, Float))) {
                var cx = this.owner.cx + d * this.owner.dir;
                map2 = this.owner._level.map;
                var n2: Int = this.owner.cy + 1;
                var hasColl: Bool;
                if (map2.hasColl(cx, n2)) {
                    var map3: LevelMap = this.owner._level.map;
                    var ownerCy: Int = this.owner.cy;
                    hasColl = map3.hasColl(cx, ownerCy);
                } else {
                    hasColl = true;
                }
                if (hasColl) {
                    break;
                }
                var value12: Float = d;
                var curSkillInf: Rows.StrikeRow;
                curSkillInf = super.get_curSkillInf();
                var props: Rows.StrikeRowProps;
                if (cast(curSkillInf.props.range, Float) < value12) {
                    var rpDelayer = this.owner.delayer;
                    var rpX = (cx + 0.5) * 24.0;
                    var rpY: Float = (this.owner._level.map.getGroundY(cx, this.owner.cy) + 1) * 24;
                    rpDelayer.addS(null, function(): Void { shockWaveHit(rpX, rpY); }, (d - 1) * 0.05);
                }
            }
        }
        this.hammerChargeF = 0;
        super.executeAffixes();
        this.affixesDone = false;
        this.animIndex = ((this.animIndex + 1) : Int) % (this.animations.length : Int);
        return anyHit;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
    }
}
