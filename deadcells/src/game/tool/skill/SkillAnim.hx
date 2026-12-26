// This file has been completely decompiled.
package tool.skill;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;

class SkillAnim extends tool.skill.SkillEvent {
    public var name: String;
    public var speed: Float;
    public var duration: Null<Float>;
    public var loop: Bool;

    public function new(skill: tool.skill.Skill, name: String, speed: Float = 1.0, duration: Null<Float>, loop: Bool = false) {
        super(skill, (null : String), null, null);
        this.name = name;
        this.speed = speed;
        this.duration = duration;
        this.loop = loop;
    }

    public override function trigger(overrideDir: Null<Int>): Void {
        if (this.name == null || this.name == "" || this.skill.owner == null || this.skill.owner.spr == null || this.skill.owner.spr.get_anim() == null) {
            return;
        }
        var spr: HSprite = this.skill.owner.spr;
        var anim: AnimManager = spr.get_anim().play(this.name, null, null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
        if (this.loop) {
            var durationF: Null<Int> = null;
            if (this.duration != null) {
                durationF = Std.int(this.skill.secToFrames(cast(this.duration, Float)));
            }
            spr.get_anim().loop(durationF);
        } else {
            if (this.duration != null) {
                anim = spr.get_anim();
                var duration2: Float;
                duration2 = cast(this.duration, Float);
                if (!anim.destroyed && anim.stack.length > 0) {
                    var sprLib: SpriteLib;
                    sprLib = anim.spr.lib;
                    var group2: String;
                    group2 = anim.stack[0].group;
                    var var25: LibGroup = (group2 == null ? sprLib.currentGroup : sprLib.groups.get(group2));
                    var speed2: Float;
                    speed2 = var25.anim.length * (1.0 / duration2 / 30.0);
                    anim.stack[anim.stack.length - 1].speed = speed2;
                }
            }
        }
    }
}
