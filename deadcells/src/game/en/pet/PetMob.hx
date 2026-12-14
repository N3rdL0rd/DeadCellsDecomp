// This file has been completely decompiled.
package en.pet;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.LightTip;
import libs.data.GetText;

class PetMob extends en.Mob {
    public static var __eclids: Array<Int> = [35936, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.pet.PetMob);

    public var item: tool.InventItem;
    public var _baseInfCache: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var _buffedInfCache: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var followDistance: Int;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var teleJumpInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var canBePet: Bool;
    public var maxDuplicates: Int;
    public var tailUpdate: (Void -> Void);

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0) {
        this.maxDuplicates = 0;
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.parent = parent;
        this.item = item;
        this.maxDuplicates = maxDuplicates;
        var duplicates: Int = 0;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>)) {
            if (e != this && e.life > 0 && !e.destroyed && e.parent == parent && e.item.permanentId == item.permanentId) {
                duplicates++;
                if (maxDuplicates >= duplicates) {
                    continue;
                }
                e.destroy();
            }
        }
        super.setAffectS(73, 99999.0, 0.0, null);
        this.followDistance = 3;
        this.canBePet = false;
        this.needsLongPress = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0): en.pet.PetMob {
        var e: en.pet.PetMob = new en.pet.PetMob(lvl, x, y, kind, dmgTier, lifeTier, parent, item, maxDuplicates);
        e.init();
        return e;
    }

    public static function tryToBuff(e: Entity, i: tool.InventItem): Null<Bool> {
        var petMobs: Array<en.pet.PetMob> = cast en.pet.PetMob.findAll(e, i);
        if (petMobs == null) {
            return null;
        }
        var hasBuffed: Bool = false;
        for (petMob in petMobs) {
            if (petMob.canBuff()) {
                petMob.buff();
                hasBuffed = true;
            }
        }
        return hasBuffed;
    }

    public static function findAll(e: Entity, i: tool.InventItem): Array<Dynamic> {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var array: Array<en.pet.PetMob> = ([] : Array<en.pet.PetMob>);
        var var12: Array<en.pet.PetMob> = pr.Level.inlineL41(e._level.entitiesByClass, 35936);
        for (se in var12) {
            if (se.life > 0 && !se.destroyed && se.parent == e && se.item.permanentId == i.permanentId) {
                array.push(se);
            }
        }
        return (array.length > 0 ? array : null);
    }

    public static function find(e: Entity, i: tool.InventItem): en.pet.PetMob {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var var10: Array<en.pet.PetMob> = pr.Level.inlineL41(e._level.entitiesByClass, 35936);
        for (se in var10) {
            if (se.life > 0 && !se.destroyed && se.parent == e && se.item.permanentId == i.permanentId) {
                return se;
            }
        }
        return null;
    }

    public function getDepopSound(): hxd.res.Sound {
        return (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public function getUseSound(): hxd.res.Sound {
        return (cast hxd.Res.get_loader().loadCache("sfx/active/active_mushroom_use.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function init(): Void {
        super.init();
        this.delayer.addS(null, function() {
        if ((pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<Dynamic>).length + (pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<Dynamic>).length >= 2) {
            Achievements.setAchievement(EAchievement.FEAT_TWO_PETS);
        }
    }, 0.5);
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var var5: Array<{ var x: Int; var y: Int; }>;
        var points: Array<tool.CPoint>;
        var var54: Float;
        var item2: { var x: Int; var y: Int; };
        var viewport2: Viewport;
        var var84: Float;
        var var96: Float;
        var var30: Bool;
        var var105: tool.DecisionHelper.DecisionElement;
        var var129: tool.DecisionHelper.DecisionElement;
        if (this.parent.get_pf() != null) {
            var5 = ([] : Array<{ var x: Int; var y: Int; }>);
            points = this.parent.get_pf().getPoints();
        } else {
            return null;
        }
        for (var12 in points) {
            var5.push({ x: var12.cx, y: var12.cy });
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var5 : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var41 in 0...dhElementsCount) {
            if (!dh.all[var41].out) {
                var54 = Math.abs(this.parent.cx - (cast dh.all[var41].item : { var x: Int; var y: Int; }).x);
                if (!(cast(this.teleJumpInf.props.range, Int) >= var54)) {
                    dh.all[var41].out = true;
                }
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var64 in 0...dhElementsCount2) {
            if (!dh.all[var64].out) {
                item2 = dh.all[var64].item;
                viewport2 = this._level.viewport;
                var84 = item2.x * 24 - viewport2.x;
                if (((viewport2.wid >> 1) + 100 : Float) >= (var84 < 0.0 ? -var84 : var84)) {
                    var96 = item2.y * 24 - viewport2.y;
                    var30 = (var96 < 0.0 ? -var96 : var96) <= ((viewport2.hei >> 1) + 100 : Float);
                } else {
                    var30 = false;
                }
                var105 = dh.all[var64];
                var105.score += (var30 ? 2.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var113 in 0...dhElementsCount3) {
            if (!dh.all[var113].out) {
                dh.all[var113].item;
                var129 = dh.all[var113];
                var129.score += Math.random();
            }
        }
        return cast dh.getBest();
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.interruptOnNoTarget = false;
        this.teleJump.listAlikes = () -> ([] : Array<Entity>);
        this.teleJump.dynOnChargeStart = function() {
        var var4: Float;
        var var15: Float;
        var var21: Float;
        var var34: Float;
        var arg0Parent: Entity = this.parent;
        if (arg0Parent == null) {
            var4 = 99999.0;
        } else {
            if (arg0Parent == null) {
                var15 = 99999.0;
            } else {
                var21 = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                var34 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0Parent.cy + arg0Parent.yr - 0.020833333333333332 * arg0Parent.hei);
                var15 = var21 * var21 + var34 * var34;
            }
            var4 = Math.sqrt(var15);
        }
        if (this.teleJumpInf.radius < var4) {
            this.tpTo(this.parent);
            return;
        }
        this.lockAiS(0.2);
        this.teleJump.defaultOnChargeStart();
    };
        this.teleJump.dynOnExecute = function(ratio: Float) {
        var var5: Float;
        var var36: Float;
        var var42: Float;
        var var55: Float;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Parent: Entity = this.parent;
        if (arg0Parent == null) {
            var5 = 99999.0;
        } else {
            if (arg0Parent == null) {
                var36 = 99999.0;
            } else {
                var42 = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                var55 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0Parent.cy + arg0Parent.yr - 0.020833333333333332 * arg0Parent.hei);
                var36 = var42 * var42 + var55 * var55;
            }
            var5 = Math.sqrt(var36);
        }
        if (this.teleJumpInf.radius < var5) {
            this.tpTo(this.parent);
        }
        var pt: { var x: Int; var y: Int; } = this.getJumpingSpot();
        if (pt != null && this.parent.get_pf() != this.get_pf()) {
            this.teleJump.defaultOnExecute(ratio);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var flesh12: Int = cast(this._infos.flesh1, Int);
            var arg0Cd: tool.Cooldown = this.cd;
            var var72: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(377487360);
            if (get2 == null || var72 >= get2.frames) {
                if (var72 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var72;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(377487360, var72);
                        arg0Cd.fastCheck.set(377487360, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var arg0Cd2: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(494927872);
            if (get3 != null) {
                arg0Cd2.cdList.remove(get3);
                get3.frames = 0.0;
                arg0Cd2.fastCheck.remove(get3.k);
            }
            this.tailUpdate = () -> {
        if (this.cd.fastCheck.exists(377487360) && !this.cd.fastCheck.exists(494927872)) {
            var fx2: Fx = this._level.fx;
            var var25: Float = 0.1 + 0.9 * this.cd._getRatio(377487360);
            fx2.tailLine(this, flesh12, var25, 0.5, null);
            return;
        }
        return;
        };
        } else {
            this.teleJump.interrupt();
            this.teleJump.resetCoolDown();
        }
    };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        this.teleJump.onJumpEndCallback = this.onTeleJumpEnd;
    }

    public function moveSpeedDistMul(): Float {
        var var2: Float;
        var var23: Float;
        var var31: Float;
        var var37: Float;
        var var45: Float;
        var distRatio: Float;
        var var62: Float;
        var var77: Float;
        var var87: Float;
        if (this.parent != null) {
            var parent3: Entity = this.parent;
            if (parent3 == null) {
                var2 = 99999.0;
            } else {
                var23 = (this.cx + this.xr) * 24.0;
                var31 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var37 = (parent3.cx + parent3.xr) * 24.0;
                var45 = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5;
                var2 = Math.sqrt((var23 - var37) * (var23 - var37) + (var31 - var45) * (var31 - var45));
            }
            distRatio = var2 / 96.0;
        } else {
            distRatio = 1.0;
        }
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var speedComboRun2: Float = parent2.speedComboRun;
        var spdComboKills2: Float = parent2.spdComboKills;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = parent2.get_infos().props;
        if (spdComboKills2 >= props2.speedComboMaxMobs) {
            var62 = 1.0;
        } else {
            var62 = (parent2.spdComboKills >= parent2.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
        }
        var var71: Float = 1.0 + speedComboRun2 * var62;
        if (parent2.affects[116].length > 0) {
            var77 = parent2.getHighestAffectValue(116);
        } else {
            var77 = 0.0;
        }
        var var78: Float = var71 + var77;
        if (parent2.affects[72].length > 0) {
            var87 = parent2.runSpeedOnTrap;
        } else {
            var87 = 0.0;
        }
        var var120: Float = var78 + var87 + (parent2.affects[69].length > 0 ? 0.4 : 0.0) + (parent2.affects[71].length > 0 ? 0.2 : 0.0) + (parent2.affects[70].length > 0 ? 0.2 : 0.0) + parent2.activeSkillsManager.getRunSpeedMul();
        var heroSpeedmul: Float = var120 - 1.0;
        return 1.0 + (heroSpeedmul + 0.2) * distRatio;
    }

    public function depop(): Void {
        var var74: Bool;
        if (this._level != null) {
            this._level.lAudio.playEventAt(this.getDepopSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        var fx2: Fx = this._level.fx;
        var var44: Float = this.cx + this.xr;
        var var56: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.dirtExplosion(var44 * 24.0, var56, 24.0, cast(flesh12, Int), cast(this._infos.flesh2, Int));
        super.destroy();
        if ((cast this.parent : en.Hero) != null) {
            var parent2: en.Hero = (cast this.parent : en.Hero);
            var74 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var74 = true;
        }
        if (var74) {
            return;
        }
        this.restoreItem();
    }

    public override function canApplyRepelling(): Bool {
        if (!this.cd.fastCheck.exists(73400320)) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public function restoreItem(): Void {
        var oldSkill: OldSkill;
        var oldCD: Float;
        var rep: tool.InventItem;
        var s: OldSkill;
        for (i in (cast (cast this.parent : en.Hero).inventory.items : Array<tool.InventItem>)) {
            if (i.hasTag("PetBuff") && i.permanentId == this.item.permanentId) {
                if ((cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i) != null) {
                    oldSkill = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i);
                    oldCD = oldSkill.framesToSec(oldSkill.coolDownF);
                } else {
                    oldCD = 0.0;
                }
                rep = (cast this.parent : en.Hero).transformInventoryItem(i, null);
                if (rep != null) {
                    s = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(rep);
                    if (s != null && oldCD < s.framesToSec(s.coolDownMaxF)) {
                        (cast this.parent : en.Hero).startCooldownForItem(rep, null);
                    }
                }
            }
        }
    }

    public function canBuff(): Bool {
        return true;
    }

    public function buff(): Void {
        var var28: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var12: String = "";
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var68: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var17: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var commonProps3: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; };
        var item7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._buffedInfCache != null) {
            var28 = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam115):
                            var12 = enumParam115;
                        case Active(enumParam116):
                            var12 = enumParam116;
                        case Talisman(enumParam117):
                            var12 = enumParam117;
                        case BagItem(enumParam118):
                            var12 = enumParam118;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam119):
                            var12 = enumParam119;
                        case PreciousLoot(enumParam120):
                            var12 = enumParam120;
                        case Meta(enumParam121):
                            var12 = enumParam121;
                        case Perk(enumParam122):
                            var12 = enumParam122;
                        case Skin(enumParam123):
                            var12 = enumParam123;
                        case Head(enumParam124):
                            var12 = enumParam124;
                        case Aspect(enumParam125):
                            var12 = enumParam125;
                        case BossRushStatueUnlock(enumParam126):
                            var12 = enumParam126;
                    }
                    item3._itemData = dataItem.byId.get(var12);
                }
                var15 = item3._itemData;
                this._baseInfCache = var15;
            } else {
                var15 = this._baseInfCache;
            }
            var commonProps2: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; } = var15.commonProps;
            var item4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = (commonProps2 : Data.Item_commonProps).item;
            if (item4 == null) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item5.kind;
                        switch (kind3) {
                            case Weapon(enumParam127):
                                var12 = enumParam127;
                            case Active(enumParam128):
                                var12 = enumParam128;
                            case Talisman(enumParam129):
                                var12 = enumParam129;
                            case BagItem(enumParam130):
                                var12 = enumParam130;
                            case __D_Passive:
                                var12 = null;
                            case Consumable(enumParam131):
                                var12 = enumParam131;
                            case PreciousLoot(enumParam132):
                                var12 = enumParam132;
                            case Meta(enumParam133):
                                var12 = enumParam133;
                            case Perk(enumParam134):
                                var12 = enumParam134;
                            case Skin(enumParam135):
                                var12 = enumParam135;
                            case Head(enumParam136):
                                var12 = enumParam136;
                            case Aspect(enumParam137):
                                var12 = enumParam137;
                            case BossRushStatueUnlock(enumParam138):
                                var12 = enumParam138;
                        }
                        item5._itemData = dataItem2.byId.get(var12);
                    }
                    var68 = item5._itemData;
                    this._baseInfCache = var68;
                    var28 = var68;
                } else {
                    var28 = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item6 = this.item;
                    if (item6._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item6.kind;
                        switch (kind4) {
                            case Weapon(enumParam139):
                                var12 = enumParam139;
                            case Active(enumParam140):
                                var12 = enumParam140;
                            case Talisman(enumParam141):
                                var12 = enumParam141;
                            case BagItem(enumParam142):
                                var12 = enumParam142;
                            case __D_Passive:
                                var12 = null;
                            case Consumable(enumParam143):
                                var12 = enumParam143;
                            case PreciousLoot(enumParam144):
                                var12 = enumParam144;
                            case Meta(enumParam145):
                                var12 = enumParam145;
                            case Perk(enumParam146):
                                var12 = enumParam146;
                            case Skin(enumParam147):
                                var12 = enumParam147;
                            case Head(enumParam148):
                                var12 = enumParam148;
                            case Aspect(enumParam149):
                                var12 = enumParam149;
                            case BossRushStatueUnlock(enumParam150):
                                var12 = enumParam150;
                        }
                        item6._itemData = dataItem3.byId.get(var12);
                    }
                    var17 = item6._itemData;
                    this._baseInfCache = var17;
                } else {
                    var17 = this._baseInfCache;
                }
                commonProps3 = var17.commonProps;
                item7 = (commonProps3 : Data.Item_commonProps).item;
                this._buffedInfCache = item7;
                var28 = item7;
            }
        }
        var var99: Float = Math.ffloor(cast(var28.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(230686720);
        if (get2 == null || var99 >= get2.frames || !false) {
            if (var99 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var99;
                } else {
                    cdInst = new tool.Cooldown.CdInst(230686720, var99);
                    cd2.fastCheck.set(230686720, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.onBuff();
    }

    public function onBuff(): Void {
    }

    public function onDebuff(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        var var7: Float;
        var var69: Float;
        var var76: Float;
        var var89: Float;
        var var15: Bool;
        var var21: Bool;
        var var19: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var123: Bool;
        var var132: Int;
        var var145: Int;
        var var154: Int;
        var var167: Int;
        var var168: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var170: LevelMap;
        var var23: LevelMap;
        var var38: Bool;
        var var256: LevelMap;
        var var258: Int;
        var var261: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var266: Int;
        var var272: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var363: LevelMap;
        var var365: Int;
        var var368: Int;
        var var46: Bool;
        var var373: SpotFlags;
        var var377: Int;
        var var382: Bool;
        var var385: Int;
        var var386: Int;
        var var388: Int;
        var var390: Int;
        var var391: Bool;
        var var392: Int;
        var var393: Int;
        var var394: Int;
        var var395: Int;
        var var397: Int;
        var var401: Int;
        var var50: Int;
        var var51: Int;
        var var402: Bool;
        var var53: Int;
        var var405: LevelMap;
        var wid2: Int;
        var var424: Bool;
        var wid3: Int;
        var var438: LevelMap;
        var var59: Bool;
        var var492: LevelMap;
        var var494: Int;
        var wid4: Int;
        var var497: Int;
        var var61: Bool;
        var var502: SpotFlags;
        var var506: Int;
        var var512: Int;
        var var518: Int;
        var var521: LevelMap;
        var wid5: Int;
        var var543: Bool;
        var wid6: Int;
        var var557: LevelMap;
        var var612: Bool;
        var var614: LevelMap;
        var var616: Int;
        var wid7: Int;
        var var619: Int;
        var var622: Bool;
        var var625: SpotFlags;
        var var629: Int;
        var var635: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var642: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var646: Int;
        var var647: Int;
        var var649: Int;
        var var651: Int;
        var var652: Bool;
        var var653: Int;
        var var654: Int;
        var var655: Int;
        var var656: Int;
        var var660: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var667: Bool;
        var var670: Int;
        var var674: Int;
        var var680: Int;
        var var684: Int;
        var var690: LevelMap;
        var d: Float = cast 15;
        if (e.cy >= this.cy - 2 && this.cy + 1 >= e.cy) {
            if (e == null) {
                var7 = 99999.0;
            } else {
                if (e == null) {
                    var69 = 99999.0;
                } else {
                    var76 = this.cx + this.xr - (e.cx + e.xr);
                    var89 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var69 = var76 * var76 + var89 * var89;
                }
                var7 = Math.sqrt(var69);
            }
            var15 = var7 <= d;
        } else {
            var15 = false;
        }
        if (var15) {
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var21 = false;
            } else {
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var21 = eCx < 0 || eCx >= var19.wid || eCy < 0 || eCy >= var19.hei || var19.collisions[eCx + eCy * var19.wid] & 1 != 0;
            }
            if (var21) {
                var123 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var132 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var145 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var154 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var167 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var168 = var132;
                    var30 = var145;
                    var31 = var154;
                    var32 = var167;
                    if (this._level == null) {
                        var170 = null;
                    } else {
                        var170 = this._level.map;
                    }
                    if (var132 >= 0 && var132 < var170.wid && var145 >= 0 && var145 < var170.hei) {
                        if (var132 < 0 || var132 >= var170.wid || var145 < 0 || var145 >= var170.hei || var170.collisions[var132 + var145 * var170.wid] & 1 != 0 && var170.collisions[var132 + var145 * var170.wid] & 4 == 0) {
                            if (this._level == null) {
                                var23 = null;
                            } else {
                                var23 = this._level.map;
                            }
                            if (var132 >= 0 && var132 < var23.wid && var145 >= 0 && var145 < var23.hei) {
                                if (var23.collisions[var132 + var145 * var23.wid] & 8 != 0) {
                                    if (var132 < 0 || var132 >= var23.wid || var145 + 1 < 0 || var145 + 1 >= var23.hei || var23.collisions[var132 + (var145 + 1) * var23.wid] & 1 != 0) {
                                        var38 = var132 >= 0 && var132 < var23.wid && var145 - 1 >= 0 && var145 - 1 < var23.hei && var23.collisions[var132 + (var145 - 1) * var23.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                    } else {
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        if (var132 >= 0 && var132 < var23.wid && var145 >= 0 && var145 < var23.hei) {
                            if (var23.collisions[var132 + var145 * var23.wid] & 8 != 0) {
                                if (var132 < 0 || var132 >= var23.wid || var145 + 1 < 0 || var145 + 1 >= var23.hei || var23.collisions[var132 + (var145 + 1) * var23.wid] & 1 != 0) {
                                    var38 = var132 >= 0 && var132 < var23.wid && var145 - 1 >= 0 && var145 - 1 < var23.hei && var23.collisions[var132 + (var145 - 1) * var23.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    if (!var38) {
                        if (this._level == null) {
                            var256 = null;
                        } else {
                            var256 = this._level.map;
                        }
                        var258 = cast(null, Int);
                        var261 = var132 + var145 * var256.wid;
                        if (var261 >= var256.fastSpots.length) {
                            var41 = false;
                        } else {
                            var42 = var256.fastSpots[var261];
                            if (var42 != null) {
                                if (var258 > 31) {
                                    var266 = var42.high;
                                } else {
                                    var266 = var42.low;
                                }
                                var41 = var266 & 1 << var258 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = true;
                    }
                    if (var41) {
                        if (this._level == null) {
                            var272 = null;
                        } else {
                            var272 = this._level.map;
                        }
                        if (var154 >= 0 && var154 < var272.wid && var167 >= 0 && var167 < var272.hei) {
                            if (var154 < 0 || var154 >= var272.wid || var167 < 0 || var167 >= var272.hei || var272.collisions[var154 + var167 * var272.wid] & 1 != 0 && var272.collisions[var154 + var167 * var272.wid] & 4 == 0) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var154 >= 0 && var154 < var36.wid && var167 >= 0 && var167 < var36.hei) {
                                    if (var36.collisions[var154 + var167 * var36.wid] & 8 != 0) {
                                        if (var154 < 0 || var154 >= var36.wid || var167 + 1 < 0 || var167 + 1 >= var36.hei || var36.collisions[var154 + (var167 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var154 >= 0 && var154 < var36.wid && var167 - 1 >= 0 && var167 - 1 < var36.hei && var36.collisions[var154 + (var167 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var36 = null;
                            } else {
                                var36 = this._level.map;
                            }
                            if (var154 >= 0 && var154 < var36.wid && var167 >= 0 && var167 < var36.hei) {
                                if (var36.collisions[var154 + var167 * var36.wid] & 8 != 0) {
                                    if (var154 < 0 || var154 >= var36.wid || var167 + 1 < 0 || var167 + 1 >= var36.hei || var36.collisions[var154 + (var167 + 1) * var36.wid] & 1 != 0) {
                                        var45 = var154 >= 0 && var154 < var36.wid && var167 - 1 >= 0 && var167 - 1 < var36.hei && var36.collisions[var154 + (var167 - 1) * var36.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        if (!var45) {
                            if (this._level == null) {
                                var363 = null;
                            } else {
                                var363 = this._level.map;
                            }
                            var365 = cast(null, Int);
                            var368 = var154 + var167 * var363.wid;
                            if (var368 >= var363.fastSpots.length) {
                                var46 = false;
                            } else {
                                var373 = var363.fastSpots[var368];
                                if (var373 != null) {
                                    if (var365 > 31) {
                                        var377 = var373.high;
                                    } else {
                                        var377 = var373.low;
                                    }
                                    var46 = var377 & 1 << var365 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var382 = !var46;
                    } else {
                        var382 = true;
                    }
                    if (var382) {
                        var123 = false;
                    } else {
                        var385 = var167 - var145;
                        var386 = var154 - var132;
                        var388 = (var385 < 0 ? -var385 : var385);
                        var390 = (var386 < 0 ? -var386 : var386);
                        var391 = var388 > var390;
                        if (var388 > var390) {
                            var168 = var145;
                            var30 = var132;
                            var31 = var167;
                            var32 = var154;
                        }
                        if (var31 < var168) {
                            var392 = var168;
                            var168 = var31;
                            var31 = var392;
                            var393 = var30;
                            var30 = var32;
                            var32 = var393;
                        }
                        var394 = var31 - var168;
                        var395 = var32 - var30;
                        var397 = Math.floor((var32 - var30 < 0 ? -var395 : var395));
                        var401 = Math.floor(var394 / 2.0);
                        var50 = var30;
                        var51 = (var30 < var32 ? 1 : -1);
                        var402 = true;
                        if (var391) {
                            var53 = var31 + 1;
                            for (var403 in var168...var53) {
                                if (this._level == null) {
                                    var405 = null;
                                } else {
                                    var405 = this._level.map;
                                }
                                if (var50 >= 0 && var50 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                    if (var50 >= 0 && var50 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                        wid2 = var405.wid;
                                        var424 = var405.collisions[var50 + var403 * var405.wid] & 1 != 0;
                                    } else {
                                        var424 = true;
                                    }
                                    if (var424) {
                                        wid3 = var405.wid;
                                        if (var405.collisions[var50 + var403 * var405.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var438 = null;
                                            } else {
                                                var438 = this._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                                if (var438.collisions[var50 + var403 * var438.wid] & 8 != 0) {
                                                    if (var50 < 0 || var50 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var50 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                        var59 = var50 >= 0 && var50 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var50 + (var403 - 1) * var438.wid] & 512 != 0;
                                                    } else {
                                                        var59 = true;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var438 = null;
                                    } else {
                                        var438 = this._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                        if (var438.collisions[var50 + var403 * var438.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var50 + (var403 + 1) * var438.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var50 + (var403 - 1) * var438.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                if (!var59) {
                                    if (this._level == null) {
                                        var492 = null;
                                    } else {
                                        var492 = this._level.map;
                                    }
                                    var494 = cast(null, Int);
                                    wid4 = var492.wid;
                                    var497 = var50 + var403 * var492.wid;
                                    if (var497 >= var492.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var502 = var492.fastSpots[var497];
                                        if (var502 != null) {
                                            if (var494 > 31) {
                                                var506 = var502.high;
                                            } else {
                                                var506 = var502.low;
                                            }
                                            var61 = var506 & 1 << var494 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var402 = false;
                                    break;
                                }
                                var512 = var401 - var397;
                                var401 = var512;
                                if (var512 < 0) {
                                    var50 += var51;
                                    var401 += var394;
                                }
                            }
                        } else {
                            var518 = var31 + 1;
                            for (var519 in var168...var518) {
                                if (this._level == null) {
                                    var521 = null;
                                } else {
                                    var521 = this._level.map;
                                }
                                if (var519 >= 0 && var519 < var521.wid && var50 >= 0 && var50 < var521.hei) {
                                    if (var519 >= 0 && var519 < var521.wid && var50 >= 0 && var50 < var521.hei) {
                                        wid5 = var521.wid;
                                        var543 = var521.collisions[var519 + var50 * var521.wid] & 1 != 0;
                                    } else {
                                        var543 = true;
                                    }
                                    if (var543) {
                                        wid6 = var521.wid;
                                        if (var521.collisions[var519 + var50 * var521.wid] & 4 == 0) {
                                            if (this._level == null) {
                                                var557 = null;
                                            } else {
                                                var557 = this._level.map;
                                            }
                                            if (var519 >= 0 && var519 < var557.wid && var50 >= 0 && var50 < var557.hei) {
                                                if (var557.collisions[var519 + var50 * var557.wid] & 8 != 0) {
                                                    if (var519 < 0 || var519 >= var557.wid || var50 + 1 < 0 || var50 + 1 >= var557.hei || var557.collisions[var519 + (var50 + 1) * var557.wid] & 1 != 0) {
                                                        var612 = var519 >= 0 && var519 < var557.wid && var50 - 1 >= 0 && var50 - 1 < var557.hei && var557.collisions[var519 + (var50 - 1) * var557.wid] & 512 != 0;
                                                    } else {
                                                        var612 = true;
                                                    }
                                                } else {
                                                    var612 = false;
                                                }
                                            } else {
                                                var612 = false;
                                            }
                                        } else {
                                            var612 = true;
                                        }
                                    } else {
                                        var612 = true;
                                    }
                                } else {
                                    if (this._level == null) {
                                        var557 = null;
                                    } else {
                                        var557 = this._level.map;
                                    }
                                    if (var519 >= 0 && var519 < var557.wid && var50 >= 0 && var50 < var557.hei) {
                                        if (var557.collisions[var519 + var50 * var557.wid] & 8 != 0) {
                                            if (var519 < 0 || var519 >= var557.wid || var50 + 1 < 0 || var50 + 1 >= var557.hei || var557.collisions[var519 + (var50 + 1) * var557.wid] & 1 != 0) {
                                                var612 = var519 >= 0 && var519 < var557.wid && var50 - 1 >= 0 && var50 - 1 < var557.hei && var557.collisions[var519 + (var50 - 1) * var557.wid] & 512 != 0;
                                            } else {
                                                var612 = true;
                                            }
                                        } else {
                                            var612 = false;
                                        }
                                    } else {
                                        var612 = false;
                                    }
                                }
                                if (!var612) {
                                    if (this._level == null) {
                                        var614 = null;
                                    } else {
                                        var614 = this._level.map;
                                    }
                                    var616 = cast(null, Int);
                                    wid7 = var614.wid;
                                    var619 = var519 + var50 * var614.wid;
                                    if (var619 >= var614.fastSpots.length) {
                                        var622 = false;
                                    } else {
                                        var625 = var614.fastSpots[var619];
                                        if (var625 != null) {
                                            if (var616 > 31) {
                                                var629 = var625.high;
                                            } else {
                                                var629 = var625.low;
                                            }
                                            var622 = var629 & 1 << var616 != 0;
                                        } else {
                                            var622 = false;
                                        }
                                    }
                                } else {
                                    var622 = true;
                                }
                                if (!var622) {
                                    var402 = false;
                                    break;
                                }
                                var635 = var401 - var397;
                                var401 = var635;
                                if (var635 < 0) {
                                    var50 += var51;
                                    var401 += var394;
                                }
                            }
                        }
                        var123 = var402;
                    }
                } else {
                    var639 = var132;
                    var640 = var145;
                    var641 = var154;
                    var642 = var167;
                    isPositionEmptyWithoutOneWay2 = this.isPositionEmptyWithoutOneWay;
                    if (isPositionEmptyWithoutOneWay2(var132, var145) && isPositionEmptyWithoutOneWay2(var154, var167)) {
                        var646 = var167 - var145;
                        var647 = var154 - var132;
                        var649 = (var646 < 0 ? -var646 : var646);
                        var651 = (var647 < 0 ? -var647 : var647);
                        var652 = var649 > var651;
                        if (var649 > var651) {
                            var639 = var145;
                            var640 = var132;
                            var641 = var167;
                            var642 = var154;
                        }
                        if (var641 < var639) {
                            var653 = var639;
                            var639 = var641;
                            var641 = var653;
                            var654 = var640;
                            var640 = var642;
                            var642 = var654;
                        }
                        var655 = var641 - var639;
                        var656 = var642 - var640;
                        var660 = Math.floor((var642 - var640 < 0 ? -var656 : var656));
                        var664 = Math.floor(var655 / 2.0);
                        var665 = var640;
                        var666 = (var640 < var642 ? 1 : -1);
                        var667 = true;
                        if (var652) {
                            var670 = var641 + 1;
                            for (var671 in var639...var670) {
                                if (!isPositionEmptyWithoutOneWay2(var665, var671)) {
                                    var667 = false;
                                    break;
                                }
                                var674 = var664 - var660;
                                var664 = var674;
                                if (var674 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        } else {
                            var680 = var641 + 1;
                            for (var681 in var639...var680) {
                                if (!isPositionEmptyWithoutOneWay2(var681, var665)) {
                                    var667 = false;
                                    break;
                                }
                                var684 = var664 - var660;
                                var664 = var684;
                                if (var684 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        }
                        var123 = var667;
                    } else {
                        var123 = false;
                    }
                }
            }
        } else {
            var123 = false;
        }
        if (var123) {
            if (this._level == null) {
                var690 = null;
            } else {
                var690 = this._level.map;
            }
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(eCx2 < 0 || eCx2 >= var690.wid || eCy2 < 0 || eCy2 >= var690.hei || var690.collisions[eCx2 + eCy2 * var690.wid] & 1 != 0);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "buffed") {
            this.onDebuff();
        }
    }

    public override function postUpdate(): Void {
        if (this.tailUpdate != null) {
            this.tailUpdate();
        }
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public function onHeroTeleport(): Void {
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        super.setPosPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5);
    }

    public function playIdleAnim(): Void {
        if (this.spr != null && this.spr.get_anim() != null && this.spr.lib.groups.get("idle") != null) {
            this.spr.get_anim().play("idle", null, null).setPlayRatio(0.0);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var12: Bool;
        var var31: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var aSource: Entity;
        var fx2: Fx;
        var var50: Float;
        var var61: Float;
        var var62: Int;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            var var28: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(515899392)) {
                var12 = true;
            } else {
                var31 = Math.ffloor(var28 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(515899392);
                if (get2 == null || var31 >= get2.frames || !false) {
                    if (var31 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(515899392, var31);
                            cd2.fastCheck.set(515899392, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                aSource = a.source;
                fx2 = this._level.fx;
                var50 = this.cx + this.xr;
                var61 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (aSource == null) {
                    var62 = this.dir;
                } else {
                    var62 = ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                fx2.hitLines(var50 * 24.0, var61, var62, 16777215, null);
            }
            super.lockAiS(0.5);
        }
    }

    public function shouldFollowParent(): Bool {
        var var2: Float;
        var var12: Float;
        var var18: Float;
        var var31: Float;
        var parent2: Entity = this.parent;
        if (parent2 == null) {
            var2 = 99999.0;
        } else {
            if (parent2 == null) {
                var12 = 99999.0;
            } else {
                var18 = this.cx + this.xr - (parent2.cx + parent2.xr);
                var31 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei);
                var12 = var18 * var18 + var31 * var31;
            }
            var2 = Math.sqrt(var12);
        }
        return var2 > this.followDistance;
    }

    public override function fixedUpdate(): Void {
        var var28: Bool;
        var var20: Bool;
        super.fixedUpdate();
        var itemInParentInventory: Bool = false;
        for (i in (cast (cast this.parent : en.Hero).inventory.items : Array<tool.InventItem>)) {
            if (this.item.permanentId == i.permanentId) {
                itemInParentInventory = true;
                break;
            }
        }
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var28 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var28 = true;
        }
        if (!var28 && itemInParentInventory && this.item != null || this.cd.fastCheck.exists(517996544)) {
            var20 = this.item != null && Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) != this.parent.getRelevantTierFor(this.item);
        } else {
            this.depop();
            return;
        }
        if (var20) {
            var relevantTierFor: Int = this.parent.getRelevantTierFor(this.item);
            super.setBrutalityTier(relevantTierFor);
            super.setSurvivalTier(relevantTierFor);
            super.setTacticTier(relevantTierFor);
        }
    }

    public function onTeleJumpEnd(): Void {
        this.tailUpdate = null;
    }

    public function tpTo(target: Entity): Void {
        var var11: Bool;
        var var31: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var47: Bool;
        if (target != null && this._level != null) {
            var cd2: tool.Cooldown = this.cd;
            var var28: Float = 0.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(490733568)) {
                var11 = true;
            } else {
                var31 = Math.ffloor(var28 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(490733568);
                if (get2 == null || var31 >= get2.frames || !false) {
                    if (var31 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(490733568, var31);
                            cd2.fastCheck.set(490733568, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var47 = !var11;
        } else {
            var47 = false;
        }
        if (var47) {
            this.teleJump.interrupt();
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(73400320);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            super.setPosCase(target.cx, target.cy, null, null);
            this._level.fx.petSpawn(this, 14504226);
            this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
        }
    }

    public override function outOfGameUpdate(): Void {
        if (this.parent != null && this.parent.get_pf() != null && !this.parent.isOutOfGame) {
            this.tpTo(this.parent);
        }
    }

    public override function onLeaveMap(): Void {
        if (this.parent != null && this._level != null) {
            this.tpTo(this.parent);
        } else {
            super.onLeaveMap();
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        this.tpTo(this.parent);
    }

    public override function onFatalFallDamage(): Void {
        this.tpTo(this.parent);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.canBePet && this._level.map.infos.group == 1;
    }

    public override function onFocus(): Void {
        if (this.canBeActivated((cast this.parent : en.Hero))) {
            var lt: LightTip = super.createLightTip(null);
            lt.addControlLabel([6], GetText.inlineL113(Lang.t, "U30_PAT_ACTION", null), true);
        }
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.lockAiS(1.0);
        if (longPress) {
            this.petReaction();
        } else {
            this.noPetReaction();
        }
    }

    public function noPetReaction(): Void {
    }

    public function petReaction(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.PetMob.__eclids;
    }

    public override function getCLID(): Int {
        return en.pet.PetMob.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var followDistance2: Int = this.followDistance;
        if (followDistance2 >= 0 && followDistance2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = followDistance2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), followDistance2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.jumpData);
        var var39: Int = (this.canBePet ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var39;
        var maxDuplicates2: Int = this.maxDuplicates;
        if (maxDuplicates2 >= 0 && maxDuplicates2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = maxDuplicates2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), maxDuplicates2);
            @:privateAccess out8.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("followDistance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.fieldsNames.push("canBePet");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("maxDuplicates");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.pet.PetMob.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.maxDuplicates = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var18: Int = input2.get(inPos2);
        if (var18 == 128) {
            var18 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.followDistance = var18;
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.canBePet = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var35: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var37: Int = input4.get(inPos4);
        if (var37 == 128) {
            var37 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxDuplicates = var37;
    }
}
