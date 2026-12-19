// This file has been completely decompiled.
package tool.skill;

import level.Platform;

class SkillCommonEffect extends tool.skill.SkillEvent {
    public var target: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; };
    public var bumpX: Float;
    public var bumpY: Float;
    public var cautiousBumpX: Float;
    public var cautiousBumpY: Float;
    public var stunS: Float;

    public function new(skill: tool.skill.Skill, delay: Float, customId: String, trigger: { var desc: String; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }, minMaxRatio: { var x: Float; var y: Float; }) {
        this.stunS = 0.0;
        this.cautiousBumpY = 0.0;
        this.cautiousBumpX = 0.0;
        this.bumpY = 0.0;
        this.bumpX = 0.0;
        super(skill, delay, customId, trigger, minMaxRatio);
        this.target = Data.skillTarget.byId.get("Self");
    }

    public function setTarget(target: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }): Void {
        this.target = target;
    }

    public function initBump(bump: { var x: Float; var y: Float; }): Void {
        if (bump == null) {
            bump = { x: cast 0, y: cast 0 };
        }
        this.bumpX = bump.x;
        this.bumpY = bump.y;
    }

    public function initCautiousBump(cautiousBump: { var x: Float; var y: Float; }): Void {
        if (cautiousBump == null) {
            cautiousBump = { x: cast 0, y: cast 0 };
        }
        this.cautiousBumpX = cautiousBump.x;
        this.cautiousBumpY = cautiousBump.y;
    }

    public function initStun(stunS: Float): Void {
        this.stunS = stunS;
    }

    public override function trigger(overrideDir: Null<Int>): Void {
        var entities: Array<Entity> = this.getEntitiesFromTarget(this.target);
        for (e in entities) {
            this.triggerBump(e);
            this.triggerCautiousBump(e);
            this.triggerStun(e);
        }
    }

    public function triggerBump(e: Entity): Void {
        if (this.bumpX == 0.0 && this.bumpY == 0.0) {
            return;
        }
        e.bump(this.bumpX * this.skill.owner.dir, this.bumpY, null);
    }

    public function triggerCautiousBump(e: Entity): Void {
        if (this.cautiousBumpX == 0.0 && this.cautiousBumpY == 0.0) {
            return;
        }
        var var24: Float = this.cautiousBumpX * this.skill.owner.dir;
        var cautiousBumpY2: Float = this.cautiousBumpY;
        if (e.life > 0 && !e.destroyed) {
            var var27: Int = (var24 > 0.0 ? 1 : -1);
            var var34: Float = 0.5 + (e.dx + e.bdx + (var24 < 0.0 ? -var24 : var24)) * 5.0;
            var var36: Float;
            if (!(e.get_pf() == null)) {
                var var40: Float;
                var40 = e.cx + e.xr;
                var var42: Int;
                if (var27 == -1) {
                    var42 = e.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = e.get_pf();
                    var42 = pf.left + pf.wid - 1 + 1;
                }
                var var49: Float;
                var49 = var40 - var42;
                var36 = (var49 < 0.0 ? -var49 : var49);
            } else {
                var36 = 0.0;
            }
            if (var34 < var36) {
                e.bump(var24, cautiousBumpY2, true);
            }
        }
    }

    public function triggerStun(e: Entity): Void {
        if (this.stunS == 0.0) {
            return;
        }
        e.setAffectS(8, this.stunS);
    }

    public function getEntitiesFromTarget(target: { var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; }): Array<Entity> {
        var entities: Array<Entity> = ([] : Array<Entity>);
        var targetId: String = target.id;
        var entity: Entity;
        switch (targetId) {
            case "ClosestEnemy":
                entities.push(this.getClosestOpponent());
            case "Custom":
                var var46: Int = 0;
                var customCommonEffectTarget: Array<Entity> = this.skill.getCustomCommonEffectTarget(this.customId);
                while (true) {
                    if (var46 >= customCommonEffectTarget.length) {
                        break;
                    }
                    entity = customCommonEffectTarget[var46];
                    var46++;
                    entities.push(entity);
                }
            case "Hero":
                entities.push(pr.Game.ME.hero);
            case "HitEnemy":
                var var52: Int = 0;
                var skillHitEntities: Array<Entity> = cast this.skill.hitEntities;
                while (true) {
                    if (var52 >= skillHitEntities.length) {
                        break;
                    }
                    entity = skillHitEntities[var52];
                    var52++;
                    entities.push(entity);
                }
            case "Self":
                entities.push(this.skill.owner);
        }
        return entities;
    }

    public function getClosestOpponent(): Entity {
        var closestOpponent: Entity = null;
        var closestDist: Float = 99999.0;
        var skillOwner: Entity = this.skill.owner;
        var opponent: tool.Team.TeamIterator;
        if (skillOwner._team == null) {
            opponent = null;
        } else {
            var var20: tool.Team = skillOwner._team;
            opponent = var20.opponentsIterator.reset(var20);
        }
        while (opponent.hasNext()) {
            var opponent1: Entity;
            opponent1 = opponent.next();
            var skillOwner2: Entity = this.skill.owner;
            var dist: Float;
            if (opponent1 == null) {
                dist = 99999.0;
            } else {
                var var27: Float = (skillOwner2.cx + skillOwner2.xr) * 24.0;
                var var35: Float = (skillOwner2.cy + skillOwner2.yr) * 24.0 - skillOwner2.hei * 0.5;
                var var41: Float = (opponent1.cx + opponent1.xr) * 24.0;
                var var49: Float = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5;
                dist = Math.sqrt((var27 - var41) * (var27 - var41) + (var35 - var49) * (var35 - var49));
            }
            if (dist < closestDist) {
                closestOpponent = opponent1;
            }
        }
        return closestOpponent;
    }
}
