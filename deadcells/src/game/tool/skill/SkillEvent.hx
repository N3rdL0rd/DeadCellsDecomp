// This file has been completely decompiled.
package tool.skill;

class SkillEvent {
    public var canTrigger: Bool;
    public var skill: tool.skill.Skill;
    public var delay: Float;
    public var customId: String;
    public var skillTrigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
    public var curRatio: Float;
    public var minRatio: Float;
    public var maxRatio: Float;

    public function new(skill: tool.skill.Skill, delay: Float = 0.0, customId: String, trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, minMaxRatio: { var x: Float; var y: Float; }) {
        this.canTrigger = true;
        if (minMaxRatio == null) {
            minMaxRatio = { x: cast 0, y: 1.0 };
        }
        this.skill = skill;
        this.delay = delay;
        this.customId = customId;
        this.skillTrigger = trigger;
        this.minRatio = minMaxRatio.x;
        this.maxRatio = minMaxRatio.y;
    }

    public function tryTrigger(overrideDir: Null<Int>, ratio: Null<Float>): Bool {
        this.curRatio = cast(ratio, Float);
        if (this.skill != null && this.skill.owner != null && this.canTrigger) {
            if (!this.isInRatioRange()) {
                return false;
            }
            if (this.delay > 0.0) {
                this.skill.owner.delayer.addS(null, () -> {
        if (this.skill != null) {
            var skill2: tool.skill.Skill = this.skill;
            if (skill2.owner != null) {
                this.trigger(overrideDir);
                return;
            }
        }
        return;
    }, this.delay / this.skill.getCastSpeed());
                return true;
            }
            this.trigger(overrideDir);
            return true;
        }
        return false;
    }

    public function isInRatioRange(): Bool {
        return this.curRatio >= this.minRatio && this.curRatio <= this.maxRatio;
    }

    public function trigger(overrideDir: Null<Int>): Void {
    }

    public function update(): Void {
    }

    public function onDispose(): Void {
    }
}
