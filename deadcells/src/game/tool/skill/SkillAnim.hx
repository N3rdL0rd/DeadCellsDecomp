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
        super(skill, 0.0, null, null, null);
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
        var play2: AnimManager = spr.get_anim().play(this.name, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = this.speed;
        }
        if (this.loop) {
            var durationF: Null<Int> = null;
            if (this.duration != null) {
                durationF = Std.int(this.skill.secToFrames(cast(this.duration, Float)));
            }
            spr.get_anim().loop(durationF);
        } else {
            if (this.duration != null) {
                var anim2: AnimManager;
                anim2 = spr.get_anim();
                var duration2: Float;
                duration2 = cast(this.duration, Float);
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    var sprLib: SpriteLib;
                    sprLib = anim2.spr.lib;
                    var group2: String;
                    group2 = anim2.stack[0].group;
                    var var25: LibGroup;
                    if (group2 == null) {
                        var25 = sprLib.currentGroup;
                    } else {
                        var25 = sprLib.groups.get(group2);
                    }
                    anim2.stack[anim2.stack.length - 1].speed = var25.anim.length * (1.0 / duration2 / 30.0);
                }
            }
        }
    }
}
