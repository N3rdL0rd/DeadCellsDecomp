// This file has been completely decompiled.
package tool.skill;

import level.LevelAudio.Event;
class SkillSound extends tool.skill.SkillEvent {
    public var sound: hxd.res.Sound;
    public var path: String;
    public var fadeIn: Float;
    public var fadeOut: Float;
    public var pitch: Null<Float>;
    public var volume: Float;
    public var spatialized: Bool;
    public var holdWhileTrigger: Bool;
    public var loopWhileHeld: Bool;
    public var holdCond: (Void -> Bool);

    public function new(path: String, skill: tool.skill.Skill, delay: Float, customId: String, trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, minMaxRatio: { var x: Float; var y: Float; }) {
        this.spatialized = true;
        this.volume = 1.0;
        super(skill, delay, customId, trigger, minMaxRatio);
        this.path = path;
        this.sound = hxd.Res.load(path).toSound();
    }

    public function setPlayParams(fadeInOutDur: { var x: Float; var y: Float; }, pitch: Null<Float>, volume: Float = 1.0, spatialized: Bool = true): Void {
        if (fadeInOutDur == null) {
            fadeInOutDur = { x: cast 0, y: cast 0 };
        }
        this.fadeIn = fadeInOutDur.x;
        this.fadeOut = fadeInOutDur.y;
        this.pitch = pitch;
        this.volume = volume;
        this.spatialized = spatialized;
    }

    public function setLoopParams(holdWhileTrigger: Bool = false, loopWhileHeld: Bool = false): Void {
        this.holdWhileTrigger = holdWhileTrigger;
        this.loopWhileHeld = loopWhileHeld;
        if (holdWhileTrigger) {
            this.holdCond = this.skill.getLoopCondByTrigger(this.skillTrigger);
        }
    }

    public override function tryTrigger(overrideDir: Null<Int>, ratio: Null<Float>): Bool {
        var triggerSuccess: Bool = super.tryTrigger(overrideDir, ratio);
        if (triggerSuccess && this.holdCond != null) {
            this.canTrigger = false;
        }
        return triggerSuccess;
    }

    public override function trigger(overrideDir: Null<Int>): Void {
        var event: Event = null;
        if (this.spatialized) {
            event = pr.Game.ME.curLevel.lAudio.playEventOn(this.sound, this.skill.owner, this.volume, this.pitch, null);
        } else {
            event = pr.Game.ME.curLevel.lAudio.playEvent(this.sound, this.volume, this.pitch, null);
        }
        event.fadeInOut(this.fadeIn, this.fadeOut);
        if (this.holdCond != null) {
            var fadeOut: Null<Float> = null;
            event.holdWhile(this.holdCond, this.loopWhileHeld, fadeOut, null);
        }
    }

    public override function update(): Void {
        if (this.holdWhileTrigger && !this.holdCond()) {
            this.canTrigger = true;
        }
    }
}
