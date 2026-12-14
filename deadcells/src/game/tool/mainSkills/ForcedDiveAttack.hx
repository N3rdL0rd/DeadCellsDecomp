// This file has been completely decompiled.
package tool.mainSkills;

class ForcedDiveAttack extends tool.mainSkills.DiveAttack {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.ForcedDiveAttack);

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }, enableSfx: Bool = true) {
        super(hero, game, skillInfos);
        hero.mainSkillsManager.registerCustomSkill(this);
        this.sfxEnabled = enableSfx;
    }

    public override function isEnabled(): Bool {
        return false;
    }

    public override function canUse(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.destroy();
    }

    public override function getCLID(): Int {
        return tool.mainSkills.ForcedDiveAttack.__clid;
    }
}
