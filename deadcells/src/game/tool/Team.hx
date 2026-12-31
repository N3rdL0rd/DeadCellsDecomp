// This file has been completely decompiled.
package tool;

class Team implements hxbit.Serializable {
    @:s public var members: Array<Entity>;
    public var _targetHelper: tool.TargetHelper;
    public var targetHelper: tool.TargetHelper;
    @:s public var opposingTeams: Array<tool.Team>;
    public var opponentsIterator: tool.Team.TeamIterator;
    public var opponentMobsIterator: tool.Team.TeamMobIterator;
    public var asMobs: Array<en.Mob>;
    public var teamSignals: tool.signals.TeamSignals;

    public function new() {
        this.members = ([] : Array<Entity>);
        this.init();
    }

    public function get_targetHelper(): tool.TargetHelper {
        if (this._targetHelper == null) {
            this._targetHelper = new tool.TargetHelper(([] : Array<Entity>));
        }
        return this._targetHelper;
    }

    public function onReload(lvl: pr.Level): Void {
        var i: Int = 0;
        while (i < this.members.length) {
            var lvlEntities: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; };
            lvlEntities = lvl.entities;
            var member: Entity;
            member = this.members[i];
            if (Lambda.has(lvlEntities, member)) {
                i++;
            } else {
                this.members.splice(i, 1);
            }
        }
        this.init();
    }

    public function init(): Void {
        this.teamSignals = new tool.signals.TeamSignals();
        this.opponentsIterator = new tool.Team.TeamIterator(this);
        this.opponentMobsIterator = new tool.Team.TeamMobIterator(this);
        this.asMobs = ([] : Array<en.Mob>);
        for (e in this.members) {
            var m: en.Mob;
            m = Std.downcast(e, en.Mob);
            if (m != null) {
                this.asMobs.push(m);
            }
            for (t in this.opposingTeams) {
                t.get_targetHelper().add(e);
            }
        }
    }

    public function addMember(e: Entity): Void {
        this.members.push(e);
        var m: en.Mob = Std.downcast(e, en.Mob);
        if (m != null) {
            this.asMobs.push(m);
        }
        for (t in this.opposingTeams) {
            t.get_targetHelper().add(e);
            t.teamSignals.opponentAdded.dispatch(e);
        }
    }

    public function removeMember(e: Entity): Void {
        if (this.members.remove(e)) {
            var m: en.Mob = Std.downcast(e, en.Mob);
            if (m != null) {
                this.asMobs.remove(m);
            }
            for (t in this.opposingTeams) {
                for (c in t.get_targetHelper().currents) {
                    if (c.e == e) {
                        t.get_targetHelper().remove(e);
                        break;
                    }
                }
            }
        }
    }
}

class TeamIterator {
    public var team: tool.Team;
    public var teamIdx: Int;
    public var memberIdx: Int;
    public var opposingTeamMembers: Array<Entity>;

    public function new(t: tool.Team) {
        this.reset(t);
    }

    public function reset(t: tool.Team): tool.Team.TeamIterator {
        if (t != null) {
            this.teamIdx = 0;
            this.memberIdx = 0;
            this.team = t;
            if (this.team.opposingTeams != null && this.team.opposingTeams.length > 0) {
                this.opposingTeamMembers = this.team.opposingTeams[this.teamIdx].members;
            }
        }
        return this;
    }

    public function hasNext(): Bool {
        return this.teamIdx < this.team.opposingTeams.length && this.memberIdx < this.opposingTeamMembers.length;
    }

    public function next(): Entity {
        var member: Entity = this.opposingTeamMembers[this.memberIdx++];
        if (this.memberIdx >= this.opposingTeamMembers.length) {
            this.teamIdx++;
            if (this.teamIdx < this.team.opposingTeams.length) {
                this.opposingTeamMembers = this.team.opposingTeams[this.teamIdx].members;
            } else {
                this.opposingTeamMembers = null;
            }
            this.memberIdx = 0;
        }
        return member;
    }

    public function toArray(): Array<Entity> {
        var ret: Array<Entity> = ([] : Array<Entity>);
        for (opposingTeam in this.team.opposingTeams) {
            ret = cast ret.concat(cast opposingTeam.members);
        }
        return ret;
    }
}

class TeamMobIterator {
    public var team: tool.Team;
    public var teamIdx: Int;
    public var memberIdx: Int;

    public function new(t: tool.Team) {
        this.reset(t);
    }

    public function reset(t: tool.Team): tool.Team.TeamMobIterator {
        this.team = t;
        this.teamIdx = 0;
        this.memberIdx = 0;
        return this;
    }

    public function hasNext(): Bool {
        if (this.team.opposingTeams != null && this.teamIdx < this.team.opposingTeams.length) {
            if (this.team.opposingTeams[this.teamIdx] != null) {
                return this.memberIdx < this.team.opposingTeams[this.teamIdx].asMobs.length;
            }
        }
        return false;
    }

    public function next(): en.Mob {
        var member: en.Mob = this.team.opposingTeams[this.teamIdx].asMobs[this.memberIdx++];
        var memberIdx: Int = this.memberIdx;
        var asMobs: Array<en.Mob> = cast this.team.opposingTeams[this.teamIdx].asMobs;
        if (memberIdx >= asMobs.length) {
            this.teamIdx++;
            this.memberIdx = 0;
        }
        return member;
    }
}
