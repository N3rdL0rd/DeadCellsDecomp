// This file has been completely decompiled.
package tool.skill;

import libs.heaps.HParticle;

class SkillFx extends tool.skill.SkillEvent {
    public var id: String;
    public var allocMode: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
    public var innerColor: Null<Int>;
    public var outerColor: Null<Int>;
    public var offsetX: Float;
    public var offsetY: Float;
    public var scaleX: Float;
    public var scaleY: Float;
    public var speed: Float;
    public var alpha: Float;
    public var loopDur: Float;
    public var loopWhileTrigger: Bool;
    public var loopCond: (Void -> Bool);
    public var particle: HParticle;
    public var dir: Int;

    public function new(id: String, skill: tool.skill.Skill, startFrame: Int, customId: String, trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, minMaxRatio: { var x: Float; var y: Float; }) {
        this.alpha = 1.0;
        this.speed = 1.0;
        this.scaleY = 1.0;
        this.scaleX = 1.0;
        var delay: Float = skill.framesToSec(startFrame * 2);
        super(skill, delay, customId, trigger, minMaxRatio);
        this.id = id;
        this.allocMode = Data.fxAllocMode.byId.get("Add");
    }

    public function get_x(): Float {
        var skillOwner: Entity = this.skill.owner;
        return (skillOwner.cx + skillOwner.xr) * 24.0 + this.offsetX * this.dir;
    }

    public function get_y(): Float {
        var skillOwner: Entity = this.skill.owner;
        return (skillOwner.cy + skillOwner.yr) * 24.0 + this.offsetY;
    }

    public function setVisual(allocMode: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, innerColor: Null<Int>, outerColor: Null<Int>, alpha: Float = 1.0): Void {
        if (allocMode == null) {
            allocMode = Data.fxAllocMode.byId.get("Add");
        }
        this.allocMode = allocMode;
        this.innerColor = innerColor;
        this.outerColor = outerColor;
        this.alpha = alpha;
    }

    public function setTransform(offset: { var x: Float; var y: Float; }, scale: { var x: Float; var y: Float; }): Void {
        if (offset == null) {
            offset = { x: cast 0, y: cast 0 };
        }
        if (scale == null) {
            scale = { x: 1.0, y: 1.0 };
        }
        this.offsetX = offset.x;
        this.offsetY = offset.y;
        this.scaleX = scale.x;
        this.scaleY = scale.y;
    }

    public function setPlayParameters(speed: Float = 1.0, loopDur: Float = 0.0, loopWhileTrigger: Bool = false): Void {
        this.speed = speed;
        this.loopDur = loopDur;
        this.loopWhileTrigger = loopWhileTrigger;
        if (loopWhileTrigger) {
            var loopCondByTrigger: (Void -> Bool) = this.skill.getLoopCondByTrigger(this.skillTrigger);
            this.loopCond = () -> {
        if (loopCondByTrigger()) {
            return this.isInRatioRange();
        }
        return false;
    };
        }
    }

    public override function tryTrigger(overrideDir: Null<Int>, ratio: Null<Float>): Bool {
        var triggerSuccess: Bool = super.tryTrigger(overrideDir, ratio);
        if (triggerSuccess && this.loopCond != null) {
            this.canTrigger = false;
        }
        return triggerSuccess;
    }

    public override function trigger(overrideDir: Null<Int>): Void {
        var var2: Int;
        if (overrideDir != null) {
            var2 = cast(overrideDir, Int);
        } else {
            var2 = this.skill.owner.dir;
        }
        this.dir = var2;
        this.playFx();
    }

    public override function update(): Void {
        if (this.particle != null) {
            var particle2: HParticle = this.particle;
            var x2: Float = this.get_x();
            var y2: Float = this.get_y();
            particle2.x = x2;
            particle2.y = y2;
            if (this.loopWhileTrigger && !this.loopCond()) {
                this.particle.kill();
                this.canTrigger = true;
            }
        }
    }

    public override function onDispose(): Void {
        if (this.particle != null && this.loopWhileTrigger) {
            this.particle.kill();
        }
    }

    public dynamic function playFx(): Void {
        if (this.id != "") {
            this.particle = pr.Game.ME.curLevel.fx.playAnim(this.id, this.get_x(), this.get_y(), this.dir, this.scaleX, this.scaleY, this.speed * this.skill.getCastSpeed(), this.allocMode, this.alpha, this.loopWhileTrigger, this.loopDur);
        }
    }
}
