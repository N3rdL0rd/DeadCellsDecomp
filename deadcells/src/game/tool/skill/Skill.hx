// This file has been completely decompiled.
package tool.skill;

import tool.skill.SkillSound;
import libs.Process;
import libs.signals.Signal1;

class Skill extends Process {
    public var id: String;
    public var owner: Entity;
    public var chargeF: Float;
    public var chargeMaxF: Float;
    public var chargeMul: Float;
    public var cooldownF: Float;
    public var cooldownMaxF: Float;
    public var cooldownSpeedMul: Float;
    public var lockAfterS: Float;
    public var lockedAfter: Bool;
    public var hitFrame: Int;
    public var hasDynamicCharge: Bool;
    public var canMoveDuringCharge: Bool;
    public var ignoreUnconsciousness: Bool;
    public var ignoreInterrupt: Bool;
    public var data: Null<Int>;
    public var active: Bool;
    public var sounds: Array<SkillSound>;
    public var areas: Array<tool.skill.SkillArea>;
    public var fxs: Array<tool.skill.SkillFx>;
    public var commonEffects: Array<tool.skill.SkillCommonEffect>;
    public var projectiles: Array<tool.skill.SkillProjectile>;
    public var chargeAnim: tool.skill.SkillAnim;
    public var executeAnim: tool.skill.SkillAnim;
    public var hitEntities: Array<Entity>;
    public var hasHit: Bool;
    public var damage: Dynamic;
    public var chargeSignal: Signal1;
    public var executeSignal: Signal1;
    public var cooldownCompleteSignal: Signal1;
    public var interruptSignal: Signal1;
    public var onHitSignal: Signal1;
    public var chargingSignal: Signal1;
    public var lockedAfterSignal: Signal1;
    public var coolingdownSignal: Signal1;

    public function new(id: String, owner: Entity) {
        this.coolingdownSignal = new Signal1();
        this.lockedAfterSignal = new Signal1();
        this.chargingSignal = new Signal1();
        this.onHitSignal = new Signal1();
        this.interruptSignal = new Signal1();
        this.cooldownCompleteSignal = new Signal1();
        this.executeSignal = new Signal1();
        this.chargeSignal = new Signal1();
        this.projectiles = ([] : Array<tool.skill.SkillProjectile>);
        this.commonEffects = ([] : Array<tool.skill.SkillCommonEffect>);
        this.fxs = ([] : Array<tool.skill.SkillFx>);
        this.areas = ([] : Array<tool.skill.SkillArea>);
        this.sounds = ([] : Array<SkillSound>);
        this.active = true;
        this.ignoreInterrupt = false;
        this.ignoreUnconsciousness = false;
        this.canMoveDuringCharge = false;
        this.hasDynamicCharge = false;
        this.hitFrame = 0;
        this.lockedAfter = false;
        this.lockAfterS = 0.0;
        this.cooldownSpeedMul = 1.0;
        this.cooldownMaxF = 0.0;
        this.cooldownF = 0.0;
        this.chargeMul = 1.0;
        this.chargeMaxF = -1.0;
        this.chargeF = -1.0;
        super(pr.Game.ME);
        this.id = id;
        this.owner = owner;
    }

    public function onInfosInit(): Void {
    }

    public function useMobSkillInfos(inf: { var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }): Void {
        if (inf == null) {
            return;
        }
        this.id = inf.id;
        this.damage = inf.power == null ? 0.0 : inf.power;
        this.setTimers(inf.charge, inf.cooldown, inf.lockAiAfter);
        this.hitFrame = inf.hitFrame * 2;
        this.useAnimsFromMob(inf);
        this.useAreasFromMob(inf);
        this.useSoundsFromMob(inf);
        this.useFxFromMob(inf);
        this.useCommonEffectsFromMob(inf);
        this.useProjectilesFromMob(inf);
        this.onInfosInit();
    }

    public override function toString(): String {
        return this.id;
    }

