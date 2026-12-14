// This file has been completely decompiled.
package tool.hero;

import tool.skill.OldSkill;

import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class HeroActiveSkill implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.HeroActiveSkillsManager.HeroActiveSkill);

    public var posId: Int;
    public var entities: Array<en.Active>;
    public var timers: { var chargeF: Float; var coolDownF: Float; };
    public var key: Int;
    public var skill: OldSkill;
    public var uiSnd: hxd.res.Sound;
    public var maxUses: Int;
    public var cdPerUseF: Float;
    public var oldCdF: Float;
    public var hasMultipleUses: Bool;
    public var __uid: Int;

    public function new(p: Int) {
        var var9: Int = hxbit.Serializer.SEQ << 24;
        var var12: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var12;
        this.__uid = var9 | var12;
        this.posId = p;
        this.entities = ([] : Array<en.Active>);
    }

    public function get_usesLeft(): Int {
        var cooldownMaxF: Float = this.skill.coolDownMaxF;
        var cooldownF: Float = this.skill.coolDownF;
        if (cooldownMaxF < cooldownF) {
            return 0;
        }
        return Std.int((cooldownMaxF - cooldownF) / this.cdPerUseF);
    }

    public function getNextUseCooldownF(): Float {
        if (this.skill == null) {
            return 0.0;
        }
        var cdLeftF: Float = this.skill.coolDownMaxF - this.skill.coolDownF;
        var cdOfNextUseF: Float = cdLeftF - this.cdPerUseF * this.get_usesLeft();
        if (cdOfNextUseF < 0.0) {
            return this.cdPerUseF;
        }
        return cdOfNextUseF;
    }

    public function getNextUseCooldownRatio(): Float {
        return this.getNextUseCooldownF() / this.cdPerUseF;
    }

    public function dispose(): Void {
        this.skill.destroyed = true;
        this.killEntities();
        this.entities = null;
    }

    public function prepareSave(): Bool {
        if (this.skill != null) {
            this.timers = this.skill.getTimersState();
        }
        return true;
    }

    public function init(s: OldSkill): Void {
        this.skill = s;
    }

    public function restoreTimers(): Void {
        if (this.skill != null) {
            this.skill.setTimersState(this.timers);
        }
    }

    public function registerEntity(e: en.Active, unshift: Bool = false): Void {
        if (this.entities == null) {
            return;
        }
        if (unshift) {
            this.entities.unshift(e);
        } else {
            this.entities.push(e);
        }
    }

    public function gcEntities(): Void {
        for (entity in this.entities.copy()) {
            if (entity == null || !entity.destroyed) {
                continue;
            }
            this.entities.remove(entity);
        }
    }

    public function killEntities(threshold: Int = 0): Void {
        if (this.entities == null) {
            return;
        }
        var entityCount: Int = 0;
        for (entity in this.entities.copy()) {
            if (entity == null) {
                continue;
            }
            entityCount++;
            if (threshold > 0 && entityCount < threshold) {
                continue;
            }
            if (!entity.destroyed && entity._level == pr.Game.ME.curLevel) {
                entity.kill();
            } else {
                entity.destroy();
            }
            this.entities.remove(entity);
        }
    }

    public function countEntities(): Int {
        if (this.entities == null) {
            return 0;
        }
        var entityCount: Int = 0;
        for (entity in this.entities) {
            if (entity != null) {
                entityCount++;
            }
        }
        return entityCount;
    }

    public function useActiveItem(ii: tool.InventItem): Void {
        this.skill.useActiveItem(ii);
        this.maxUses = 1;
        if (ii.hasAffix("DoubleUse")) {
            this.maxUses = 2;
        }
        this.hasMultipleUses = this.maxUses > 1;
        this.initCdPerUse();
    }

    public function initCdPerUse(): Void {
        this.cdPerUseF = this.skill.coolDownMaxF / this.maxUses;
        if (this.maxUses > 1) {
            this.skill.dynHasCooldown = () -> this.get_usesLeft() <= 0;
        }
    }

    public function startCooldown(overrideS: Null<Float>): Void {
        if (this.maxUses > 1 && overrideS == null) {
            var skill2: OldSkill = this.skill;
            var curCdS: Float = skill2.framesToSec(skill2.coolDownF);
            var cdPerUseS: Float = Main.ME.framesToSec(this.cdPerUseF);
            this.skill.startCooldown(curCdS + cdPerUseS);
        } else {
            this.skill.startCooldown(overrideS);
        }
    }

    public function getCLID(): Int {
        return tool.hero.HeroActiveSkillsManager.HeroActiveSkill.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        var posId2: Int = this.posId;
        if (posId2 >= 0 && posId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = posId2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), posId2);
            @:privateAccess out4.pos += 4;
        }
        var entities2: Array<en.Active> = cast this.entities;
        if (entities2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var var56: Int = entities2.length + 1;
            if (var56 >= 0 && var56 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var56;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var56);
                @:privateAccess out8.pos += 4;
            }
            for (var11 in entities2) {
                __ctx.addKnownRef(var11);
            }
        }
        var v: { var chargeF: Float; var coolDownF: Float; } = this.timers;
        if (v == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 0;
        } else {
            var fbits: Int = 0;
            var var100: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b8 = (@:privateAccess out10.b);
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = var100;
            } else {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b9 = (@:privateAccess out11.b);
                pos9 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos9 + 1;
                b9[pos9] = 128;
                out12 = __ctx.out;
                if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                    (@:privateAccess out12.__expand(0));
                }
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), var100);
                @:privateAccess out12.pos += 4;
            }
            var vChargeF: Float = v.chargeF;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            if ((@:privateAccess out13.pos) & 3 == 0) {
                (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), vChargeF);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vChargeF);
                ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out13.pos += 4;
            var vCoolDownF: Float = v.coolDownF;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            if ((@:privateAccess out14.pos) & 3 == 0) {
                (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), vCoolDownF);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vCoolDownF);
                ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out14.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("posId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("entities");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.Active") : Dynamic)));
        schema.fieldsNames.push("timers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var8[0] = cast { name: "chargeF", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[1] = cast { name: "coolDownF", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.hero.HeroActiveSkillsManager.HeroActiveSkill.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: Array<en.Active>;
        var e0: en.Active;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var23: Int = input2.get(inPos2);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.posId = var23;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var32: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var34: Int = input3.get(inPos3);
        if (var34 == 128) {
            var34 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var34 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<en.Active>);
            var var45: Int = var34 - 1;
            for (var12 in 0...var45) {
                e0 = (cast __ctx.getRef(en.Active, en.Active.__clid) : en.Active);
                var9[var12] = e0;
            }
        }
        this.entities = var9;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var49: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var51: Int = input4.get(inPos4);
        if (var51 == 128) {
            var51 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var51;
        if (var51 == 0) {
            this.timers = null;
        } else {
            fbits--;
            var chargeF: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var coolDownF: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.timers = { chargeF: chargeF, coolDownF: coolDownF };
        }
    }
}

