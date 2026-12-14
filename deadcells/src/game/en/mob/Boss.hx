// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;

class Boss extends en.Mob {
    public static var __eclids: Array<Int> = [44161, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Boss);

    public var bossLevel: Int;
    public var levelUpSteps: Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>;
    public var offsetCamX: Int;
    public var offsetCamY: Int;
    public var cameraTrackingDisabled: Bool;
    public var ready: Bool;
    public var battleZone: Marker;
    public var defeatAchievement: EAchievement;
    public var defeatFlawlessAchievement: EAchievement;
    public var flawlessHeadIndex: Int;
    public var bossRoom: Room;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int) {
        var var18: Room;
        var var19: LevelMap;
        this.defeatFlawlessAchievement = null;
        this.defeatAchievement = null;
        this.ready = false;
        super(lvl, x, y, k, dmgTier, lifeTier);
        this.bossLevel = 1;
        this.offsetCamX = 0;
        this.offsetCamY = 0;
        this.cameraTrackingDisabled = false;
        this.setAffectS(5, 99999.0, 0.0, null);
        if (this._level == null) {
            var18 = null;
        } else {
            if (this._level == null) {
                var19 = null;
            } else {
                var19 = this._level.map;
            }
            var18 = var19.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = var18.getMarker("CustomSpot", "battleZone", false);
        this.flawlessHeadIndex = tool.HeadCheckHelper.getBossFlawlessFlagIndex(k);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int): en.mob.Boss {
        var e: en.mob.Boss = new en.mob.Boss(lvl, x, y, k, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function initBossBar(): Void {
        HUD.ME.initBossBar(this, null);
    }

    public function getBossRoom(): Room {
        var var7: Room;
        var var15: LevelMap;
        var var21: LevelMap;
        var room: Room = null;
        for (room_it in this._level.map.rooms) {
            room = room_it;
            if (room.rType == "Boss") {
                return room;
            }
        }
        if (this._level == null) {
            var7 = null;
        } else {
            if (this._level == null) {
                var15 = null;
            } else {
                var15 = this._level.map;
            }
            var7 = var15.getRoomAt(this.cx, this.cy);
        }
        if (var7 != null) {
            if (this._level == null) {
                return null;
            }
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            return var21.getRoomAt(this.cx, this.cy);
        }
        for (room in this._level.map.rooms) {
            if (room.rType == "Combat") {
                return room;
            }
        }
        return this._level.map.rooms[0];
    }

    public override function init(): Void {
        this.bossRoom = this.getBossRoom();
        super.init();
        this.initBossBar();
        this.levelUpSteps = ([] : Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>);
        if (this.lifeBar != null) {
            super.disableBar();
        }
    }

    public override function onReload(): Void {
        super.onReload();
        if (this.combatStarted() && this.life > 0) {
            HUD.ME.showBossBar();
        }
    }

    public function setReady(): Void {
        if (this.isReady()) {
            return;
        }
        this.ready = true;
        super.removeAllAffects(5);
        HUD.ME.showBossBar();
        this._level.game.hero.noDamageDuringBossBattle = true;
        if (this._level.game.isScoring()) {
            this._level.game.scoring.startBossBattle();
        }
    }

    public function isReady(): Bool {
        return this.ready;
    }

    public function combatStarted(): Bool {
        if (this.life > 0 && !this.destroyed) {
            return this.isReady();
        }
        return false;
    }

    public override function canApplyColorSwap(): Bool {
        if (this._level.game != null && this._level.game.isBossRush()) {
            return this._level.game.bossRush.get_isActualBossModified();
        }
        return false;
    }

    public function canLevelUp(): Bool {
        if (!super.hasSkillCharging() && this.life > 0) {
            return !this.aiLocked();
        }
        return false;
    }

    public function prepareLevelUp(): Void {
        this.bossLevelUp();
    }

    public function bossLevelUp(): Void {
        this.bossLevel++;
        this.initSkills();
        this.lockAiS(1.1);
        if (this.life > 0 && !this.destroyed) {
            this.onScream();
        }
        this.onBossLevelUp();
    }

    public function onBossLevelUp(): Void {
    }

    public function onScream(): Void {
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var ret: Bool = super.tryToPreventDeath(a, prevLife);
        if (this._level != null) {
            this._level.levelSignals.bossTryToPreventDeath.dispatch(this, a);
        }
        super.removeAllAffects(23);
        super.removeAllAffects(133);
        super.removeAllAffects(8);
        return ret;
    }

    public function stopOverrideMusic(): Void {
        Audio.ME.stopOverrideMusic(null);
    }

    public override function onDie(): Void {
        super.onDie();
        HUD.ME.hideBossBar();
        this.stopOverrideMusic();
        this.giveHeads();
    }

    public override function dispose(): Void {
        super.dispose();
        if (HUD.ME != null) {
            HUD.ME.hideBossBar();
        }
        if (this._level.game.isTraining() && (this._level.game.hero.cd == null || !this._level.game.hero.cd.fastCheck.exists(771751936))) {
            this._level.game.delayer.addS(null, this.tpHeroBackToTraining, 1.0);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.permanentLT == null && this._level.game.data.twitchBossDisplayName != null) {
            super.setPermanentLightTip(Std.string(this._level.game.data.twitchBossDisplayName), null, Direction.Down);
        }
        this.checkForLevelUp();
    }

    public function checkForLevelUp(): Void {
        var var17: Bool;
        if (this.isReady() && this.canLevelUp() && this.nemesisTarget != null) {
            var nemesisTarget2: Entity = this.nemesisTarget;
            var17 = nemesisTarget2.life > 0 && !nemesisTarget2.destroyed;
        } else {
            var17 = false;
        }
        if (var17 && this.life > 0 && !this.destroyed) {
            for (slu in this.levelUpSteps) {
                if (slu.curLB == this.bossLevel && super.getLifeRatio() < slu.lifeStep && (slu.cond == null || slu.cond())) {
                    this.prepareLevelUp();
                    break;
                }
            }
        }
    }

    public function getLifeRatioForStep(lb: Int): Float {
        for (step in this.levelUpSteps) {
            if (step.curLB == lb) {
                return step.lifeStep;
            }
        }
        tool.log.LogUtils.logWarning("This boss does not have a level up step for " + lb, cast { fileName: "src/en/mob/Boss.hx", lineNumber: 210, className: "en.mob.Boss", methodName: "getLifeRatioForStep" });
        return 1.0;
    }

    public function removeAllLevelUpSteps(): Void {
        this.levelUpSteps = ([] : Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>);
    }

    public function preventBossFightEscape(): Void {
        var var11: Room;
        var var12: LevelMap;
        var var24: Room;
        var var26: LevelMap;
        var var36: Room;
        var var38: LevelMap;
        var var50: Room;
        var var52: LevelMap;
        var var67: Room;
        var var69: LevelMap;
        var var78: Room;
        var var80: LevelMap;
        var var90: Room;
        var var92: LevelMap;
        var var106: Room;
        var var108: LevelMap;
        if (this.battleZone == null) {
            return;
        }
        if (!this.combatStarted()) {
            return;
        }
        var _hero: en.Hero = this._level.game.hero;
        if (_hero == null) {
            return;
        }
        var newcx: Int = _hero.cx;
        var newcy: Int = _hero.cy;
        var cx2: Int = _hero.cx;
        if (this._level == null) {
            var11 = null;
        } else {
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            var11 = var12.getRoomAt(this.cx, this.cy);
        }
        if (cx2 < var11.x + this.battleZone.cx) {
            if (this._level == null) {
                var24 = null;
            } else {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                var24 = var26.getRoomAt(this.cx, this.cy);
            }
            newcx = var24.x + this.battleZone.cx;
        } else {
            var cx3: Int = _hero.cx;
            if (this._level == null) {
                var36 = null;
            } else {
                if (this._level == null) {
                    var38 = null;
                } else {
                    var38 = this._level.map;
                }
                var36 = var38.getRoomAt(this.cx, this.cy);
            }
            var var45: Int = var36.x + this.battleZone.cx;
            if (cx3 >= var45 + this.battleZone.width) {
                if (this._level == null) {
                    var50 = null;
                } else {
                    if (this._level == null) {
                        var52 = null;
                    } else {
                        var52 = this._level.map;
                    }
                    var50 = var52.getRoomAt(this.cx, this.cy);
                }
                newcx = var50.x + this.battleZone.cx + this.battleZone.width - 1;
            }
        }
        var cy2: Int = _hero.cy;
        if (this._level == null) {
            var67 = null;
        } else {
            if (this._level == null) {
                var69 = null;
            } else {
                var69 = this._level.map;
            }
            var67 = var69.getRoomAt(this.cx, this.cy);
        }
        if (cy2 < var67.y + this.battleZone.cy) {
            if (this._level == null) {
                var78 = null;
            } else {
                if (this._level == null) {
                    var80 = null;
                } else {
                    var80 = this._level.map;
                }
                var78 = var80.getRoomAt(this.cx, this.cy);
            }
            newcy = var78.y + this.battleZone.cy;
        } else {
            var cy3: Int = _hero.cy;
            if (this._level == null) {
                var90 = null;
            } else {
                if (this._level == null) {
                    var92 = null;
                } else {
                    var92 = this._level.map;
                }
                var90 = var92.getRoomAt(this.cx, this.cy);
            }
            var var102: Int = var90.y + this.battleZone.cy + this.battleZone.width;
            if (cy3 >= var102 - 1) {
                if (this._level == null) {
                    var106 = null;
                } else {
                    if (this._level == null) {
                        var108 = null;
                    } else {
                        var108 = this._level.map;
                    }
                    var106 = var108.getRoomAt(this.cx, this.cy);
                }
                newcy = var106.y + this.battleZone.cy + this.battleZone.width;
            }
        }
        if (newcx != _hero.cx || newcy != _hero.cy) {
            _hero.safeTpTo(newcx, newcy, _hero.xr, _hero.yr, true);
        }
    }

    public function giveAchievements(): Void {
        if (this._level.game.isBossRush() || this._level.game.isTraining()) {
            return;
        }
        if (this.defeatAchievement != null) {
            Achievements.setAchievement(this.defeatAchievement);
        }
        if (this.defeatFlawlessAchievement != null && this._level.game.hero.shouldGetFlawlessAchievement()) {
            Achievements.setAchievement(this.defeatFlawlessAchievement);
        }
    }

    public function giveHeadFeedback(headItem: String): Void {
        this._level.game.log.head(headItem);
    }

    public function giveHeads(): Void {
        var var16: User;
        if (this._level.game.get_isInSubMode()) {
            return;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var checkBoss2: Bool = tool.HeadCheckHelper.checkBoss(this._infos.id, null);
        if (checkBoss2) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var bossHead: String = tool.HeadCheckHelper.getBossHead(this._infos.id);
            this.giveHeadFeedback(bossHead);
        }
        if (this._level.game.hero.shouldGetFlawlessAchievement() && this.flawlessHeadIndex >= 0) {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.game.user;
            }
            var16.story.setBitFlag(tool.HeadCheckHelper.flawlessHeadFlagName, this.flawlessHeadIndex, true);
            if (tool.HeadCheckHelper.checkFlawless(null)) {
                this.giveHeadFeedback("Flawless");
            }
        }
        var blowTorchBlackInfos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("BlowTorchBlack");
        var lifeRatio: Float = this._level.game.hero.getLifeRatio();
        if (cast(blowTorchBlackInfos.props.prct, Float) >= lifeRatio && tool.HeadCheckHelper.unlockHead(blowTorchBlackInfos.id)) {
            this.giveHeadFeedback(blowTorchBlackInfos.id);
        }
        if (this.lastAtkData != null && this.lastAtkData.sourceWeapon != null && Std.is(this.lastAtkData.sourceWeapon, tool.weap.FlameThrower) && tool.HeadCheckHelper.unlockHead("BlowTorchRed")) {
            this.giveHeadFeedback("BlowTorchRed");
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Boss.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Boss.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var bossLevel2: Int = this.bossLevel;
        if (bossLevel2 >= 0 && bossLevel2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = bossLevel2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), bossLevel2);
            @:privateAccess out4.pos += 4;
        }
        var offsetCamX2: Int = this.offsetCamX;
        if (offsetCamX2 >= 0 && offsetCamX2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = offsetCamX2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), offsetCamX2);
            @:privateAccess out7.pos += 4;
        }
        var offsetCamY2: Int = this.offsetCamY;
        if (offsetCamY2 >= 0 && offsetCamY2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = offsetCamY2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), offsetCamY2);
            @:privateAccess out10.pos += 4;
        }
        var var99: Int = (this.cameraTrackingDisabled ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out11.b);
        var pos8: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos8 + 1;
        b8[pos8] = var99;
        var var109: Int = (this.ready ? 1 : 0);
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
            (@:privateAccess out12.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out12.b);
        var pos9: Int = (@:privateAccess out12.pos);
        @:privateAccess out12.pos = pos9 + 1;
        b9[pos9] = var109;
        __ctx.addKnownRef(this.battleZone);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bossLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("offsetCamX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("offsetCamY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cameraTrackingDisabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ready");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("battleZone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Marker"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Boss.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.ready = false;
        this.defeatAchievement = null;
        this.defeatFlawlessAchievement = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var15: Int = input2.get(inPos2);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bossLevel = var15;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var24: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var26: Int = input3.get(inPos3);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offsetCamX = var26;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var35: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var37: Int = input4.get(inPos4);
        if (var37 == 128) {
            var37 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.offsetCamY = var37;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.cameraTrackingDisabled = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.ready = input6.get(inPos6) != 0;
        this.battleZone = (cast __ctx.getRef(Marker, Marker.__clid) : Marker);
    }
}