    public function getCastSpeed(): Float {
        var castSpeed: Float = 1.0;
        if (Std.is(this.owner, en.Mob)) {
            if (this.owner.affects[133].length > 0) {
                castSpeed *= (cast this.owner : en.Mob).get_slowFactor();
            }
            if (this.owner.affects[85].length > 0) {
                castSpeed *= pow.Taunt.CASTSPEEDMULT;
            }
        }
        if (this.owner.affects[10].length > 0) {
            castSpeed /= cast 2;
        }
        if (this.owner.affects[24].length > 0) {
            castSpeed *= 0.05;
        }
        return castSpeed;
    }

    public override function onDispose(): Void {
        for (sound in this.sounds) {
            sound.onDispose();
        }
        for (area in this.areas) {
            area.onDispose();
        }
        for (fx in this.fxs) {
            fx.onDispose();
        }
        for (commonEffect in this.commonEffects) {
            commonEffect.onDispose();
        }
        for (projectile in this.projectiles) {
            projectile.onDispose();
        }
        super.onDispose();
    }

    public function prepare(data: Null<Int>): Bool {
        if (!this.isReady()) {
            return false;
        }
        this.data = data;
        if (this.chargeMaxF <= 0.0) {
            this.lockOwnerMob(0.2);
            this.onChargeStart();
            this.execute(null);
            return true;
        }
        this.chargeF = this.chargeMaxF * this.chargeMul;
        this.lockOwnerMob(0.2);
        this.onChargeStart();
        this.chargeAnim.tryTrigger(null, null);
        return true;
    }

    public function isReady(): Bool {
        if (!(0.0 < this.cooldownF) && !(0.0 < this.chargeF)) {
            return this.active;
        }
        return false;
    }

    public function execute(ratio: Null<Float> = 1.0): Void {
        this.executeAreas();
        this.resetCharge();
        this.startCooldown(null);
        this.executeAnim.tryTrigger(null, null);
        if (this.lockAfterS > 0.0) {
            this.lockOwner(this.lockAfterS);
            this.lockedAfter = true;
        } else {
            if (Std.is(this.owner, en.Hero)) {
                (cast this.owner : en.Hero).cancelSkillControlLock();
            }
        }
        this.onExecute(cast(ratio, Float));
    }

    public function interrupt(): Void {
        if (!(0.0 < this.chargeF) || this.ignoreInterrupt) {
            return;
        }
        var r: Float;
        if (this.chargeF <= 0.01) {
            r = 1.0;
        } else {
            var var23: Float = (1.0 - this.chargeF) / (this.chargeMaxF * this.chargeMul);
            r = (var23 < 0.0 ? 0.0 : (var23 > 1.0 ? 1.0 : var23));
        }
        this.resetCharge();
        this.startCooldown(null);
        if (this.owner != null && this.owner.spr != null) {
            if (this.owner.affects[23].length <= 0) {
                this.owner.spr.get_anim().stopWithStateAnims();
            }
        }
        this.onInterrupt(r);
    }

    public override function update(): Void {
        super.update();
        if (this.owner.destroyed) {
            this.destroyed = true;
            return;
        }
        var var29: Bool;
        if (this.owner.life <= 0) {
            if (Std.is(this.owner, en.Mob)) {
                var owner2: en.Mob;
                owner2 = (cast this.owner : en.Mob);
                var29 = !(owner2.cd != null && owner2.cd.fastCheck.exists(46137344));
            } else {
                var29 = true;
            }
        } else {
            var29 = false;
        }
        if (var29) {
            this.resetCooldown();
            this.resetCharge();
            return;
        }
        if (!this.ignoreUnconsciousness && this.owner.isUnconscious() && this.chargeF > 0.0) {
            this.interrupt();
            this.cooldownF *= 0.5;
        }
        if (this.chargeF > 0.0) {
            this.chargeUpdate();
        }
        if (this.cooldownF > 0.0) {
            this.cooldownUpdate();
        }
        if (!this.owner.cd.fastCheck.exists(54525952) && !this.owner.cd.fastCheck.exists(56623104) || !this.lockedAfter) {
            this.lockedAfter = false;
        } else {
            this.onLockedAfter(0.0);
        }
        for (sound in this.sounds) {
            sound.update();
        }
        for (area in this.areas) {
            area.update();
        }
        for (fx in this.fxs) {
            fx.update();
        }
        for (commonEffect in this.commonEffects) {
            commonEffect.update();
        }
    }