class HeroActiveSkillsManager extends tool.HeroManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.HeroActiveSkillsManager);

    public var activeSkills: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>;
    public var savedCooldowns: haxe.ds.IntMap<Float>;
    public var passivePowers: Array<PassivePower>;
    public var __atkRunningPowers: Array<Power>;
    public var __internalRunningPowers: Array<Power>;
    public var skillControlLocks: haxe.ds.IntMap<Array<Dynamic>>;

    public function new(h: en.Hero) {
        var intMap: haxe.ds.IntMap<Array<String>> = new haxe.ds.IntMap<Array<String>>();
        intMap.set(0, ([] : Array<String>));
        intMap.set(1, ([] : Array<String>));
        this.skillControlLocks = intMap;
        this.__internalRunningPowers = ([] : Array<Power>);
        this.__atkRunningPowers = ([] : Array<Power>);
        super(h);
        this.savedCooldowns = new haxe.ds.IntMap<Float>();
    }

    public override function init(): Void {
        var var10: ((Float) -> Void);
        var s: OldSkill;
        var activeSkill: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
        super.init();
        this.hero.inventory.nbActives = this.activeSkills.length;
        var activeSkillsLength: Int = this.activeSkills.length;
        for (id in 0...activeSkillsLength) {
            var10 = this.onActiveSkill.bind(id);
            s = new OldSkill("active" + id, this.hero, var10);
            s.dynOnCharging = (r) -> this.hero._level.fx.chargeCaster(this.hero, r, 65535);
            s.startCooldownAutomatically = false;
            activeSkill = this.activeSkills[id];
            activeSkill.init(s);
        }
        var passivePowersLength: Int = this.passivePowers.length;
        for (i in 0...passivePowersLength) {
            if (this.passivePowers[i] != null) {
                this.passivePowers[i].init();
            }
        }
        this.initSkills();
    }

    public function initSkills(): Void {
    }

    public override function dispose(): Void {
        super.dispose();
        for (as in this.activeSkills) {
            as.dispose();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        this.updateSkills();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (as in this.activeSkills) {
            as.gcEntities();
            if (as.skill != null) {
                as.oldCdF = as.skill.coolDownF;
            }
        }
    }

    public function addSkillLock(str: String, id: Int = -1): Void {
        var lock1: Array<String>;
        var var21: Int;
        var var22: Int;
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<Dynamic>; } = this.skillControlLocks.iterator();
            while (lock.hasNext()) {
                lock1 = cast lock.next();
                var21 = -1;
                var22 = -1;
                for (var17 in lock1) {
                    var22++;
                    if (var17 == str) {
                        var21 = var22;
                        break;
                    }
                }
                if (var21 < 0) {
                    lock1.push(str);
                    HUD.ME.setPowerFade(id, true);
                }
                id++;
            }
        } else {
            var var28: Int = -1;
            var var29: Int = -1;
            for (var33 in (cast this.skillControlLocks.get(id) : Array<String>)) {
                var29++;
                if (var33 == str) {
                    var28 = var29;
                    break;
                }
            }
            if (var28 < 0) {
                (this.skillControlLocks.get(id) : Array<Dynamic>).push(str);
                HUD.ME.setPowerFade(id, true);
            }
        }
    }

    public function removeSkillLock(str: String, id: Int = -1): Void {
        var lock1: Array<Dynamic>;
        if (id == -1) {
            id = 0;
            var lock: { function hasNext(): Bool; function next(): Array<Dynamic>; } = this.skillControlLocks.iterator();
            while (lock.hasNext()) {
                lock1 = lock.next();
                lock1.remove(str);
                HUD.ME.setPowerFade(id, false);
                id++;
            }
        } else {
            (this.skillControlLocks.get(id) : Array<Dynamic>).remove(str);
            HUD.ME.setPowerFade(id, false);
        }
    }

    public function applyHudLockFade(): Void {
        var length2: Int = (this.skillControlLocks.get(0) : Array<Dynamic>).length;
        if (length2 > 0) {
            HUD.ME.setPowerFade(0, true);
        }
        var length3: Int = (this.skillControlLocks.get(1) : Array<Dynamic>).length;
        if (length3 > 0) {
            HUD.ME.setPowerFade(1, true);
        }
    }

    public override function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
        var new_item: tool.InventItem;
        var skill: OldSkill;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var cdSkill: Float;
        var heroCd: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        super.onOwnerCooldownEnd(k, subIndex);
        if (k == "autoTransformItem") {
            var item: tool.InventItem = this.hero.inventory.getByPermanentId(subIndex);
            if (item != null) {
                new_item = this.hero.transformInventoryItem(item, null);
            } else {
                new_item = null;
            }
            if (new_item != null) {
                skill = this.getOldSkill(new_item);
            } else {
                skill = null;
            }
            if (skill != null && this.hero.cd.fastCheck.exists(253755392 | (new_item.permanentId & 2097151))) {
                get2 = this.hero.cd.fastCheck.get(253755392 | (new_item.permanentId & 2097151));
                if (get2 == null) {
                    var20 = 0.0;
                } else {
                    var20 = get2.frames;
                }
                cdSkill = var20 / this.hero.cd.baseFps;
                heroCd = this.hero.cd;
                get3 = heroCd.fastCheck.get(253755392 | (new_item.permanentId & 2097151));
                if (get3 != null) {
                    heroCd.cdList.remove(get3);
                    get3.frames = 0.0;
                    heroCd.fastCheck.remove(get3.k);
                }
                skill.startCooldown(cdSkill);
            }
            if (item != null && item.hasTag("PassivePower") && item.posID < this.passivePowers.length) {
                if (this.passivePowers[item.posID] != null) {
                    this.passivePowers[item.posID].kill(false);
                }
            }
            this.hero.onBuffEnds();
        }
    }

    public function updateSkills(): Void {
        var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
        var heroController: tool.Controller.ControllerAccess;
        var asKey: Int;
        var parent2: tool.Controller;
        var padA2: Array<Int>;
        var var21: Int;
        var padIsPressed2: Bool;
        var padB2: Array<Int>;
        var padIsPressed3: Bool;
        var padC2: Array<Int>;
        var var76: Int;
        var var80: Bool;
        var var25: Bool;
        var var27: Bool;
        var var104: Bool;
        var activeOn: tool.InventItem;
        var var126: Bool;
        var heroCd: tool.Cooldown;
        var var131: Int;
        var var137: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var hero2: en.Hero;
        var heroCd2: tool.Cooldown;
        var var159: Int;
        var var167: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var heroCd3: tool.Cooldown;
        var var186: Int;
        var var191: Float;
        var var45: Bool;
        var var197: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var activeSkillsLength: Int = this.activeSkills.length;
        for (slot in 0...activeSkillsLength) {
            as = this.activeSkills[slot];
            heroController = this.hero.controller;
            asKey = as.key;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                parent2 = heroController.parent;
                padA2 = parent2.get_bindings().padA;
                var21 = padA2.length;
                padIsPressed2 = parent2.padIsPressed(padA2[asKey]);
                if (!padIsPressed2) {
                    padB2 = parent2.get_bindings().padB;
                    var21 = padB2.length;
                    padIsPressed3 = parent2.padIsPressed(padB2[asKey]);
                    if (!padIsPressed3) {
                        padC2 = parent2.get_bindings().padC;
                        var21 = padC2.length;
                        if (!parent2.padIsPressed(padC2[asKey])) {
                            var76 = parent2.get_bindings().primary[asKey];
                            var21 = parent2.mode;
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var76 >= 0) {
                                var80 = hxd.Key.isPressed(var76);
                            } else {
                                var80 = false;
                            }
                            if (!var80) {
                                var21 = parent2.get_bindings().secondary[asKey];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var21 >= 0) {
                                    var25 = hxd.Key.isPressed(var21);
                                } else {
                                    var25 = false;
                                }
                            } else {
                                var25 = true;
                            }
                            if (!var25) {
                                var21 = parent2.get_bindings().third[asKey];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var21 >= 0) {
                                    var27 = hxd.Key.isPressed(var21);
                                } else {
                                    var27 = false;
                                }
                                var104 = var27;
                            } else {
                                var104 = true;
                            }
                        } else {
                            var104 = true;
                        }
                    } else {
                        var104 = true;
                    }
                } else {
                    var104 = true;
                }
            } else {
                var104 = false;
            }
            if (var104 && this.canUseActiveSkill(slot)) {
                if (!this.hero.cd.fastCheck.exists(-1851785216) && as.skill.isReady()) {
                    if (this.hero.controlsLocked() && !this.hero.weaponsManager.tryToCancelCharge(false)) {
                        activeOn = this.hero.inventory.getActiveOn(slot);
                        var126 = this.hero._level != null && this.hero._level.getRunningPowers(pow.CollectorSpin, this.hero, activeOn, cast this.__atkRunningPowers).length > 0;
                    } else {
                        var126 = true;
                    }
                } else {
                    var126 = false;
                }
                if (var126) {
                    heroCd = this.hero.cd;
                    var131 = -1849688064 | (slot & 2097151);
                    var137 = Math.ffloor(this.hero.cd.baseFps * 1000.0) / 1000.0;
                    get2 = heroCd.fastCheck.get(var131);
                    if (get2 == null || var137 >= get2.frames || !false) {
                        if (var137 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                heroCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                heroCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var137;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var131, var137);
                                heroCd.fastCheck.set(var131, cdInst);
                                heroCd.cdList.push(cdInst);
                            }
                        }
                    }
                    as.skill.prepare(null);
                    hero2 = this.hero;
                    if (hero2.collisionMode == CollisionMode.Ladder || hero2.collisionMode == CollisionMode.WallGrab) {
                        this.hero.stopClimbing();
                    }
                    heroCd2 = this.hero.cd;
                    var159 = -1847590912 | (slot & 2097151);
                    var167 = Math.ffloor(this.hero.cd.baseFps * 1000.0) / 1000.0;
                    get3 = heroCd2.fastCheck.get(var159);
                    if (get3 != null && var167 < get3.frames && false) {
                        continue;
                    }
                    if (var167 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var167;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(var159, var167);
                            heroCd2.fastCheck.set(var159, cdInst2);
                            heroCd2.cdList.push(cdInst2);
                        }
                    }
                } else {
                    heroCd3 = this.hero.cd;
                    var186 = -1849688064 | (slot & 2097151);
                    var191 = 0.3 * this.hero.cd.baseFps;
                    if (heroCd3.fastCheck.exists(var186)) {
                        var45 = true;
                    } else {
                        var197 = Math.ffloor(var191 * 1000.0) / 1000.0;
                        get4 = heroCd3.fastCheck.get(var186);
                        if (get4 == null || var197 >= get4.frames || !false) {
                            if (var197 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    heroCd3.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    heroCd3.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var197;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(var186, var197);
                                    heroCd3.fastCheck.set(var186, cdInst3);
                                    heroCd3.cdList.push(cdInst3);
                                }
                            }
                        }
                        var45 = false;
                    }
                    if (!var45) {
                        this.hudGetSkillPower(slot).highlight(16711680, 0.3);
                        Audio.ME.playUIEvent(as.uiSnd, null);
                    }
                }
            }
        }
    }

    public function hasChargingSkill(): Bool {
        for (as in this.activeSkills) {
            if (as.skill != null && as.skill.chargeF > 0.0) {
                return true;
            }
        }
        return false;
    }

    public function getOldSkill(item: tool.InventItem): OldSkill {
        var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill = this.getActiveSkill(item);
        if (as == null) {
            return null;
        }
        return as.skill;
    }

    public function getActiveSkill(item: tool.InventItem): tool.hero.HeroActiveSkillsManager.HeroActiveSkill {
        var posId: Int = -1;
        var inventoryNbActives: Int = this.hero.inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            if (this.hero.inventory.getActiveOn(i) == item) {
                posId = i;
                break;
            }
        }
        for (as in this.activeSkills) {
            if (as.posId == posId) {
                return as;
            }
        }
        return null;
    }

    public function interrupt(): Void {
        for (as in this.activeSkills) {
            if (as.skill != null && as.skill.chargeF > 0.0) {
                as.skill.interrupt();
            }
        }
    }

    public function reduceAllActiveCooldowns(sec: Float): Void {
        var skill: Skill;
        var asSkill: OldSkill;
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            skill = this.hudGetSkillPower(i);
            if (skill != null) {
                if (this.activeSkills[i].skill.coolDownF > 0.0) {
                    skill.popCdr(sec);
                }
            }
        }
        for (as in this.activeSkills) {
            asSkill = as.skill;
            if (asSkill.coolDownF > 0.0) {
                asSkill.coolDownF -= asSkill.secToFrames(sec);
                if (asSkill.coolDownF <= 0.0) {
                    asSkill.dynOnCoolDownComplete();
                }
            }
        }
    }

    public function prepareSave(): Bool {
        for (as in this.activeSkills) {
            if (!as.prepareSave()) {
                return false;
            }
        }
        return true;
    }

    public function interruptPowers(pc: Class<Dynamic>): Void {
        var hero2: en.Hero = this.hero;
        if (hero2.life <= 0 || hero2.destroyed) {
            return;
        }
        var runningPowers: Array<Power> = cast this.hero._level.getRunningPowers(pc, this.hero, null, cast this.__atkRunningPowers);
        for (p in runningPowers) {
            if (!p.destroyed) {
                p.destroyed = true;
                if (!p.owner.destroyed && p.owner._level != null) {
                    p.onEnd();
                }
            }
        }
    }

    public function hasAnySpeedBuff(): Bool {
        return false;
    }

    public function speedBuffTimeLeftS(): Float {
        return 0.0;
    }

    public function getRunSpeedMul(): Float {
        return 0.0;
    }

    public function getDodgeSpeedMul(): Float {
        return 0.0;
    }

    public function getClimbSpeedMul(): Float {
        return 0.0;
    }

    public function killEntities(): Void {
        for (as in this.activeSkills) {
            as.killEntities();
        }
    }

    public function saveItemCooldowns(): Void {
        var activeItem: tool.InventItem;
        if (ui.Console.ME.flags.exists("itemId")) {
            ui.Console.ME.log("saveItemCooldowns called", 16758272);
        }
        if (this.savedCooldowns == null) {
            this.savedCooldowns = new haxe.ds.IntMap<Float>();
        }
        var activeSkillsLength: Int = this.activeSkills.length;
        for (posId in 0...activeSkillsLength) {
            activeItem = this.hero.inventory.getActiveOn(posId);
            if (activeItem != null) {
                this._saveItemCooldown(activeItem, this.activeSkills[posId].skill);
            }
        }
    }

    public function _saveItemCooldown(i: tool.InventItem, s: OldSkill): Void {
        var var15: Float;
        var var42: Float;
        var var43: Float;
        if (ui.Console.ME.flags.exists("itemId")) {
            var var30: ui.Console = ui.Console.ME;
            var var34: String = "   -> saved: " + Std.string(i) + " => ";
            var hero2: en.Hero = this.hero;
            var framesToSec2: Float = s.framesToSec(s.coolDownF);
            if (0 >= 1) {
                var15 = Std.int((framesToSec2 > 0.0 ? framesToSec2 + 0.5 : (framesToSec2 < 0.0 ? framesToSec2 - 0.5 : 0.0)));
            } else {
                var42 = Math.pow(10.0, cast 1);
                var43 = framesToSec2 * var42;
                var15 = Std.int((framesToSec2 * var42 > 0.0 ? var43 + 0.5 : (var43 < 0.0 ? var43 - 0.5 : 0.0))) / var42;
            }
            var30.log(var34 + var15 + "s", 16758272);
        }
        this.savedCooldowns.set(i.permanentId, this.hero._level.game.data.gameTimeS + s.framesToSec(s.coolDownF));
    }

    public function restoreItemCooldowns(): Void {
        var i: tool.InventItem;
        var t: Float;
        var var53: ui.Console;
        var var62: String;
        var hero2: en.Hero;
        var var28: Int;
        var var69: Float;
        var var70: Float;
        var var73: Float;
        var var74: Float;
        var var78: Float;
        var var80: hl.Ref<Int>;
        var var82: String;
        var var84: String;
        var var85: Int;
        var var86: Null<Int>;
        var skill2: OldSkill;
        var secToFrames2: Float;
        if (this.savedCooldowns == null) {
            return;
        }
        if (ui.Console.ME.flags.exists("itemId")) {
            ui.Console.ME.log("restoreItemCooldowns called", 65535);
        }
        var activeSkillsLength: Int = this.activeSkills.length;
        for (posId in 0...activeSkillsLength) {
            i = this.hero.inventory.getActiveOn(posId);
            if (i != null && this.savedCooldowns.exists(i.permanentId)) {
                t = cast(this.savedCooldowns.get(i.permanentId), Float) - this.hero._level.game.data.gameTimeS;
                if (t > 0.0) {
                    if (ui.Console.ME.flags.exists("itemId")) {
                        var53 = ui.Console.ME;
                        var62 = '   ->restored: ${Std.string(i)} - ${i.permanentId} => ';
                        hero2 = this.hero;
                        if (0 >= 1) {
                            var28 = Std.int((t > 0.0 ? t + 0.5 : (t < 0.0 ? t - 0.5 : 0.0)));
                            var69 = var28;
                            var70 = var69;
                        } else {
                            var73 = Math.pow(10.0, cast 1);
                            var74 = t * var73;
                            var28 = Std.int((t * var73 > 0.0 ? var74 + 0.5 : (var74 < 0.0 ? var74 - 0.5 : 0.0)));
                            var78 = var28;
                            var70 = var78 / var73;
                        }
                        var80 = new hl.Ref(var28);
                        var82 = var62 + (@:privateAccess String.__alloc__(Native.n19131_ftos(var70, var80), var28));
                        var84 = var82 + "s";
                        var85 = 65535;
                        var86 = 65535;
                        var53.log(var84, var86);
                    }
                    skill2 = this.activeSkills[posId].skill;
                    secToFrames2 = skill2.secToFrames(t);
                    skill2.coolDownF = secToFrames2;
                    skill2.onSetCooldown(secToFrames2);
                }
            }
        }
    }

    public function clearSavedItemCooldowns(): Void {
        this.savedCooldowns = new haxe.ds.IntMap<Float>();
    }

    public function onEquippedItemsUpdated(duringHeroInit: Bool, duringItemTransform: Bool): Void {
        var s: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
        var i: tool.InventItem;
        var hudSkill: Skill;
        var passivePower: PassivePower;
        var itemPosID: Int;
        var item: tool.InventItem;
        if (!duringHeroInit && !duringItemTransform) {
            this.killEntities();
        }
        var activeSkillsLength: Int = this.activeSkills.length;
        for (posId in 0...activeSkillsLength) {
            s = this.activeSkills[posId];
            i = this.hero.inventory.getActiveOn(posId);
            if (i != null) {
                s.useActiveItem(i);
                if (!duringItemTransform) {
                    i.removeAllAffixes("ShopRerolled");
                }
                hudSkill = this.hudGetSkillPower(posId);
                hudSkill.allowPartialAmmo = true;
                hudSkill.hasAmmo = () -> s.maxUses > 1;
                hudSkill.getMaxAmmo = () -> s.maxUses;
                hudSkill.getAmmo = () -> s.get_usesLeft() + s.getNextUseCooldownRatio();
            }
        }
        this.restoreItemCooldowns();
        var passivePowersLength: Int = this.passivePowers.length;
        var var34: Array<PassivePower> = ([] : Array<PassivePower>);
        if (passivePowersLength > 0) {
            var34[passivePowersLength - 1] = cast null;
        }
        var tempPassivePowersArray: Array<PassivePower> = var34;
        var passivePowersLength2: Int = this.passivePowers.length;
        for (posId in 0...passivePowersLength2) {
            passivePower = this.passivePowers[posId];
            if (passivePower != null) {
                if (passivePower.item.posID < 0) {
                    passivePower.kill(false);
                    tempPassivePowersArray[posId] = null;
                } else {
                    itemPosID = passivePower.item.posID;
                    tempPassivePowersArray[itemPosID] = passivePower;
                }
            }
        }
        var passivePowersLength3: Int = this.passivePowers.length;
        for (posId in 0...passivePowersLength3) {
            passivePower = tempPassivePowersArray[posId];
            if (passivePower == null) {
                item = this.hero.inventory.getActiveOn(posId);
                if (item != null && item.hasTag("PassivePower")) {
                    passivePower = PassivePower.create(this.hero, item);
                    passivePower.item.removeAllAffixes("ShopRerolled");
                }
            }
            this.passivePowers[posId] = passivePower;
        }
    }

    public function onItemTransformDone(oldItem: tool.InventItem, newItem: tool.InventItem): Void {
        var get4: tool.Cooldown.CdInst;
        var var63: Float;
        var cdSkill: Float;
        var heroCd3: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var newItemKind: tool.InventItemKind;
        var var25: String = "";
        var cdInst: tool.Cooldown.CdInst;
        var heroCd5: tool.Cooldown;
        var var138: Int;
        var heroCd6: tool.Cooldown;
        var var149: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.hero.cd.fastCheck.exists(251658240 | (oldItem.permanentId & 2097151))) {
            var heroCd2: tool.Cooldown = this.hero.cd;
            var get2: tool.Cooldown.CdInst = heroCd2.fastCheck.get(251658240 | (oldItem.permanentId & 2097151));
            if (get2 != null) {
                heroCd2.cdList.remove(get2);
                get2.frames = 0.0;
                heroCd2.fastCheck.remove(get2.k);
            }
        }
        if (oldItem.hasTag("AutoTransformInto")) {
            var skill: OldSkill = this.getOldSkill(newItem);
            if (skill != null) {
                if (this.hero.cd.fastCheck.exists(253755392 | (newItem.permanentId & 2097151))) {
                    get4 = this.hero.cd.fastCheck.get(253755392 | (newItem.permanentId & 2097151));
                    if (get4 == null) {
                        var63 = 0.0;
                    } else {
                        var63 = get4.frames;
                    }
                    cdSkill = var63 / this.hero.cd.baseFps;
                    heroCd3 = this.hero.cd;
                    get3 = heroCd3.fastCheck.get(253755392 | (newItem.permanentId & 2097151));
                    if (get3 != null) {
                        heroCd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        heroCd3.fastCheck.remove(get3.k);
                    }
                    skill.startCooldown(cdSkill);
                } else {
                    skill.resetCoolDown();
                }
            }
        }
        if (newItem.hasTag("AutoTransformInto")) {
            var heroCd4: tool.Cooldown = this.hero.cd;
            var var89: Int = 251658240 | (newItem.permanentId & 2097151);
            var heroCd: tool.Cooldown = this.hero.cd;
            if (newItem._itemData == null) {
                dataItem = Data.item;
                newItemKind = newItem.kind;
                switch (newItemKind) {
                    case Weapon(enumParam169):
                        var25 = enumParam169;
                    case Active(enumParam170):
                        var25 = enumParam170;
                    case Talisman(enumParam171):
                        var25 = enumParam171;
                    case BagItem(enumParam172):
                        var25 = enumParam172;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam173):
                        var25 = enumParam173;
                    case PreciousLoot(enumParam174):
                        var25 = enumParam174;
                    case Meta(enumParam175):
                        var25 = enumParam175;
                    case Perk(enumParam176):
                        var25 = enumParam176;
                    case Skin(enumParam177):
                        var25 = enumParam177;
                    case Head(enumParam178):
                        var25 = enumParam178;
                    case Aspect(enumParam179):
                        var25 = enumParam179;
                    case BossRushStatueUnlock(enumParam180):
                        var25 = enumParam180;
                }
                newItem._itemData = dataItem.byId.get(var25);
            }
            var var115: Float = Math.ffloor(cast(newItem._itemData.commonProps.autoTransformAfter, Float) * heroCd.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = heroCd4.fastCheck.get(var89);
            if (get5 == null || var115 >= get5.frames || !false) {
                if (var115 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        heroCd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        heroCd4.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var115;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var89, var115);
                        heroCd4.fastCheck.set(var89, cdInst);
                        heroCd4.cdList.push(cdInst);
                    }
                }
            }
            var s: OldSkill = this.getOldSkill(newItem);
            if (s != null) {
                heroCd5 = this.hero.cd;
                var138 = 253755392 | (newItem.permanentId & 2097151);
                heroCd6 = this.hero.cd;
                var149 = Math.ffloor(s.framesToSec(s.coolDownF) * heroCd6.baseFps * 1000.0) / 1000.0;
                get6 = heroCd5.fastCheck.get(var138);
                if (get6 == null || var149 >= get6.frames || !false) {
                    if (var149 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            heroCd5.cdList.remove(get6);
                            get6.frames = 0.0;
                            heroCd5.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var149;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(var138, var149);
                            heroCd5.fastCheck.set(var138, cdInst2);
                            heroCd5.cdList.push(cdInst2);
                        }
                    }
                }
                s.resetCoolDown();
            }
        }
    }

    public function onLevelChanged(): Void {
        for (passivePower in this.passivePowers) {
            if (passivePower != null) {
                passivePower.onLevelChanged(this.hero._level);
            }
        }
    }

    public function hudGetSkillPower(idx: Int): Skill {
        if (HUD.ME == null || idx < 0 || idx >= HUD.ME.skillPowers.length) {
            return null;
        }
        return HUD.ME.skillPowers[idx];
    }

    public function resetCooldownForItem(item: tool.InventItem): Void {
        var s: OldSkill = this.getOldSkill(item);
        if (s != null) {
            s.resetCoolDown();
            this.saveItemCooldowns();
        } else {
            this.savedCooldowns.set(item.permanentId, this.hero._level.game.data.gameTimeS);
        }
        if (ui.Console.ME.flags.exists("itemId")) {
            ui.Console.ME.log("Reset cooldown for item: " + Std.string(item), 16167152);
        }
    }

    public function startCooldownForItem(item: tool.InventItem, overrideTime: Null<Float>): Void {
        var baseCD: Float;
        var savedCooldowns2: haxe.ds.IntMap<Float>;
        var itemPermanentId: Int;
        var dataGameTimeS: Float;
        var var6: Null<Float>;
        var var54: Float;
        var var57: Float;
        var var58: Float;
        var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill = this.getActiveSkill(item);
        if (as != null && as.skill != null) {
            as.startCooldown(overrideTime);
            this.saveItemCooldowns();
        } else {
            if (item != null) {
                baseCD = item.getActiveCooldown(this.hero.brutalityTier, this.hero.tacticTier, this.hero.survivalTier);
                savedCooldowns2 = this.savedCooldowns;
                itemPermanentId = item.permanentId;
                dataGameTimeS = this.hero._level.game.data.gameTimeS;
                if (overrideTime == null) {
                    var6 = baseCD;
                } else {
                    var6 = overrideTime;
                }
                savedCooldowns2.set(itemPermanentId, dataGameTimeS + cast(var6, Float));
            }
        }
        if (ui.Console.ME.flags.exists("itemId")) {
            var var38: ui.Console = ui.Console.ME;
            var var42: String = "Set cooldown for item: " + Std.string(item) + " to => ";
            var hero2: en.Hero = this.hero;
            var asSkill: OldSkill = as.skill;
            var framesToSec2: Float = asSkill.framesToSec(asSkill.coolDownF);
            if (0 >= 1) {
                var54 = Std.int((framesToSec2 > 0.0 ? framesToSec2 + 0.5 : (framesToSec2 < 0.0 ? framesToSec2 - 0.5 : 0.0)));
            } else {
                var57 = Math.pow(10.0, cast 1);
                var58 = framesToSec2 * var57;
                var54 = Std.int((framesToSec2 * var57 > 0.0 ? var58 + 0.5 : (var58 < 0.0 ? var58 - 0.5 : 0.0))) / var57;
            }
            var38.log(var42 + var54 + "s", 65462);
        }
    }

    public function reduceCooldownForItem(item: tool.InventItem, sec: Float): Void {
        var var11: Float;
        var var47: Float;
        var var48: Float;
        var skill: OldSkill = this.getOldSkill(item);
        var baseCD: Float = item.getActiveCooldown(this.hero.brutalityTier, this.hero.tacticTier, this.hero.survivalTier);
        this.startCooldownForItem(item, baseCD - sec);
        if (ui.Console.ME.flags.exists("itemId")) {
            var var30: ui.Console = ui.Console.ME;
            var var34: String = "Reduced cooldown for item: " + Std.string(item) + " to => ";
            var hero2: en.Hero = this.hero;
            var framesToSec2: Float = skill.framesToSec(skill.coolDownF);
            if (0 >= 1) {
                var11 = Std.int((framesToSec2 > 0.0 ? framesToSec2 + 0.5 : (framesToSec2 < 0.0 ? framesToSec2 - 0.5 : 0.0)));
            } else {
                var47 = Math.pow(10.0, cast 1);
                var48 = framesToSec2 * var47;
                var11 = Std.int((framesToSec2 * var47 > 0.0 ? var48 + 0.5 : (var48 < 0.0 ? var48 - 0.5 : 0.0))) / var47;
            }
            var30.log(var34 + var11 + "s", 65462);
        }
    }

    public function resetPetItems(): Void {
        var ni: tool.InventItem;
        for (i in this.hero.inventory.items.copy()) {
            if (i.hasTag("PetBuff")) {
                ni = this.hero.transformInventoryItem(i, null);
                this.getOldSkill(ni).resetCoolDown();
            }
        }
    }

    public function onTryApplyAttackResult(a: tool.atk.AttackData): Bool {
        for (passivePower in this.passivePowers) {
            if (passivePower != null && !passivePower.onBeforeOwnerApplyAttackResult(a)) {
                return false;
            }
        }
        return true;
    }

    public function onActiveSkill(id: Int, ratio: Float): Void {
        var ts: tool.hero.HeroActiveSkillsManager.HeroActiveSkill = this.activeSkills[id];
        ts.killEntities(ts.maxUses);
        ts.startCooldown(null);
        var i: tool.InventItem = this.hero.inventory.getActiveOn(id);
        if (i == null) {
            return;
        }
        this.hero.weaponsManager.cancelWeaponsAnticipation();
        this.hero.onInvisibilityBreakingAction();
        this.useSkillItem(id, i);
        if (!this.hero.cd.fastCheck.exists(482344960) && !i.hasTag("ActivatedWithDelay")) {
            this.onSkillSuccess(i, id);
        }
        if (i.hasTag("SingleUse")) {
            this.hero.inventory.remove(i);
            this.hero.onEquipedItemsChange(true, false, true);
        }
        var hasTag2: Bool = i.hasTag("TransformOnUse");
        if (hasTag2) {
            i = this.hero.transformInventoryItem(i, null);
        }
    }

    public function onSkillSuccess(i: tool.InventItem, id: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        var a: tool.atk.AttackData;
        var hero2: Entity;
        var var131: Float;
        var random2: Float;
        var var35: Float;
        var var144: Float;
        var random3: Float;
        var var148: Null<Float>;
        var b: en.Bullet;
        var bSpr: HSprite;
        var pivot2: SpritePivot;
        var var44: String = "";
        var lib3: SpriteLib;
        var groupName2: String;
        var var45: LibGroup;
        var lib2: SpriteLib;
        var var178: LibGroup;
        var var49: FrameData;
        var var225: Float;
        var var226: Float;
        var var235: Float;
        var var249: Float;
        var random4: Float;
        var var259: Float;
        var inf1: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var propsPower: Dynamic;
        var var282: Float;
        var typeof2: Type.ValueType;
        var var374: String;
        var var72: Array<Float>;
        var var299: Float;
        var var303: Float;
        var var58: Float;
        var typeof3: Type.ValueType;
        var var340: Float;
        var var353: Float;
        var var359: Float;
        var dmg: Float;
        var propsPower2: Dynamic;
        var var414: Float;
        var typeof4: Type.ValueType;
        var var532: String;
        var var426: Array<Float>;
        var var439: Float;
        var var446: Float;
        var var475: Float;
        var var493: Float;
        var var508: Float;
        var var514: Float;
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(482344960);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
        this.hero.triggerOnUseAffixes(i);
        if (i.hasAffix("ArrowSalve") && !this.hero.cd.fastCheck.exists(484442112)) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("ArrowSalve");
            var heroCd2: tool.Cooldown = this.hero.cd;
            var var102: Float = Math.ffloor(cast(inf.props.coolDown, Float) * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = heroCd2.fastCheck.get(484442112);
            if (get3 == null || var102 >= get3.frames || !false) {
                if (var102 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        heroCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        heroCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var102;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(484442112, var102);
                        heroCd2.fastCheck.set(484442112, cdInst);
                        heroCd2.cdList.push(cdInst);
                    }
                }
            }
            var h: Int = 20;
            var n: Null<Int> = inf.props.count;
            for (j in 0...cast(n, Int)) {
                a = tool.atk.AttackUtils.createFromHero(this.hero, inf.props.power, this.hero.getRelevantTierFor(i));
                a.breachBonus = -1.0;
                a.addTag(12);
                hero2 = this.hero;
                var131 = (this.hero.dir == 1 ? 0.0 : 3.14);
                if (cast(null, Bool)) {
                    random2 = Math.random();
                    var35 = 0.30000000000000004;
                    var144 = (1.2 + random2 * 0.30000000000000004) * (Std.random(2) * 2 - 1);
                } else {
                    random3 = Math.random();
                    var35 = 0.30000000000000004;
                    var144 = 1.2 + random3 * 0.30000000000000004;
                }
                var148 = var144;
                if (var148 == null) {
                    var148 = 1.0;
                }
                b = new en.Bullet(hero2, a, var131, var148, "smallArrow");
                b.init();
                bSpr = b.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (bSpr.allocated && bSpr.lib != null) {
                        bSpr.lib.removeChild(bSpr);
                    }
                    bSpr.lib = null;
                    if (bSpr.allocated) {
                        bSpr.lib.addChild(bSpr);
                    }
                    if (bSpr.pivot.isUndefined) {
                        pivot2 = bSpr.pivot;
                        pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                        pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                var44 = bSpr.groupName;
                if (var44 != "magicArrow") {
                    bSpr.groupName = "magicArrow";
                }
                if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                    lib3 = bSpr.lib;
                    groupName2 = bSpr.groupName;
                    if (groupName2 == null) {
                        var45 = lib3.currentGroup;
                    } else {
                        var45 = lib3.groups.get(groupName2);
                    }
                    bSpr.group = var45;
                    lib2 = bSpr.lib;
                    var44 = bSpr.groupName;
                    if (var44 == null) {
                        var178 = lib2.currentGroup;
                    } else {
                        var178 = lib2.groups.get(var44);
                    }
                    if (var178 == null) {
                        var49 = null;
                    } else {
                        var49 = var178.frames[0];
                    }
                    bSpr.frameData = var49;
                    if (bSpr.frameData == null) {
                        throw 'Unknown frame: ${bSpr.groupName}(${0})';
                    }
                    if (bSpr.rawTile == null) {
                        bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
                    } else {
                        bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
                    }
                    if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                        bSpr.onPageChange();
                    }
                    bSpr.lastPage = bSpr.frameData.page;
                    bSpr.setFrame(0);
                } else {
                    bSpr.setEmptyTexture();
                }
                var225 = Math.random() * 8.0 * (Std.random(2) * 2 - 1);
                var226 = h;
                if (cast(null, Bool)) {
                    var35 = Math.random();
                    var35 *= 0.5;
                    var35 *= Std.random(2) * 2 - 1;
                } else {
                    var35 = Math.random();
                    var35 *= 0.5;
                }
                var235 = var226 * var35;
                var35 = (j % 2 == 0 ? -1 : 1);
                b.offsetOrigin(var225, var235 * var35);
                b.tail = en.BulletTail.Line(33023, 0.7, null);
                var249 = 0.4 * j / cast(n, Int);
                random4 = Math.random();
                var35 = Std.random(2) * 2 - 1;
                var259 = var249 + random4 * 0.02 * var35;
                b.bulletDelayF = (var259 <= 0.0 ? 0.0 : 60.0 * var259);
            }
        }
        if (this.hero.inventory.hasItem("P_DmgSkl")) {
            if (this.hero.affects[121].length <= 0) {
                inf1 = Data.item.byId.get("P_DmgSkl");
                propsPower = inf1.props.power;
                if (propsPower == null) {
                    var282 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var282 = cast(propsPower, Float);
                        case TBool:
                            var282 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var69):
                            if (var69 != hl.types.ArrayBase) {
                                if (var69 != String) {
                                    var282 = 0.0;
                                } else {
                                    if (propsPower == null) {
                                        var374 = null;
                                    } else {
                                        var374 = Std.string(propsPower);
                                    }
                                    var44 = var374.substr(1, 999);
                                    var282 = cast(Std.parseInt("0x" + var44), Int);
                                }
                            } else {
                                var72 = propsPower;
                                if (var72.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var299 = var72[0];
                                        if (null == null) {
                                            var303 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var35 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var35;
                                            var303 = 0.9 + ((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var35 = var299 * var303;
                                        var58 = var72[0];
                                        typeof3 = Type.typeof(var58);
                                        if (typeof3 == Type.ValueType.TInt) {
                                            var58 = Std.int((var35 > 0.0 ? var35 + 0.5 : (var35 < 0.0 ? var35 - 0.5 : 0.0)));
                                        } else {
                                            var58 = var35;
                                        }
                                        var282 = var58;
                                    } else {
                                        var282 = var72[0];
                                    }
                                } else {
                                    if (false) {
                                        var282 = (var72[0] + var72[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var340 = var72[0];
                                            var282 = var340 + Math.random() * (var72[1] - var340);
                                        } else {
                                            var353 = var72[0];
                                            var359 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var359;
                                            var282 = var353 + ((Std.int(var359) & 1073741823) : Int) % 10007 / 10007.0 * (var72[1] - var353);
                                        }
                                    }
                                }
                            }
                        default:
                            var282 = 0.0;
                    }
                }
                dmg = Const.scaleHeroValueToTier(var282, this.hero.getRelevantPerkTier(inf1.id));
                this.hero.setAffectS(121, cast(inf1.props.duration, Float), dmg, null);
            }
        }
        if (this.hero.inventory.hasItem("P_DmgSkillRanged")) {
            if (this.hero.affects[122].length <= 0) {
                inf1 = Data.item.byId.get("P_DmgSkillRanged");
                propsPower2 = inf1.props.power;
                if (propsPower2 == null) {
                    var414 = 0.0;
                } else {
                    typeof4 = Type.typeof(propsPower2);
                    switch (typeof4) {
                        case TInt, TFloat:
                            var414 = cast(propsPower2, Float);
                        case TBool:
                            var414 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                        case TClass(var422):
                            if (var422 != hl.types.ArrayBase) {
                                if (var422 != String) {
                                    var414 = 0.0;
                                } else {
                                    if (propsPower2 == null) {
                                        var532 = null;
                                    } else {
                                        var532 = Std.string(propsPower2);
                                    }
                                    var44 = var532.substr(1, 999);
                                    var414 = cast(Std.parseInt("0x" + var44), Int);
                                }
                            } else {
                                var426 = propsPower2;
                                if (var426.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var439 = var426[0];
                                        if (null == null) {
                                            var446 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var58 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var58;
                                            var446 = 0.9 + ((Std.int(var58) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var58 = var439 * var446;
                                        if (Type.typeof(var426[0]) == Type.ValueType.TInt) {
                                            var475 = Std.int((var58 > 0.0 ? var58 + 0.5 : (var58 < 0.0 ? var58 - 0.5 : 0.0)));
                                        } else {
                                            var475 = var58;
                                        }
                                        var414 = var475;
                                    } else {
                                        var414 = var426[0];
                                    }
                                } else {
                                    if (false) {
                                        var414 = (var426[0] + var426[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var493 = var426[0];
                                            var414 = var493 + Math.random() * (var426[1] - var493);
                                        } else {
                                            var508 = var426[0];
                                            var514 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var514;
                                            var414 = var508 + ((Std.int(var514) & 1073741823) : Int) % 10007 / 10007.0 * (var426[1] - var508);
                                        }
                                    }
                                }
                            }
                        default:
                            var414 = 0.0;
                    }
                }
                dmg = Const.scaleHeroValueToTier(var414, this.hero.getRelevantPerkTier(inf1.id));
                this.hero.setAffectS(122, cast(inf1.props.duration, Float), dmg, null);
            }
        }
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(enumParam571):
                var44 = enumParam571;
            case Active(enumParam572):
                var44 = enumParam572;
            case Talisman(enumParam573):
                var44 = enumParam573;
            case BagItem(enumParam574):
                var44 = enumParam574;
            case __D_Passive:
                var44 = null;
            case Consumable(enumParam575):
                var44 = enumParam575;
            case PreciousLoot(enumParam576):
                var44 = enumParam576;
            case Meta(enumParam577):
                var44 = enumParam577;
            case Perk(enumParam578):
                var44 = enumParam578;
            case Skin(enumParam579):
                var44 = enumParam579;
            case Head(enumParam580):
                var44 = enumParam580;
            case Aspect(enumParam581):
                var44 = enumParam581;
            case BossRushStatueUnlock(enumParam582):
                var44 = enumParam582;
        }
        this.hero.heroSignals.skillActivatedSignal.dispatch(var44, id);
    }

    public function useSkillItem(id: Int, i: tool.InventItem): Void {
    }

    public function canUseActiveSkill(id: Int): Bool {
        var i: tool.InventItem = this.hero.inventory.getActiveOn(id);
        if (i == null) {
            return false;
        }
        var length2: Int = (this.skillControlLocks.get(id) : Array<Dynamic>).length;
        if (length2 > 0) {
            return false;
        }
        if (i.hasTag("MoveHero") && this.hero.moveBlocked()) {
            var hero3: en.Hero = this.hero;
            var hero2: en.Hero = this.hero;
            this.hero._level.fx.refusal((hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, null);
            return false;
        }
        if (i.hasTag("NoUse")) {
            if (i.hasTag("Depleted") && i.hasTag("RefillOnFlaskUse")) {
                this.hero.popError(GetText.inlineL113(Lang.t, "Objet épuisé (voir description).", null), null);
            } else {
                this.hero.popError(GetText.inlineL113(Lang.t, "Ça ne sert à rien.", null), null);
            }
        } else {
            return true;
        }
        return false;
    }

    public override function getCLID(): Int {
        return tool.hero.HeroActiveSkillsManager.__clid;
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
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var get2: Float;
        var out13: haxe.io.BytesBuffer;
        var pos10: Int;
        var pos11: Int;
        var bytesAlignBuffer: hl.Bytes;
        var pos12: Int;
        var out15: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos14: Int;
        var out16: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos15: Int;
        var out17: haxe.io.BytesBuffer;
        var out19: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos17: Int;
        var out20: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos18: Int;
        var out21: haxe.io.BytesBuffer;
        var out22: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos19: Int;
        var out23: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos20: Int;
        var out24: haxe.io.BytesBuffer;
        var get3: Array<String>;
        var out25: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos21: Int;
        var var330: Int;
        var out26: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos22: Int;
        var out27: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos23: Int;
        var out28: haxe.io.BytesBuffer;
        var out29: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos24: Int;
        var ofString2: haxe.io.Bytes;
        var var376: Int;
        var out30: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos25: Int;
        var out31: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos26: Int;
        var out32: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var activeSkills2: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill> = cast this.activeSkills;
        if (activeSkills2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var37: Int = activeSkills2.length + 1;
            if (var37 >= 0 && var37 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var37;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var37);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in activeSkills2) {
                __ctx.addKnownRef(var11);
            }
        }
        var savedCooldowns2: haxe.ds.IntMap<Dynamic> = this.savedCooldowns;
        if (savedCooldowns2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var16: Array<Int> = ([] : Array<Int>);
            var keys2: { function hasNext(): Bool; function next(): Int; } = savedCooldowns2.keys();
            while (keys2.hasNext()) {
                var16.push(keys2.next());
            }
            var var87: Int = var16.length + 1;
            if (var87 >= 0 && var87 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var87;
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
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var87);
                @:privateAccess out9.pos += 4;
            }
            for (var121 in var16) {
                if (var121 >= 0 && var121 < 128) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b8 = (@:privateAccess out10.b);
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = var121;
                } else {
                    out11 = __ctx.out;
                    if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                        (@:privateAccess out11.__expand(0));
                    }
                    b9 = (@:privateAccess out11.b);
                    pos9 = (@:privateAccess out11.pos);
                    @:privateAccess out11.pos = pos9 + 1;
                    b9[pos9] = 128;
                    out12 = __ctx.out;
                    if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                        (@:privateAccess out12.__expand(0));
                    }
                    (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), var121);
                    @:privateAccess out12.pos += 4;
                }
                get2 = cast(savedCooldowns2.get(var121), Float);
                out13 = __ctx.out;
                pos10 = (@:privateAccess out13.pos);
                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                    (@:privateAccess out13.__expand(0));
                }
                pos11 = (@:privateAccess out13.pos);
                if ((@:privateAccess out13.pos) & 3 == 0) {
                    (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), get2);
                } else {
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    bytesAlignBuffer.setF32(0, get2);
                    ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                pos12 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos += 4;
            }
        }
        var passivePowers2: Array<PassivePower> = cast this.passivePowers;
        if (passivePowers2 == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out14.b);
            var pos13: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos13 + 1;
            b10[pos13] = 0;
        } else {
            var var190: Int = passivePowers2.length + 1;
            if (var190 >= 0 && var190 < 128) {
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                b11 = (@:privateAccess out15.b);
                pos14 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos14 + 1;
                b11[pos14] = var190;
            } else {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b12 = (@:privateAccess out16.b);
                pos15 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos15 + 1;
                b12[pos15] = 128;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var190);
                @:privateAccess out17.pos += 4;
            }
            for (var25 in passivePowers2) {
                __ctx.addKnownRef(var25);
            }
        }
        var skillControlLocks2: haxe.ds.IntMap<Dynamic> = this.skillControlLocks;
        if (skillControlLocks2 == null) {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out18.b);
            var pos16: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos16 + 1;
            b13[pos16] = 0;
        } else {
            var var241: Array<Int> = ([] : Array<Int>);
            var keys3: { function hasNext(): Bool; function next(): Int; } = skillControlLocks2.keys();
            while (keys3.hasNext()) {
                var241.push(keys3.next());
            }
            var var249: Int = var241.length + 1;
            if (var249 >= 0 && var249 < 128) {
                out19 = __ctx.out;
                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                    (@:privateAccess out19.__expand(0));
                }
                b14 = (@:privateAccess out19.b);
                pos17 = (@:privateAccess out19.pos);
                @:privateAccess out19.pos = pos17 + 1;
                b14[pos17] = var249;
            } else {
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                b15 = (@:privateAccess out20.b);
                pos18 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos18 + 1;
                b15[pos18] = 128;
                out21 = __ctx.out;
                if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                    (@:privateAccess out21.__expand(0));
                }
                (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), var249);
                @:privateAccess out21.pos += 4;
            }
            for (var283 in var241) {
                if (var283 >= 0 && var283 < 128) {
                    out22 = __ctx.out;
                    if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                        (@:privateAccess out22.__expand(0));
                    }
                    b16 = (@:privateAccess out22.b);
                    pos19 = (@:privateAccess out22.pos);
                    @:privateAccess out22.pos = pos19 + 1;
                    b16[pos19] = var283;
                } else {
                    out23 = __ctx.out;
                    if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                        (@:privateAccess out23.__expand(0));
                    }
                    b17 = (@:privateAccess out23.b);
                    pos20 = (@:privateAccess out23.pos);
                    @:privateAccess out23.pos = pos20 + 1;
                    b17[pos20] = 128;
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                        (@:privateAccess out24.__expand(0));
                    }
                    (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), var283);
                    @:privateAccess out24.pos += 4;
                }
                get3 = cast skillControlLocks2.get(var283);
                if (get3 == null) {
                    out25 = __ctx.out;
                    if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                        (@:privateAccess out25.__expand(0));
                    }
                    b18 = (@:privateAccess out25.b);
                    pos21 = (@:privateAccess out25.pos);
                    @:privateAccess out25.pos = pos21 + 1;
                    b18[pos21] = 0;
                } else {
                    var330 = get3.length + 1;
                    if (var330 >= 0 && var330 < 128) {
                        out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        b19 = (@:privateAccess out26.b);
                        pos22 = (@:privateAccess out26.pos);
                        @:privateAccess out26.pos = pos22 + 1;
                        b19[pos22] = var330;
                    } else {
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        b20 = (@:privateAccess out27.b);
                        pos23 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos = pos23 + 1;
                        b20[pos23] = 128;
                        out28 = __ctx.out;
                        if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                            (@:privateAccess out28.__expand(0));
                        }
                        (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), var330);
                        @:privateAccess out28.pos += 4;
                    }
                    for (var27 in get3) {
                        if (var27 == null) {
                            out29 = __ctx.out;
                            if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                                (@:privateAccess out29.__expand(0));
                            }
                            b21 = (@:privateAccess out29.b);
                            pos24 = (@:privateAccess out29.pos);
                            @:privateAccess out29.pos = pos24 + 1;
                            b21[pos24] = 0;
                        } else {
                            ofString2 = haxe.io.Bytes.ofString(var27, null);
                            var376 = ofString2.length + 1;
                            if (var376 >= 0 && var376 < 128) {
                                out30 = __ctx.out;
                                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                    (@:privateAccess out30.__expand(0));
                                }
                                b22 = (@:privateAccess out30.b);
                                pos25 = (@:privateAccess out30.pos);
                                @:privateAccess out30.pos = pos25 + 1;
                                b22[pos25] = var376;
                            } else {
                                out31 = __ctx.out;
                                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                                    (@:privateAccess out31.__expand(0));
                                }
                                b23 = (@:privateAccess out31.b);
                                pos26 = (@:privateAccess out31.pos);
                                @:privateAccess out31.pos = pos26 + 1;
                                b23[pos26] = 128;
                                out32 = __ctx.out;
                                if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                                    (@:privateAccess out32.__expand(0));
                                }
                                (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), var376);
                                @:privateAccess out32.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                        }
                    }
                }
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activeSkills");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PSerializable("tool.hero.HeroActiveSkill") : Dynamic)));
        schema.fieldsNames.push("savedCooldowns");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PInt : Dynamic), (hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("passivePowers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PSerializable("PassivePower") : Dynamic)));
        schema.fieldsNames.push("skillControlLocks");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PInt : Dynamic), (hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)) : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.hero.HeroActiveSkillsManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.__atkRunningPowers = ([] : Array<Power>);
        this.__internalRunningPowers = ([] : Array<Power>);
        var intMap: haxe.ds.IntMap<Array<String>> = new haxe.ds.IntMap<Array<String>>();
        intMap.set(0, ([] : Array<String>));
        intMap.set(1, ([] : Array<String>));
        this.skillControlLocks = intMap;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>;
        var e0: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
        var var21: haxe.ds.IntMap<Float>;
        var input4: haxe.io.Bytes;
        var inPos5: Int;
        var var75: Int;
        var k0: Int;
        var v0: Float;
        var var104: Array<PassivePower>;
        var e01: PassivePower;
        var var138: haxe.ds.IntMap<Array<String>>;
        var input7: haxe.io.Bytes;
        var inPos8: Int;
        var var142: Int;
        var input8: haxe.io.Bytes;
        var inPos9: Int;
        var var154: Int;
        var var156: Int;
        var v01: Array<String>;
        var var164: Int;
        var input9: haxe.io.Bytes;
        var inPos3: Int;
        var var32: Int;
        var var172: Int;
        var var35: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var38: Int = input2.get(inPos2);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var38 == 0) {
            var8 = null;
        } else {
            var var46: Int = var38 - 1;
            var var48: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill> = ([] : Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>);
            if (var46 > 0) {
                var48[var46 - 1] = cast null;
            }
            for (var15 in 0...var46) {
                e0 = (cast __ctx.getRef(tool.hero.HeroActiveSkillsManager.HeroActiveSkill, tool.hero.HeroActiveSkillsManager.HeroActiveSkill.__clid) : tool.hero.HeroActiveSkillsManager.HeroActiveSkill);
                var48[var15] = e0;
            }
            var8 = var48;
        }
        this.activeSkills = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var60: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var62: Int = input3.get(inPos4);
        if (var62 == 128) {
            var62 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var70: Int = var62;
        if (var62 == 0) {
            var21 = null;
        } else {
            var21 = new haxe.ds.IntMap<Float>();
            while (true) {
                var70--;
                if (var70 <= 0) {
                    break;
                }
                input4 = __ctx.input;
                inPos5 = __ctx.inPos;
                var75 = inPos5;
                __ctx.inPos = inPos5 + 1;
                k0 = input4.get(inPos5);
                if (k0 == 128) {
                    k0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                v0 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var21.set(k0, v0);
            }
        }
        this.savedCooldowns = var21;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var91: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var93: Int = input5.get(inPos6);
        if (var93 == 128) {
            var93 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var93 == 0) {
            var104 = null;
        } else {
            var var105: Int = var93 - 1;
            var var109: Array<PassivePower> = ([] : Array<PassivePower>);
            if (var105 > 0) {
                var109[var105 - 1] = cast null;
            }
            for (var119 in 0...var105) {
                e01 = (cast __ctx.getRef(PassivePower, PassivePower.__clid) : PassivePower);
                var109[var119] = e01;
            }
            var104 = var109;
        }
        this.passivePowers = var104;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var126: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var128: Int = input6.get(inPos7);
        if (var128 == 128) {
            var128 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var136: Int = var128;
        if (var128 == 0) {
            var138 = null;
        } else {
            var138 = new haxe.ds.IntMap<Array<String>>();
            while (true) {
                var136--;
                if (var136 <= 0) {
                    break;
                }
                input7 = __ctx.input;
                inPos8 = __ctx.inPos;
                var142 = inPos8;
                __ctx.inPos = inPos8 + 1;
                k0 = input7.get(inPos8);
                if (k0 == 128) {
                    k0 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                input8 = __ctx.input;
                inPos9 = __ctx.inPos;
                var154 = inPos9;
                __ctx.inPos = inPos9 + 1;
                var156 = input8.get(inPos9);
                if (var156 == 128) {
                    var156 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var156 == 0) {
                    v01 = null;
                } else {
                    var164 = var156 - 1;
                    v01 = ([] : Array<String>);
                    for (var30 in 0...var164) {
                        input9 = __ctx.input;
                        inPos3 = __ctx.inPos;
                        var32 = inPos3;
                        __ctx.inPos = inPos3 + 1;
                        var172 = input9.get(inPos3);
                        if (var172 == 128) {
                            var172 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var172 == 0) {
                            var35 = null;
                        } else {
                            var35 = __ctx.input.getString(__ctx.inPos, var172 - 1, null);
                            __ctx.inPos += var172 - 1;
                        }
                        v01[var30] = var35;
                    }
                }
                var138.set(k0, v01);
            }
        }
        this.skillControlLocks = var138;
    }
}
