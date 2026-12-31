// This file has been completely decompiled.
package tool.skill;

import level.Platform;

class SkillCommonEffect extends tool.skill.SkillEvent {
    public var target: { var icon: Rows.ItemRowIcon; var id: String; };
    public var bumpX: Float;
    public var bumpY: Float;
    public var cautiousBumpX: Float;
    public var cautiousBumpY: Float;
    public var stunS: Float;

    public function new(skill: tool.skill.Skill, delay: Float, customId: String, trigger: { var desc: String; var icon: Rows.ItemRowIcon; var id: String; }, minMaxRatio: { var x: Float; var y: Float; }) {
        this.stunS = 0.0;
        this.cautiousBumpY = 0.0;
        this.cautiousBumpX = 0.0;
        this.bumpY = 0.0;
        this.bumpX = 0.0;
        super(skill, delay, customId, trigger, minMaxRatio);
        this.target = Data.skillTarget.byId.get("Self");
    }

    public function setTarget(target: { var icon: Rows.ItemRowIcon; var id: String; }): Void {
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
        var value: Float = this.cautiousBumpX * this.skill.owner.dir;
        var cautiousBumpY2: Float = this.cautiousBumpY;
        if (e.life > 0 && !e.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (e.dx + e.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (!(e.get_pf() == null)) {
                var eCellX: Float;
                eCellX = e.cx + e.xr;
                var left: Int;
                if (n == -1) {
                    left = e.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = e.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = eCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            } else {
                absDiff = 0.0;
            }
            if (value2 < absDiff) {
                e.bump(value, cautiousBumpY2, true);
            }
        }
    }

    public function triggerStun(e: Entity): Void {
        if (this.stunS == 0.0) {
            return;
        }
        e.setAffectS(8, this.stunS);
    }

    public function getEntitiesFromTarget(target: { var icon: Rows.ItemRowIcon; var id: String; }): Array<Entity> {
        var entities: Array<Entity> = ([] : Array<Entity>);
        var targetId: String = target.id;
        var entity: Entity;
        switch (targetId) {
            case "ClosestEnemy":
                entities.push(this.getClosestOpponent());
            case "Custom":
                var n: Int = 0;
                var customCommonEffectTarget: Array<Entity> = this.skill.getCustomCommonEffectTarget(this.customId);
                while (true) {
                    if (n >= customCommonEffectTarget.length) {
                        break;
                    }
                    entity = customCommonEffectTarget[n];
                    n++;
                    entities.push(entity);
                }
            case "Hero":
                entities.push(pr.Game.ME.hero);
            case "HitEnemy":
                var n2: Int = 0;
                var skillHitEntities: Array<Entity> = cast this.skill.hitEntities;
                while (true) {
                    if (n2 >= skillHitEntities.length) {
                        break;
                    }
                    entity = skillHitEntities[n2];
                    n2++;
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
            var team: tool.Team = skillOwner._team;
            opponent = team.opponentsIterator.reset(team);
        }
        while (opponent.hasNext()) {
            var opponent2: Entity;
            opponent2 = opponent.next();
            var skillOwner2: Entity = this.skill.owner;
            var dist: Float;
            if (opponent2 == null) {
                dist = 99999.0;
            } else {
                var skillOwnerX: Float = (skillOwner2.cx + skillOwner2.xr) * 24.0;
                var skillOwnerCenterY: Float = (skillOwner2.cy + skillOwner2.yr) * 24.0 - skillOwner2.hei * 0.5;
                var opponentX: Float = (opponent2.cx + opponent2.xr) * 24.0;
                var opponentCenterY: Float = (opponent2.cy + opponent2.yr) * 24.0 - opponent2.hei * 0.5;
                dist = Math.sqrt((skillOwnerX - opponentX) * (skillOwnerX - opponentX) + (skillOwnerCenterY - opponentCenterY) * (skillOwnerCenterY - opponentCenterY));
            }
            if (dist < closestDist) {
                closestOpponent = opponent2;
            }
        }
        return closestOpponent;
    }
}