    public function chargeUpdate(): Void {
        if (!this.canMoveDuringCharge) {
            this.lockOwnerMob(0.2);
            this.lockOwnerHero(0.085);
        }
        if (this.owner.affects[9].length <= 0) {
            if (this.owner.affects[23].length > 0) {
                return;
            }
            var s: Skill = this;
            var oldCharge: Float = s.chargeF - this.tmod * this.getCastSpeed();
            s.chargeF = oldCharge;
            var chargeRatio: Float;
            if (this.chargeF <= 0.01) {
                chargeRatio = 1.0;
            } else {
                var var37: Float = (1.0 - this.chargeF) / (this.chargeMaxF * this.chargeMul);
                chargeRatio = (var37 < 0.0 ? 0.0 : (var37 > 1.0 ? 1.0 : var37));
            }
            this.onCharging(chargeRatio);
            if (this.chargeF <= 0.0 && oldCharge == this.chargeF) {
                if (this.hasDynamicCharge) {
                    this.chargeF = 0.01;
                } else {
                    this.execute(null);
                }
            }
        }
    }

    public function cooldownUpdate(): Void {
        var cooldownRatio: Float = this.cooldownF / this.cooldownMaxF;
        this.onCoolingdown(cooldownRatio);
        this.cooldownF -= this.tmod * this.getCooldownSpeed();
        if (this.cooldownF < 0.0) {
            this.cooldownF = 0.0;
            this.onCooldownComplete();
        }
    }

    public function setTimers(chargeSec: Float, cdSec: Float, lockAfter: Null<Float> = 0.0): Void {
        this.chargeF = -1.0;
        this.chargeMaxF = super.secToFrames(chargeSec);
        this.cooldownF = 0.0;
        this.cooldownMaxF = super.secToFrames(cdSec);
        this.lockAfterS = cast(lockAfter, Float);
    }

    public function isCharging(): Bool {
        return this.chargeF > 0.0;
    }

    public function resetCharge(): Void {
        this.chargeF = -1.0;
    }

    public function hasCooldown(): Bool {
        return this.cooldownF > 0.0;
    }

    public function startCooldown(overrideSec: Null<Float> = -1.0): Void {
        this.cooldownF = this.cooldownMaxF;
        if (cast(overrideSec, Float) > 0.0) {
            this.cooldownF = super.secToFrames(cast(overrideSec, Float));
        }
    }

    public function resetCooldown(): Void {
        if (this.cooldownF > 0.0) {
            this.cooldownF = 0.0;
            this.onCooldownComplete();
        }
    }

    public function getCooldownSpeed(): Float {
        var cooldownSpeed: Float = this.cooldownSpeedMul;
        if (Std.is(this.owner, en.Mob)) {
            if (this.owner.affects[85].length > 0) {
                cooldownSpeed *= pow.Taunt.COOLDOWNSPEEDMULT;
            }
        }
        return cooldownSpeed;
    }

    public function isLockedAfter(): Bool {
        return (this.owner.cd.fastCheck.exists(54525952) || this.owner.cd.fastCheck.exists(56623104)) && this.lockedAfter;
    }

    public function lockOwner(dur: Float): Void {
        this.lockOwnerMob(dur);
        this.lockOwnerHero(dur);
    }

    public function lockOwnerMob(dur: Float): Void {
        if (Std.is(this.owner, en.Mob)) {
            (cast this.owner : en.Mob).lockAiS(dur);
        }
    }

    public function lockOwnerHero(dur: Float): Void {
        if (Std.is(this.owner, en.Hero)) {
            (cast this.owner : en.Hero).lockControlFromSkill(dur);
        }
    }

    public function onChargeStart(): Void {
        this.chargeSignal.dispatch(0.0);
    }

    public function onExecute(ratio: Float): Void {
        this.executeSignal.dispatch(ratio);
    }

    public function onCooldownComplete(): Void {
        this.cooldownCompleteSignal.dispatch(0.0);
    }

