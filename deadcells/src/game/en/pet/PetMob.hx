// This file has been completely decompiled.
package en.pet;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.LightTip;
import libs.data.GetText;

class PetMob extends en.Mob {
    public static function find(e: Entity, i: tool.InventItem): en.pet.PetMob {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var petMobs: Array<en.pet.PetMob> = e._level.getEntities(en.pet.PetMob);
        for (se in petMobs) {
            if (se.life > 0 && !se.destroyed && se.parent == e && se.item.permanentId == i.permanentId) {
                return se;
            }
        }
        return null;
    }

    public static function findAll(e: Entity, i: tool.InventItem): Array<en.pet.PetMob> {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var array: Array<en.pet.PetMob> = ([] : Array<en.pet.PetMob>);
        var petMobs: Array<en.pet.PetMob> = e._level.getEntities(en.pet.PetMob);
        for (se in petMobs) {
            if (se.life > 0 && !se.destroyed && se.parent == e && se.item.permanentId == i.permanentId) {
                array.push(se);
            }
        }
        return (array.length > 0 ? array : null);
    }

    @:s public var item: tool.InventItem;
    public var _baseInfCache: Data.Item;
    public var _buffedInfCache: Data.Item;
    @:s public var followDistance: Int;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var teleJumpInf: Data.Mob_skill;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    @:s public var canBePet: Bool;
    @:s public var maxDuplicates: Int = 0;
    public var tailUpdate: (Void -> Void);

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0) {
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.parent = parent;
        this.item = item;
        this.maxDuplicates = maxDuplicates;
        var duplicates: Int = 0;
        for (e in this._level.getEntities(en.pet.PetMob)) {
            if (e != this && e.life > 0 && !e.destroyed && e.parent == parent && e.item.permanentId == item.permanentId) {
                duplicates++;
                if (maxDuplicates >= duplicates) {
                    continue;
                }
                e.destroy();
            }
        }
        super.setAffectS(73, 99999.0);
        this.followDistance = 3;
        this.canBePet = false;
        this.needsLongPress = true;
    }

    public static function tryToBuff(e: Entity, i: tool.InventItem): Null<Bool> {
        var petMobs: Array<en.pet.PetMob> = en.pet.PetMob.findAll(e, i);
        if (petMobs == null) {
            return null;
        }
        var hasBuffed: Bool = false;
        for (petMob in petMobs) {
            if (petMob.canBuff()) {
                petMob.buff();
                hasBuffed = true;
            }
        }
        return hasBuffed;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0): en.pet.PetMob {
        var e: en.pet.PetMob = new en.pet.PetMob(lvl, x, y, kind, dmgTier, lifeTier, parent, item, maxDuplicates);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [35936, 32068, 38538];

    public function getDepopSound(): hxd.res.Sound {
        return hxd.Res.sfx.enm.enm_sidekick_worm_die;
    }

    public function getUseSound(): hxd.res.Sound {
        return hxd.Res.sfx.active.active_mushroom_use;
    }

    public override function init(): Void {
        super.init();
        this.delayer.addS(null, function() {
        if (this._level.getEntities(en.Pet).length + this._level.getEntities(en.pet.PetMob).length >= 2) {
            Achievements.setAchievement(EAchievement.FEAT_TWO_PETS);
        }
    }, 0.5);
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var self = this;
        if (this.parent.get_pf() != null) {
            var points: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
            for (pt in this.parent.get_pf().getPoints()) {
                points.push({ x: pt.cx, y: pt.cy });
            }
            var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper<{ var x: Int; var y: Int; }>(points);
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var d: Float = Math.abs(self.parent.cx - dh.all[i].item.x);
                    if (!(cast(self.teleJumpInf.props.range, Int) >= d)) {
                        dh.all[i].out = true;
                    }
                }
            }
            dh.score(function(pt) {
                var viewport: Viewport = this._level.viewport;
                var pad: Int = 100;
                var dx: Float = pt.x * 24 - viewport.x;
                var onScreen: Bool;
                if ((dx < 0.0 ? -dx : dx) <= ((viewport.wid >> 1) + pad : Float)) {
                    var dy: Float = pt.y * 24 - viewport.y;
                    onScreen = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + pad : Float);
                } else {
                    onScreen = false;
                }
                return onScreen ? 2.0 : 0.0;
            });
            dh.score(function(pt) {
                return Math.random();
            });
            return dh.getBest();
        }
        return null;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.interruptOnNoTarget = false;
        this.teleJump.listAlikes = () -> ([] : Array<Entity>);
        this.teleJump.dynOnChargeStart = function() {
        var dist: Float;
        var distSq: Float;
        var arg0Parent: Entity = this.parent;
        if (arg0Parent == null) {
            dist = 99999.0;
        } else {
            if (arg0Parent == null) {
                distSq = 99999.0;
            } else {
                var hk0: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                var centerY: Float = this.cy + this.yr - hk0 * this.hei - (arg0Parent.cy + arg0Parent.yr - hk0 * arg0Parent.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        if (this.teleJumpInf.radius < dist) {
            this.tpTo(this.parent);
            return;
        }
        this.lockAiS(0.2);
        this.teleJump.defaultOnChargeStart();
    };
        this.teleJump.dynOnExecute = function(ratio: Float) {
        var dist: Float;
        var distSq: Float;
        var arg0Parent: Entity = this.parent;
        if (arg0Parent == null) {
            dist = 99999.0;
        } else {
            if (arg0Parent == null) {
                distSq = 99999.0;
            } else {
                var hk1: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                var centerY: Float = this.cy + this.yr - hk1 * this.hei - (arg0Parent.cy + arg0Parent.yr - hk1 * arg0Parent.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        if (this.teleJumpInf.radius < dist) {
            this.tpTo(this.parent);
        }
        var pt: { var x: Int; var y: Int; } = this.getJumpingSpot();
        if (pt != null && this.parent.get_pf() != this.get_pf()) {
            this.teleJump.defaultOnExecute(ratio);
            var flesh: Int = cast(this.infos.flesh1, Int);
            this.cd.setS("tail", 99999.0, true);
            var arg0Cd2: tool.Cooldown = this.cd;
            arg0Cd2.unset("tailDelay");
            var self = this;
            this.tailUpdate = () -> {
        if (self.cd.has("tail") && !self.cd.has("tailDelay")) {
            var fx2: Fx = self._level.fx;
            var alpha: Float = 0.1 + 0.9 * self.cd.getRatio("tail");
            fx2.tailLine(self, flesh, alpha, 0.5, null);
            return;
        }
        return;
        };
        } else {
            this.teleJump.interrupt();
            this.teleJump.resetCoolDown();
        }
    };
        this.teleJump.chooseDestination = this.getJumpingSpot;
        this.teleJump.onJumpEndCallback = this.onTeleJumpEnd;
    }

    public function moveSpeedDistMul(): Float {
        var distRatio: Float;
        if (this.parent != null) {
            var parent3: Entity = this.parent;
            var dist: Float;
            if (parent3 == null) {
                dist = 99999.0;
            } else {
                var xPx: Float = (this.cx + this.xr) * 24.0;
                var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var parentX: Float = (parent3.cx + parent3.xr) * 24.0;
                var parentCenterY: Float = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5;
                dist = Math.sqrt((xPx - parentX) * (xPx - parentX) + (centerY - parentCenterY) * (centerY - parentCenterY));
            }
            distRatio = dist / 96.0;
        } else {
            distRatio = 1.0;
        }
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var speedComboRun2: Float = parent2.speedComboRun;
        var spdComboKills: Float = parent2.spdComboKills;
        var props: Data.Hero_props = parent2.get_infos().props;
        var value6: Float = (spdComboKills >= props.speedComboMaxMobs ? 1.0 : (parent2.spdComboKills >= parent2.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        var value7: Float = 1.0 + speedComboRun2 * value6;
        var highestAffectValue: Float = (parent2.affects[116].length > 0 ? parent2.getHighestAffectValue(116) : 0.0);
        var value8: Float = value7 + highestAffectValue;
        var runSpeedOnTrap: Float = (parent2.affects[72].length > 0 ? parent2.runSpeedOnTrap : 0.0);
        var value9: Float = value8 + runSpeedOnTrap + (parent2.affects[69].length > 0 ? 0.4 : 0.0) + (parent2.affects[71].length > 0 ? 0.2 : 0.0) + (parent2.affects[70].length > 0 ? 0.2 : 0.0) + parent2.activeSkillsManager.getRunSpeedMul();
        var heroSpeedmul: Float = value9 - 1.0;
        return 1.0 + (heroSpeedmul + 0.2) * distRatio;
    }

    public function depop(): Void {
        if (this._level != null) {
            this._level.lAudio.playEventAt(this.getDepopSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        var fx2: Fx = this._level.fx;
        var xPx: Float = (this.cx + this.xr) * 24.0;
        var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var flesh: Null<Int> = this.infos.flesh1;
        fx2.dirtExplosion(xPx, centerY, 24.0, cast(flesh, Int), cast(this.infos.flesh2, Int));
        super.destroy();
        var flag: Bool;
        if ((cast this.parent : en.Hero) != null) {
            var parent: en.Hero = (cast this.parent : en.Hero);
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        this.restoreItem();
    }

    public override function canApplyRepelling(): Bool {
        if (!this.cd.has("teleJumping")) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public function restoreItem(): Void {
        var heroParent: en.Hero = cast this.parent;
        for (i in (cast heroParent.inventory.items : Array<tool.InventItem>)) {
            if (i.hasTag("PetBuff") && i.permanentId == this.item.permanentId) {
                var oldCD: Float;
                if ((cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i) != null) {
                    var oldSkill: OldSkill = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(i);
                    oldCD = oldSkill.framesToSec(oldSkill.coolDownF);
                } else {
                    oldCD = 0.0;
                }
                var rep: tool.InventItem = (cast this.parent : en.Hero).transformInventoryItem(i, null);
                if (rep != null) {
                    var s: OldSkill = (cast this.parent : en.Hero).activeSkillsManager.getOldSkill(rep);
                    if (s != null && oldCD < s.framesToSec(s.coolDownMaxF)) {
                        (cast this.parent : en.Hero).startCooldownForItem(rep, null);
                    }
                }
            }
        }
    }

    public function canBuff(): Bool {
        return true;
    }

    public function buff(): Void {
        var itemData: Data.Item;
        var item5: tool.InventItem;
        var itemData2: Data.Item;
        var item6: tool.InventItem;
        var itemData3: Data.Item;
        var commonProps3: Data.Item_commonProps;
        var item7: Data.Item;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var buffedInfCache: Data.Item;
        if (this._buffedInfCache != null) {
            buffedInfCache = this._buffedInfCache;
        } else {
            if (this._baseInfCache == null) {
                var item3: tool.InventItem = this.item;
                itemData = (item3.getItemData());
                this._baseInfCache = itemData;
            } else {
                itemData = this._baseInfCache;
            }
            var commonProps2: Data.Item_commonProps = itemData.commonProps;
            var item4: Data.Item = (cast (commonProps2.item));
            if (item4 == null) {
                if (this._baseInfCache == null) {
                    item5 = this.item;
                    itemData2 = (item5.getItemData());
                    this._baseInfCache = itemData2;
                    buffedInfCache = itemData2;
                } else {
                    buffedInfCache = this._baseInfCache;
                }
            } else {
                if (this._baseInfCache == null) {
                    item6 = this.item;
                    itemData3 = (item6.getItemData());
                    this._baseInfCache = itemData3;
                } else {
                    itemData3 = this._baseInfCache;
                }
                commonProps3 = itemData3.commonProps;
                item7 = (cast (commonProps3.item));
                this._buffedInfCache = item7;
                buffedInfCache = item7;
            }
        }
        cd2.setF("buffed", cast(buffedInfCache.props.duration, Float) * cd3.baseFps, false);
        this.onBuff();
    }

    public function onBuff(): Void {
    }

    public function onDebuff(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        var d: Float = cast Const.value0("DetectRange");
        var flag: Bool;
        if (e.cy >= this.cy - 2 && this.cy + 1 >= e.cy) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= d;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.sightCheck(e, true);
        } else {
            flag2 = false;
        }
        var levelMap14: LevelMap;
        if (flag2) {
            levelMap14 = this.getLevelMap();
        } else {
            return false;
        }
        var eCx2: Int = e.cx;
        var eCy2: Int = e.cy;
        return !(levelMap14.hasColl(eCx2, eCy2));
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "buffed") {
            this.onDebuff();
        }
    }

    public override function postUpdate(): Void {
        if (this.tailUpdate != null) {
            this.tailUpdate();
        }
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public function onHeroTeleport(): Void {
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        super.setPosPixel((parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5);
    }

    public function playIdleAnim(): Void {
        var hasIdle = this.spr != null && this.spr.get_anim() != null && this.spr.lib.groups.get("idle") != null;
        if (hasIdle) {
            this.spr.get_anim().play("idle", null, null).setPlayRatio(0.0);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.hasSetS("blockedFx", 0.2, false)) {
                var aSource: Entity = a.source;
                var fx2: Fx = this._level.fx;
                fx2.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), 16777215, null);
            }
            super.lockAiS(0.5);
        }
    }

    public function shouldFollowParent(): Bool {
        var parent: Entity = this.parent;
        var dist: Float;
        if (parent == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (parent == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (parent.cx + parent.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent.cy + parent.yr - 0.020833333333333332 * parent.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        return dist > this.followDistance;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var itemInParentInventory: Bool = false;
        var heroParent: en.Hero = cast this.parent;
        for (i in (cast heroParent.inventory.items : Array<tool.InventItem>)) {
            if (this.item.permanentId == i.permanentId) {
                itemInParentInventory = true;
                break;
            }
        }
        var flag: Bool;
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (!(!flag && itemInParentInventory && this.item != null || this.cd.has("forceExistence"))) {
            this.depop();
            return;
        }
        if (this.item != null
            && Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) != this.parent.getRelevantTierFor(this.item)) {
            var relevantTierFor: Int = this.parent.getRelevantTierFor(this.item);
            super.setBrutalityTier(relevantTierFor);
            super.setSurvivalTier(relevantTierFor);
            super.setTacticTier(relevantTierFor);
        }
    }

    public function onTeleJumpEnd(): Void {
        this.tailUpdate = null;
    }

    public function tpTo(target: Entity): Void {
        if (target != null && this._level != null && !this.cd.hasSetF("tpToHero", 0.5 * this.cd.baseFps, false)) {
            this.teleJump.interrupt();
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("teleJumping");
            super.setPosCase(target.cx, target.cy, null, null);
            this._level.fx.petSpawn(this, 14504226);
            this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
        }
    }

    public override function outOfGameUpdate(): Void {
        if (this.parent != null && this.parent.get_pf() != null && !this.parent.isOutOfGame) {
            this.tpTo(this.parent);
        }
    }

    public override function onLeaveMap(): Void {
        if (this.parent != null && this._level != null) {
            this.tpTo(this.parent);
        } else {
            super.onLeaveMap();
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        this.tpTo(this.parent);
    }

    public override function onFatalFallDamage(): Void {
        this.tpTo(this.parent);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.canBePet && this._level.map.infos.group == Data.Level_group.Transition;
    }

    public override function onFocus(): Void {
        if (this.canBeActivated((cast this.parent : en.Hero))) {
            var lt: LightTip = super.createLightTip(null);
            lt.addControlLabel([6], Lang.t._("U30_PAT_ACTION"), true);
        }
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.lockAiS(1.0);
        if (longPress) {
            this.petReaction();
        } else {
            this.noPetReaction();
        }
    }

    public function noPetReaction(): Void {
    }

    public function petReaction(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.PetMob.__eclids;
    }
}
