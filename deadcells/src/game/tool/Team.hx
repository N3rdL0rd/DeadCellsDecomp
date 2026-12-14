// This file has been completely decompiled.
package tool;

class Team implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Team);

    public var members: Array<Entity>;
    public var _targetHelper: tool.TargetHelper;
    public var targetHelper: tool.TargetHelper;
    public var opposingTeams: Array<tool.Team>;
    public var opponentsIterator: tool.Team.TeamIterator;
    public var opponentMobsIterator: tool.Team.TeamMobIterator;
    public var asMobs: Array<en.Mob>;
    public var teamSignals: tool.signals.TeamSignals;
    public var __uid: Int;

    public function new() {
        var var8: Int = hxbit.Serializer.SEQ << 24;
        var var11: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var11;
        this.__uid = var8 | var11;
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
        var lvlEntities: { function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; };
        var var8: Entity;
        var i: Int = 0;
        while (i < this.members.length) {
            lvlEntities = lvl.entities;
            var8 = this.members[i];
            if (Lambda.has(lvlEntities, var8)) {
                i++;
            } else {
                this.members.splice(i, 1);
            }
        }
        this.init();
    }

    public function init(): Void {
        var m: en.Mob;
        this.teamSignals = new tool.signals.TeamSignals();
        this.opponentsIterator = new tool.Team.TeamIterator(this);
        this.opponentMobsIterator = new tool.Team.TeamMobIterator(this);
        this.asMobs = ([] : Array<en.Mob>);
        for (e in this.members) {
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

    public function getCLID(): Int {
        return tool.Team.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var members2: Array<Entity> = cast this.members;
        if (members2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var21: Int = members2.length + 1;
            if (var21 >= 0 && var21 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var21;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var21);
                @:privateAccess out5.pos += 4;
            }
            for (var10 in members2) {
                __ctx.addKnownRef(var10);
            }
        }
        var opposingTeams2: Array<tool.Team> = cast this.opposingTeams;
        if (opposingTeams2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var66: Int = opposingTeams2.length + 1;
            if (var66 >= 0 && var66 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var66;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var66);
                @:privateAccess out9.pos += 4;
            }
            for (var14 in opposingTeams2) {
                __ctx.addKnownRef(var14);
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("members");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("Entity") : Dynamic)));
        schema.fieldsNames.push("opposingTeams");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.Team") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Team.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<Entity>;
        var e0: Entity;
        var var49: Array<tool.Team>;
        var e01: tool.Team;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var22: Int = input2.get(inPos2);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var22 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<Entity>);
            var var33: Int = var22 - 1;
            for (var11 in 0...var33) {
                e0 = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
                var8[var11] = e0;
            }
        }
        this.members = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var37: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var39: Int = input3.get(inPos3);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var39 == 0) {
            var49 = null;
        } else {
            var49 = ([] : Array<tool.Team>);
            var var55: Int = var39 - 1;
            for (var56 in 0...var55) {
                e01 = (cast __ctx.getRef(tool.Team, tool.Team.__clid) : tool.Team);
                var49[var56] = e01;
            }
        }
        this.opposingTeams = var49;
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
        var memberIdx2: Int = this.memberIdx;
        var asMobs2: Array<en.Mob> = cast this.team.opposingTeams[this.teamIdx].asMobs;
        if (memberIdx2 >= asMobs2.length) {
            this.teamIdx++;
            this.memberIdx = 0;
        }
        return member;
    }
}
