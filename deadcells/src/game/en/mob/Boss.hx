// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;

class Boss extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int): en.mob.Boss {
        var e: en.mob.Boss = new en.mob.Boss(lvl, x, y, k, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [44161, 32068, 38538];

    @:s public var bossLevel: Int;
    public var levelUpSteps: Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>;
    @:s public var offsetCamX: Int;
    @:s public var offsetCamY: Int;
    @:s public var cameraTrackingDisabled: Bool;
    @:s public var ready: Bool = false;
    @:s public var battleZone: Marker;
    public var defeatAchievement: EAchievement = null;
    public var defeatFlawlessAchievement: EAchievement = null;
    public var flawlessHeadIndex: Int;
    public var bossRoom: Room;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, k, dmgTier, lifeTier);
        this.bossLevel = 1;
        this.offsetCamX = 0;
        this.offsetCamY = 0;
        this.cameraTrackingDisabled = false;
        this.setAffectS(5, 99999.0);
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        this.battleZone = roomAt.getMarker("CustomSpot", "battleZone", false);
        this.flawlessHeadIndex = tool.HeadCheckHelper.getBossFlawlessFlagIndex(k);
    }

    public function initBossBar(): Void {
        HUD.ME.initBossBar(this, null);
    }

    public function getBossRoom(): Room {
        var room: Room;
        for (room2 in this._level.map.rooms) {
            room = room2;
            if (room.rType == "Boss") {
                return room;
            }
        }
        if (this._level == null) {
            room = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            room = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (room != null) {
            if (this._level == null) {
                return null;
            }
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            return levelMap2.getRoomAt(this.cx, this.cy);
        }
        for (room2 in this._level.map.rooms) {
            room = room2;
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

    extern public inline function screamIfAlive(): Void {
        if (this.life > 0 && !this.destroyed) {
            this.onScream();
        }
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
        if (this._level.game.isTraining() && (this._level.game.hero.cd == null || !this._level.game.hero.cd.has("noUpdate"))) {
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
        var nemesisTargetAlive: Bool;
        if (this.isReady() && this.canLevelUp() && this.nemesisTarget != null) {
            var nemesisTarget: Entity = this.nemesisTarget;
            nemesisTargetAlive = nemesisTarget.life > 0 && !nemesisTarget.destroyed;
        } else {
            nemesisTargetAlive = false;
        }
        if (nemesisTargetAlive && this.life > 0 && !this.destroyed) {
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
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (cx2 < roomAt.x + this.battleZone.cx) {
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            newcx = roomAt2.x + this.battleZone.cx;
        } else {
            var cx3: Int = _hero.cx;
            var roomAt3: Room;
            if (this._level == null) {
                roomAt3 = null;
            } else {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
            }
            var n: Int = roomAt3.x + this.battleZone.cx;
            if (cx3 >= n + this.battleZone.width) {
                var roomAt4: Room;
                if (this._level == null) {
                    roomAt4 = null;
                } else {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
                }
                newcx = roomAt4.x + this.battleZone.cx + this.battleZone.width - 1;
            }
        }
        var cy2: Int = _hero.cy;
        var roomAt5: Room;
        if (this._level == null) {
            roomAt5 = null;
        } else {
            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
            roomAt5 = levelMap5.getRoomAt(this.cx, this.cy);
        }
        if (cy2 < roomAt5.y + this.battleZone.cy) {
            var roomAt6: Room;
            if (this._level == null) {
                roomAt6 = null;
            } else {
                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                roomAt6 = levelMap6.getRoomAt(this.cx, this.cy);
            }
            newcy = roomAt6.y + this.battleZone.cy;
        } else {
            var cy3: Int = _hero.cy;
            var roomAt7: Room;
            if (this._level == null) {
                roomAt7 = null;
            } else {
                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                roomAt7 = levelMap7.getRoomAt(this.cx, this.cy);
            }
            var n2: Int = roomAt7.y + this.battleZone.cy + this.battleZone.width;
            if (cy3 >= n2 - 1) {
                var roomAt8: Room;
                if (this._level == null) {
                    roomAt8 = null;
                } else {
                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt8 = levelMap8.getRoomAt(this.cx, this.cy);
                }
                newcy = roomAt8.y + this.battleZone.cy + this.battleZone.width;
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
        if (this._level.game.get_isInSubMode()) {
            return;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var checkBoss: Bool = tool.HeadCheckHelper.checkBoss(this._infos.id.toString(), null);
        if (checkBoss) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var bossHead: String = tool.HeadCheckHelper.getBossHead(this._infos.id.toString());
            this.giveHeadFeedback(bossHead);
        }
        if (this._level.game.hero.shouldGetFlawlessAchievement() && this.flawlessHeadIndex >= 0) {
            var user: User = (this._level == null ? null : this._level.game.user);
            user.story.setBitFlag(tool.HeadCheckHelper.flawlessHeadFlagName, this.flawlessHeadIndex, true);
            if (tool.HeadCheckHelper.checkFlawless(null)) {
                this.giveHeadFeedback("Flawless");
            }
        }
        var blowTorchBlackInfos = Data.item.byId.get("BlowTorchBlack");
        var lifeRatio: Float = this._level.game.hero.getLifeRatio();
        if (cast(blowTorchBlackInfos.props.prct, Float) >= lifeRatio && tool.HeadCheckHelper.unlockHead(blowTorchBlackInfos.id.toString())) {
            this.giveHeadFeedback(blowTorchBlackInfos.id.toString());
        }
        if (this.lastAtkData != null && this.lastAtkData.sourceWeapon != null && Std.is(this.lastAtkData.sourceWeapon, tool.weap.FlameThrower) && tool.HeadCheckHelper.unlockHead("BlowTorchRed")) {
            this.giveHeadFeedback("BlowTorchRed");
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Boss.__eclids;
    }
}
