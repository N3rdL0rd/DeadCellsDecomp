// This file has been completely decompiled.
package tool.hero;

class HeroMainSkillsManager extends tool.HeroManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.HeroMainSkillsManager);

    public var skills: Array<tool.Cooldown.HeroMainSkill>;
    public var blackBoards: Array<tool.mainSkills.blackboards.MainSkillBlackBoard>;

    public function new(h: en.Hero, game: pr.Game) {
        var skill: tool.Cooldown.HeroMainSkill;
        super(h);
        this.skills = ([] : Array<tool.Cooldown.HeroMainSkill>);
        this.blackBoards = ([] : Array<tool.mainSkills.blackboards.MainSkillBlackBoard>);
        for (skillData in this.hero.get_infos().skills) {
            skill = tool.Cooldown.HeroMainSkill.create(h, game, skillData);
            this.skills.push(skill);
        }
    }

    public function getBlackBoard(type: Class<Dynamic>): tool.mainSkills.blackboards.MainSkillBlackBoard {
        var bb: tool.mainSkills.blackboards.MainSkillBlackBoard;
        var bb: tool.mainSkills.blackboards.MainSkillBlackBoard = null;
        for (bb_it in this.blackBoards) {
            bb = bb_it;
            if (Std.is(bb, type)) {
                return bb;
            }
        }
        bb = (cast Type.createInstance(type, []) : tool.mainSkills.blackboards.MainSkillBlackBoard);
        this.blackBoards.push(bb);
        return bb;
    }

    public override function init(): Void {
        super.init();
        for (skill in this.skills) {
            skill.init();
        }
    }

    public override function preUpdate(): Void {
        var skill: tool.Cooldown.HeroMainSkill = null;
        for (skill_it in this.skills) {
            skill = skill_it;
            skill.preUpdate();
        }
        for (skill in this.skills) {
            if (skill.isUsingInputs() && skill.prepare()) {
                break;
            }
        }
    }

    public override function fixedUpdate(): Void {
        for (skill in this.skills) {
            skill.fixedUpdate();
        }
    }

    public override function postUpdate(): Void {
        for (skill in this.skills) {
            skill.postUpdate();
        }
    }

    public override function dispose(): Void {
        var skills2: Array<tool.Cooldown.HeroMainSkill> = cast this.skills;
        skills2.splice(0, skills2.length);
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        super.onOwnerCooldownEnd(k, subIndex);
        for (skill in this.skills) {
            skill.onOwnerCooldownEnd(k, subIndex);
        }
    }

    public function registerCustomSkill(skill: tool.Cooldown.HeroMainSkill): Void {
        this.skills.push(skill);
        skill.init();
    }

    public function unregisterSkill(skill: tool.Cooldown.HeroMainSkill): Void {
        this.skills.remove(skill);
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
        for (skill in this.skills) {
            skill.onAffectChange(x, isActive);
        }
    }

    public function onEquippedItemsUpdated(duringHeroInit: Bool = false): Void {
        for (skill in this.skills) {
            skill.onEquippedItemsUpdated(duringHeroInit);
        }
    }

    public function onPickItem(from: Entity, i: tool.InventItem): Void {
        for (skill in this.skills) {
            skill.onPickItem(from, i);
        }
    }

    public function onUnlockItem(kind: String): Void {
        for (skill in this.skills) {
            skill.onUnlockItem(kind);
        }
    }

    public function onMobDeath(mob: en.Mob): Void {
        for (skill in this.skills) {
            skill.onMobDeath(mob);
        }
    }

    public function onUse(inter: en.Interactive): Void {
        for (skill in this.skills) {
            skill.onUse(inter);
        }
    }

    public function getMainSkill(type: Class<Dynamic>): tool.Cooldown.HeroMainSkill {
        for (skill in this.skills) {
            if (Std.is(skill, type)) {
                return skill;
            }
        }
        return null;
    }

    public function getEnabledMainSkill(type: Class<Dynamic>): tool.Cooldown.HeroMainSkill {
        for (skill in this.skills) {
            if (Std.is(skill, type) && skill.isEnabled()) {
                return skill;
            }
        }
        return null;
    }

    public function cancelMainSkills(type: Class<Dynamic>): Void {
        for (skill in this.skills) {
            if (type != null && !Std.is(skill, type)) {
                continue;
            }
            skill.cancel();
        }
    }

    public function tryInterruptBy(heroSkill: tool.Cooldown.HeroMainSkill): Bool {
        for (skill in this.skills) {
            if (skill.isActive()) {
                return skill.tryInterruptBy(heroSkill);
            }
        }
        return false;
    }

    public function shouldHaveSmallHitbox(): Bool {
        for (skill in this.skills) {
            if (skill.shouldHaveSmallHitbox()) {
                return true;
            }
        }
        return false;
    }

    public function canWallGrab(): Bool {
        for (skill in this.skills) {
            if (!skill.canWallGrab()) {
                return false;
            }
        }
        return true;
    }

    public function canJumpThroughUp(): Bool {
        for (skill in this.skills) {
            if (!skill.canJumpThroughUp()) {
                return false;
            }
        }
        return true;
    }

    public function canPreventStuckInWall(cx: Int, cy: Int): Bool {
        for (skill in this.skills) {
            if (skill.canPreventStuckInWall(cx, cy)) {
                return true;
            }
        }
        return false;
    }

    public function canBreakDoors(): Bool {
        for (skill in this.skills) {
            if (skill.canBreakDoors()) {
                return true;
            }
        }
        return false;
    }

    public function canBreakTiles(): Bool {
        for (skill in this.skills) {
            if (skill.canBreakTiles()) {
                return true;
            }
        }
        return false;
    }

    public function canUseInteractive(inter: en.Interactive): Bool {
        for (skill in this.skills) {
            if (!skill.canUseInteractive(inter)) {
                return false;
            }
        }
        return true;
    }

    public function isItemUseful(item: tool.InventItem): Bool {
        for (skill in this.skills) {
            if (!skill.isItemUseful(item)) {
                return false;
            }
        }
        return true;
    }

    public function startDoubleJumpTutorial(): Void {
        var jmpSkill: tool.mainSkills.AirJump;
        for (skill in this.skills) {
            if (Std.is(skill, tool.mainSkills.AirJump)) {
                jmpSkill = (cast skill : tool.mainSkills.AirJump);
                jmpSkill.startDoubleJumpTutorial();
                return;
            }
        }
    }

    public function updateHealingTimers(): Void {
        var healSkill: tool.mainSkills.Heal;
        for (skill in this.skills) {
            if (!Std.is(skill, tool.mainSkills.Heal)) {
                continue;
            }
            healSkill = (cast skill : tool.mainSkills.Heal);
            healSkill.updateHealingTimers();
        }
    }

    public override function getCLID(): Int {
        return tool.hero.HeroMainSkillsManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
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
        super.serialize(__ctx);
        var skills2: Array<tool.Cooldown.HeroMainSkill> = cast this.skills;
        if (skills2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var21: Int = skills2.length + 1;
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
            for (var10 in skills2) {
                __ctx.addKnownRef(var10);
            }
        }
        var blackBoards2: Array<tool.mainSkills.blackboards.MainSkillBlackBoard> = cast this.blackBoards;
        if (blackBoards2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var66: Int = blackBoards2.length + 1;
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
            for (var14 in blackBoards2) {
                __ctx.addKnownRef(var14);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("skills");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.HeroMainSkill") : Dynamic)));
        schema.fieldsNames.push("blackBoards");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.mainSkills.blackboards.MainSkillBlackBoard") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.hero.HeroMainSkillsManager.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<tool.Cooldown.HeroMainSkill>;
        var e0: tool.Cooldown.HeroMainSkill;
        var var49: Array<tool.mainSkills.blackboards.MainSkillBlackBoard>;
        var e01: tool.mainSkills.blackboards.MainSkillBlackBoard;
        super.unserialize(__ctx);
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
            var8 = ([] : Array<tool.Cooldown.HeroMainSkill>);
            var var33: Int = var22 - 1;
            for (var11 in 0...var33) {
                e0 = (cast __ctx.getRef(tool.Cooldown.HeroMainSkill, tool.Cooldown.HeroMainSkill.__clid) : tool.Cooldown.HeroMainSkill);
                var8[var11] = e0;
            }
        }
        this.skills = var8;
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
            var49 = ([] : Array<tool.mainSkills.blackboards.MainSkillBlackBoard>);
            var var55: Int = var39 - 1;
            for (var56 in 0...var55) {
                e01 = (cast __ctx.getRef(tool.mainSkills.blackboards.MainSkillBlackBoard, tool.mainSkills.blackboards.MainSkillBlackBoard.__clid) : tool.mainSkills.blackboards.MainSkillBlackBoard);
                var49[var56] = e01;
            }
        }
        this.blackBoards = var49;
    }
}
