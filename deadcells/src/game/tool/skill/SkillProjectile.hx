// This file has been completely decompiled.
package tool.skill;

class SkillProjectile extends tool.skill.SkillEvent {
    public var type: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
    public var sprite: String;
    public var range: Float;
    public var ang: Float;
    public var speed: Float;
    public var offsetX: Float;
    public var offsetY: Float;
    public var tailType: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
    public var tailColor: Null<Int>;
    public var tailLineAlpha: Float;
    public var tailLineThickness: Null<Float>;
    public var pierce: Int;
    public var ignoreWalls: Bool;

    public dynamic function spawnCustomBullet(skillData: tool.atk.AttackData, ang: Float): en.Bullet {
        return null;
    }

    public dynamic function customTail(): Void {
    }

    public function new(type: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, sprite: String, skill: tool.skill.Skill, delay: Float, customId: String, trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, minMaxRatio: { var x: Float; var y: Float; }) {
        super(skill, delay, customId, trigger, minMaxRatio);
        this.type = type;
        this.sprite = sprite;
    }

    public function setMovementParams(range: Float, ang: Float, speed: Float, offset: { var x: Float; var y: Float; }): Void {
        if (offset == null) {
            offset = { x: cast 0, y: cast 0 };
        }
        this.range = range;
        this.ang = ang;
        this.speed = speed;
        this.offsetX = offset.x;
        this.offsetY = offset.y;
    }

    public function setTailParams(tailType: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, tailColor: Null<Int>, tailLineAlpha: Float = 1.0, tailLineThickness: Null<Float>): Void {
        this.tailType = tailType;
        this.tailColor = tailColor;
        this.tailLineAlpha = tailLineAlpha;
        this.tailLineThickness = tailLineThickness;
    }

    public function setCollisionParams(pierce: Int, ignoreWalls: Bool = false): Void {
        this.pierce = pierce;
        this.ignoreWalls = ignoreWalls;
    }

    public override function trigger(overrideDir: Null<Int>): Void {
        var bullet: en.Bullet;
        var dir: Null<Int> = (overrideDir != null ? overrideDir : this.skill.owner.dir);
        var angOffset: Float = this.ang * 0.017453292519943295 * cast(dir, Int);
        var realAng: Float = (this.skill.owner.dir == 1 ? 0.0 : 3.14) - angOffset;
        var skillData: tool.atk.AttackData = this.skill.createAttackData();
        var typeId: String = this.type.id;
        switch ((typeId : SwitchCases.IdCase2)) {
            case "Custom":
                bullet = this.spawnCustomBullet(skillData, realAng);
            case "Default":
                bullet = this.spawnDefaultBullet(skillData, realAng);
        }
        bullet.maxDist = this.range * 24.0;
        bullet.offsetOrigin(this.offsetX, this.offsetY);
        var tailTypeId: String = this.tailType.id;
        switch (tailTypeId) {
            case "Dots":
                bullet.tail = en.BulletTail.Dots(cast(this.tailColor, Int));
            case "Line":
                bullet.tail = en.BulletTail.Line(cast(this.tailColor, Int), this.tailLineAlpha, this.tailLineThickness);
            case "LineDots":
                bullet.tail = en.BulletTail.LineDots(cast(this.tailColor, Int));
            default:
                bullet.tail = en.BulletTail.None;
        }
        if (this.customTail != null) {
            bullet.doExtraTail = this.customTail;
        }
        bullet.pierceCount += this.pierce;
        bullet.ignoreWalls = this.ignoreWalls;
    }

    public function spawnDefaultBullet(skillData: tool.atk.AttackData, ang: Float): en.Bullet {
        var var4: Null<Float> = this.speed;
        var var6: String = this.sprite;
        if (var6 == null) {
            var6 = "smallArrow";
        }
        if (var4 == null) {
            var4 = 1.0;
        }
        var bullet: en.Bullet = new en.Bullet(this.skill.owner, skillData, ang, var4, var6);
        bullet.init();
        return bullet;
    }

}