    public function onInterrupt(ratio: Float): Void {
        this.interruptSignal.dispatch(ratio);
    }

    public function onHit(): Void {
        this.onHitSignal.dispatch(0.0);
    }

    public function onCharging(ratio: Float): Void {
        this.chargingSignal.dispatch(ratio);
    }

    public function onLockedAfter(ratio: Float): Void {
        this.lockedAfterSignal.dispatch(ratio);
    }

    public function onCoolingdown(ratio: Float): Void {
        this.coolingdownSignal.dispatch(ratio);
    }

    public function getSignalByTrigger(trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }): Signal1 {
        var triggerId: String = trigger.id;
        switch (triggerId) {
            case "Charge":
                return this.chargeSignal;
            case "Charging":
                return this.chargingSignal;
            case "CooldownComplete":
                return this.cooldownCompleteSignal;
            case "Coolingdown":
                return this.coolingdownSignal;
            case "Execute":
                return this.executeSignal;
            case "Interrupt":
                return this.interruptSignal;
            case "LockedAfter":
                return this.lockedAfterSignal;
            case "OnHit":
                return this.onHitSignal;
            default:
                return null;
        }
    }

    public function getLoopCondByTrigger(trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }): (Void -> Bool) {
        if (trigger == null) {
            return null;
        }
        var triggerId: String = trigger.id;
        switch (triggerId) {
            case "Charging":
                return this.isCharging;
            case "Coolingdown":
                return this.hasCooldown;
            case "LockedAfter":
                return this.isLockedAfter;
            default:
                return null;
        }
    }

    public function addEventToSignal(trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, event: tool.skill.SkillEvent): Void {
        var signalToSub: Signal1 = this.getSignalByTrigger(trigger);
        if (signalToSub == null) {
            return;
        }
        signalToSub.add((ratio) -> event.tryTrigger(null, ratio), null, null, null);
    }

    public function useSoundsFromMob(inf: { var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }): Void {
        var i = 0;
        var sfxs = inf.sfx;
        while (i < sfxs.length) {
            var index = i;
            i++;
            var sfx = sfxs[index];
            if (sfx != null && sfx.file != null && sfx.file != "") {
                var skillSound: SkillSound;
                skillSound = new SkillSound(sfx.file, this, sfx.triggerParams.delay, sfx.triggerParams.customId, (cast sfx : Data.Mob_newSkill_sfx).trigger, sfx.triggerParams.minMaxRatio);
                skillSound.setPlayParams(sfx.sfxParams.fadeInOutDur, sfx.sfxParams.pitch, sfx.sfxParams.volume, sfx.sfxParams.spatialized);
                skillSound.setLoopParams(sfx.sfxParams.holdWhileTrigger, sfx.sfxParams.loopWhileHeld);
                this.sounds.push(skillSound);
                this.addEventToSignal((cast sfx : Data.Mob_newSkill_sfx).trigger, skillSound);
            }
        }
    }

    public function useAreasFromMob(inf: { var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }): Void {
        var i = 0;
        var areas = inf.area;
        while (i < areas.length) {
            var j = i;
            i++;
            var area = areas[j];
            if (area == null) {
                continue;
            }
            var skillArea: tool.skill.SkillArea;
            skillArea = new tool.skill.SkillArea(this, area.triggerParams.delay, area.triggerParams.customId, area.triggerParams.noDamage, area.triggerParams.noAttack, area.triggerParams.noTrigger, cast(area.triggerParams.noAutoHit, Bool), (cast area : Data.Mob_newSkill_area).shape, (cast area : Data.Mob_newSkill_area).direction, area.size, area.offsetCase);
            this.areas.push(skillArea);
        }
    }

    public function executeAreas(): Void {
        this.hasHit = false;
        this.hitEntities = ([] : Array<Entity>);
        for (skillArea in this.areas) {
            skillArea.hasHit = false;
            if (skillArea.noAutoHit) {
                continue;
            }
            if (skillArea.delay > 0.0) {
                this.owner.delayer.addF(null, () -> this.tryHitArea(skillArea), skillArea.delay);
            } else {
                this.tryHitArea(skillArea);
            }
        }
    }

    public function tryHitArea(skillArea: tool.skill.SkillArea): Void {
        var touchedOpponents: Array<Entity> = skillArea.getTouchingOpponents();
        if (touchedOpponents.length > 0) {
            this.onTouchOpponents(skillArea, touchedOpponents);
        }
        var touchedAllies: Array<Entity> = skillArea.getTouchingAllies();
        if (touchedAllies.length > 0) {
            this.onTouchAllies(skillArea, touchedAllies);
        }
        var touchedQuadElements: Array<Entity> = skillArea.getTouchingQuadElements();
        if (touchedQuadElements.length > 0) {
            this.onTouchQuadElements(skillArea, touchedQuadElements);
        }
    }

    public function onTouchOpponents(skillArea: tool.skill.SkillArea, opponents: Array<Entity>): Void {
        this.tryHitEntities(skillArea, opponents);
    }

    public function onTouchAllies(skillArea: tool.skill.SkillArea, allies: Array<Entity>): Void {
    }

    public function onTouchQuadElements(skillArea: tool.skill.SkillArea, quadElements: Array<Entity>): Void {
        var var7: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var var15: Bool;
        if (null != null) {
            var15 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var15 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var7 != null) {
                    var15 = infosFlagsProps.gameplayFlags & 1 << cast(var7, Int) != 0;
                } else {
                    if (null != null) {
                        var15 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var15 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var15) {
            this.tryHitEntities(skillArea, quadElements, false);
        }
    }

    public function tryHitEntities(skillArea: tool.skill.SkillArea, targets: Array<Entity>, triggerOnHitEvent: Bool = true): Void {
        if (skillArea.noAttack) {
            return;
        }
        var skillData: tool.atk.AttackData = this.createAttackData();
        var isSuccess: Bool = false;
        for (target in targets) {
            var var10: Int;
            var10 = -1;
            var var24: Int;
            var24 = -1;
            for (var19 in this.hitEntities) {
                var24++;
                if (var19 == target) {
                    var10 = var24;
                    break;
                }
            }
            if (var10 >= 0) {
                continue;
            }
            tool.atk.AttackUtils.hit(skillData, target);
            var var30: Bool = (skillArea.noDamage ? skillData.hitResult != HitResult.Miss && skillData.hitResult != HitResult.Block : skillData.isSuccess());
            if (var30) {
                this.hitEntities.push(target);
                isSuccess = true;
            }
        }
        if (isSuccess && triggerOnHitEvent) {
            this.hasHit = true;
            skillArea.hasHit = true;
            this.onHit();
        }
    }

    public function createAttackData(): tool.atk.AttackData {
        return tool.atk.AttackUtils.createFromEntity(this.owner, this.damage);
    }

    public function useAnimsFromMob(inf: { var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }): Void {
        this.chargeAnim = new tool.skill.SkillAnim(this, inf.chargeAnim.name, inf.chargeAnim.speed, inf.chargeAnim.duration, inf.chargeAnim.loop);
        this.executeAnim = new tool.skill.SkillAnim(this, inf.execAnim.name, inf.execAnim.speed, inf.execAnim.duration, inf.execAnim.loop);
    }

    public function useFxFromMob(inf: { var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }): Void {
        this.fxs = ([] : Array<tool.skill.SkillFx>);
        var fxs = inf.fx;
        var i = 0;
        while (i < fxs.length) {
            var index = i;
            i += 1;
            var fx = fxs[index];
            if (fx != null && fx.id != null && fx.id != "") {
                var skillFx: tool.skill.MobSkillFx;
                skillFx = new tool.skill.MobSkillFx(fx.id, this, fx.triggerParams.startFrame, fx.triggerParams.customId, (cast fx : Data.Mob_newSkill_fx).trigger, fx.triggerParams.minMaxRatio);
                skillFx.setPlayParameters(fx.playParams.speed, fx.playParams.loopDur, fx.playParams.loopWhileTrigger);
                skillFx.setVisual((cast fx : Data.Mob_newSkill_fx).allocMode, fx.color.innerColor, fx.color.outerColor, fx.color.alpha);
                skillFx.setTransform(fx.transform.offset, fx.transform.scale);
                this.fxs.push(skillFx);
                this.addEventToSignal((cast fx : Data.Mob_newSkill_fx).trigger, skillFx);
            }
        }
    }

    public function useCommonEffectsFromMob(inf: { var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }): Void {
        this.commonEffects = ([] : Array<tool.skill.SkillCommonEffect>);
        var commonEffects = inf.commonEffects;
        var i = 0;
        while (i < commonEffects.length) {
            var index = i;
            i += 1;
            var commonEffect = commonEffects[index];
            if (commonEffect == null) {
                continue;
            }
            var skillCommonEffect: tool.skill.SkillCommonEffect;
            skillCommonEffect = new tool.skill.SkillCommonEffect(this, commonEffect.triggerParams.delay, commonEffect.triggerParams.customId, (cast commonEffect : Data.Mob_newSkill_commonEffects).trigger, commonEffect.triggerParams.minMaxRatio);
            skillCommonEffect.setTarget((cast commonEffect : Data.Mob_newSkill_commonEffects).target);
            if (commonEffect.effects.bump != null) {
                skillCommonEffect.initBump(commonEffect.effects.bump);
            }
            if (commonEffect.effects.cautiousBump != null) {
                skillCommonEffect.initCautiousBump(commonEffect.effects.cautiousBump);
            }
            if (commonEffect.effects.stun != null) {
                skillCommonEffect.initStun(cast(commonEffect.effects.stun, Float));
            }
            this.commonEffects.push(skillCommonEffect);
            this.addEventToSignal((cast commonEffect : Data.Mob_newSkill_commonEffects).trigger, skillCommonEffect);
        }
    }

    public function getCustomCommonEffectTarget(customId: String): Array<Entity> {
        return ([] : Array<Entity>);
    }

    public function useProjectilesFromMob(inf: { var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }): Void {
        this.projectiles = ([] : Array<tool.skill.SkillProjectile>);
        for (projectile in inf.projectile) {
            if (projectile == null) {
                continue;
            }
            var spawnRepeatCount: Int;
            spawnRepeatCount = projectile.spawnRepeat.count;
            for (i in 0...spawnRepeatCount) {
                var ang: Float;
                ang = cast(projectile.movement.ang, Float) + projectile.spawnRepeat.angOffset * i;
                var triggerParamsDelay: Float;
                triggerParamsDelay = projectile.triggerParams.delay;
                var var19: Float;
                var19 = cast(projectile.spawnRepeat.tick, Float);
                var19 *= i;
                var spawnDelay: Float;
                spawnDelay = triggerParamsDelay + var19;
                var skillProjectile: tool.skill.SkillProjectile;
                skillProjectile = new tool.skill.SkillProjectile((cast projectile : Data.Mob_newSkill_projectile).type, projectile.sprite, this, spawnDelay, projectile.triggerParams.customId, (cast projectile : Data.Mob_newSkill_projectile).trigger, projectile.triggerParams.minMaxRatio);
                skillProjectile.setMovementParams(projectile.movement.rangeCase, ang, projectile.movement.speed, projectile.movement.spawnOffsetPixel);
                skillProjectile.setTailParams((projectile.tail : Data.Mob_newSkill_projectile_tail).type, projectile.tail.color, projectile.tail.lineAlpha, projectile.tail.lineThickness);
                skillProjectile.setCollisionParams(projectile.collision.pierce, projectile.collision.ignoreWalls);
                this.projectiles.push(skillProjectile);
                this.addEventToSignal((cast projectile : Data.Mob_newSkill_projectile).trigger, skillProjectile);
            }
        }
    }

    public function getProjectile(id: String): tool.skill.SkillProjectile {
        return this.getProjectiles(id)[0];
    }

    public function getProjectiles(id: String): Array<tool.skill.SkillProjectile> {
        var newProjectiles: Array<tool.skill.SkillProjectile> = ([] : Array<tool.skill.SkillProjectile>);
        for (projectile in this.projectiles) {
            if (projectile.customId == id) {
                newProjectiles.push(projectile);
            }
        }
        return newProjectiles;
    }
}
