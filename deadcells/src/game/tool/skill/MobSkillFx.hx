// This file has been completely decompiled.
package tool.skill;

class MobSkillFx extends tool.skill.SkillFx {
    public function new(id: String, skill: tool.skill.Skill, startFrame: Int, customId: String, trigger: { var desc: String; var icon: Rows.ItemRowIcon; var id: String; }, minMaxRatio: { var x: Float; var y: Float; }) {
        super(id, skill, startFrame, customId, trigger, minMaxRatio);
    }

    public override function trigger(overrideDir: Null<Int>): Void {
        var dir: Null<Int> = (overrideDir != null ? overrideDir : this.skill.owner.dir);
        this.particle = pr.Game.ME.curLevel.fx.playMobAnim(this.id, super.get_x(), super.get_y(), cast(dir, Int), this.scaleX, this.scaleY, this.speed * this.skill.getCastSpeed(), this.allocMode, this.alpha, this.loopWhileTrigger, this.loopDur, null);
    }
}
