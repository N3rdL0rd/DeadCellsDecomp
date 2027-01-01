// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.Pointer;
import libs.RandList;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.misc.Bresenham;
import ui.LogManager;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Screamer extends en.Mob {
    public static var __eclids: Array<Int> = [60101, 32068, 38538];

    @:s public var birds: Array<en.mob.Fly>;
    @:s public var tcx: Null<Int>;
    @:s public var tcy: Null<Int>;
    @:s public var tpCounter: Int;
    @:s public var chargescreamS: Float;
    @:s public var isAwake: Bool;
    public var pointer: Pointer;
    @:s public var visitedPoint: Array<{ var cx: Int; var cy: Int; var radius: Float; }> = ([] : Array<{ var cx: Int; var cy: Int; var radius: Float; }>);
    @:s public var us: en.inter.UpgradeShrine;
    @:s public var swords: Array<en.mob.Screamer.ScreamerSword>;
    public var dbgs: Array<h2d.Object> = ([] : Array<h2d.Object>);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Screamer", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.birds = ([] : Array<en.mob.Fly>);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("scream");
        this.chargescreamS = inf.charge;
        this.isAwake = false;
        this.tpCounter = 0;
        this.swords = ([] : Array<en.mob.Screamer.ScreamerSword>);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Screamer {
        var e: en.mob.Screamer = new en.mob.Screamer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function addToLoot(lt: LootType, flawless: Bool = false): Void {
        super.addToLoot(lt);
        if (this._level.map.id == "Castle") {
            switch (lt) {
                case InvItem(ii):
                    if (ii.hasTag("TierUpgrade")) {
                        var upgradeShrine = new en.inter.UpgradeShrine(this._level, this.cx, this.cy, ii);
                        upgradeShrine.init();
                        this.us = upgradeShrine;
                        this.us.breakIt();
                        return;
                    }
                default:
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/hammer.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.hammer_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.7;
        super.colorize(16711680, null);
        en.mob.CastleFly.preloadGfx();
    }

    public override function init(): Void {
        super.init();
        super.setAffectS(66, 99999.0);
        this.isAlwaysUpdated = this.isAwake;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
        if (this.pointer != null) {
            this.pointer.destroyed = true;
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        {
            var left = 0;
            var right = 0;
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("popSword");
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
            atk.addSurroundingCircle(inf.radius);
            atk.dynOnChargeStart = function(): Void {
                this.spr.get_anim().play("atkLoad", null, null).loop(null);
                atk.playChargeSfx(null, null);
                left = right = this.cx;
                for (i in 0...Std.int(inf.radius)) {
                    if (!(this._level == null ? null : this._level.map).hasColl(this.cx - (i + 1), this.cy)
                        && (this._level == null ? null : this._level.map).hasColl(this.cx - (i + 1), this.cy + 1)) {
                        left--;
                    }
                }
                for (i in 0...Std.int(inf.radius)) {
                    if (!(this._level == null ? null : this._level.map).hasColl(this.cx + i + 1, this.cy)
                        && (this._level == null ? null : this._level.map).hasColl(this.cx + i + 1, this.cy + 1)) {
                        right++;
                    }
                }
            };
            atk.dynOnCharging = function(r: Float): Void {
                if (!this.cd.hasSetF("landFx", 0.06 * this.cd.baseFps, false)) {
                    for (i in left...right + 1) {
                        this._level.fx.screamerSwordAnnounce(i * 24, (this.cy + 1) * 24, r);
                    }
                }
            };
            atk.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("atk", null, null);
                atk.playReleaseSfx(null, null);
            };
            atk.dynOnExecute = (r) -> {
            var levelMap: LevelMap;
            var cx: Int;
            var cy2: Int;
            var levelMap2: LevelMap;
            var cx2: Int;
            var belowCy: Int;
            var flag: Bool;
            var levelMap3: LevelMap;
            var cx3: Int;
            var cy3: Int;
            var levelMap4: LevelMap;
            var cx4: Int;
            var belowCy2: Int;
            var flag2: Bool;
            var left: Bool = true;
            var right: Bool = true;
            var radius: Int = Std.int(inf.radius);
            for (i in 0...radius) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                cx = this.cx + i + 1;
                cy2 = this.cy;
                if (!(levelMap.hasColl(cx, cy2))) {
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    cx2 = this.cx + i + 1;
                    belowCy = this.cy + 1;
                    flag = !(levelMap2.hasColl(cx2, belowCy));
                } else {
                    flag = true;
                }
                if (flag) {
                    left = false;
                }
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                cx3 = this.cx - (i + 1);
                cy3 = this.cy;
                if (!(levelMap3.hasColl(cx3, cy3))) {
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    cx4 = this.cx - (i + 1);
                    belowCy2 = this.cy + 1;
                    flag2 = !(levelMap4.hasColl(cx4, belowCy2));
                } else {
                    flag2 = true;
                }
                if (flag2) {
                    right = false;
                }
                if (left) {
                    this.getDisabledSword().prepare((this.cx + this.xr) * 24.0 + (i + 1) * 24);
                }
                if (right) {
                    this.getDisabledSword().prepare((this.cx + this.xr) * 24.0 - (i + 1) * 24);
                }
            }
            this.lockAiS(cast(inf.props.stayDuration, Float) + 0.2);
            return;
        };
            atk.canUse = () -> this.isAwake;
        }
        {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("shove");
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
            atk.addFrontCircle(inf.radius, false, null);
            atk.dynOnChargeStart = () -> {
            this.spr.get_anim().play("atkLoadA", null, null).loop(null);
            atk.playChargeSfx(null, null);
            return;
        };
            atk.dynOnAttackAnim = () -> {
            this.spr.get_anim().play("atkA", null, null);
            atk.playReleaseSfx(null, null);
            return;
        };
            atk.dynOnChargeComplete = function(): Void {
                this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
            };
            atk.dynOnTouchEntity = function(e: Entity): Void {
                var ad = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
                if (ad.isSuccess()) {
                    e.bump(cast(inf.props.bump, Float) * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)), 0.0, null);
                }
            };
            atk.canUse = () -> this.isAwake;
        }
        {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("scream");
            var atk: OldSkill = super.createOldSkill("scream", null);
            atk.setTimers(this.chargescreamS, inf.coolDown, inf.lockAiAfter);
            atk.dynOnChargeStart = () -> {};
            atk.dynOnAttackAnim = () -> {};
            atk.dynOnCharging = function(r: Float) {
            this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0 * (1.0 - r), r, null);
            this._level.fx.chargeCaster(this, r, 16762368);
        };
            atk.dynOnChargeComplete = function() {
            var lifeRatio: Float = this.getLifeRatio();
            this.setElite(false);
            this.eliteWakeUp(null);
            this.eliteAnger();
            this.initLife(this.maxLife * lifeRatio, this.maxLife);
            this.lockAiS(2.0);
            this.cd.setS("isScreaming", 2.0, false);
            this._level.fx.behemothScream(this.get_headX(), this.get_headY(), this.dir);
            this._level.viewport.shakeS(0.0, 1.0, 3.0);
            this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_behemoth_shout, this, null, null, null);
            this._level.fx.customMask(16777215, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var n7: Int = 0;
            for (n in (cast this._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
                if (n.life > 0 && !n.destroyed && n.get_pf() == this.get_pf()) {
                    n7++;
                }
            }
            if (n7 <= 3) {
                var randList: RandList<Array<String>> = new RandList(Std.random, cast null);
                randList.add((["Lancer", "Lancer", "Lancer", "Grenader"] : Array<String>), 5);
                randList.add((["Lancer", "Lancer", "Grenader", "Grenader"] : Array<String>), 5);
                randList.add((["Lancer", "Lancer", "Shield", "Shield"] : Array<String>), 4);
                randList.add((["Lancer", "Grenader", "Shield", "Shield"] : Array<String>), 4);
                randList.add((["Hooker", "Lancer", "Lancer"] : Array<String>), 3);
                randList.add((["Hooker", "Shield", "Shield"] : Array<String>), 2);
                for (item in (cast randList.draw(null) : Array<String>)) {
                    en.Mob.create(item, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                }
            }
        };
            atk.dynOnInterrupt = (r) -> {
            var this2: en.mob.Screamer = this;
            this2.chargescreamS *= 0.75;
            atk.setTimers(this.chargescreamS, inf.coolDown, inf.lockAiAfter);
            atk.startCooldown(null);
            return;
        };
        }
        {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
            var atk: OldSkill = super.createOldSkill("teleport", null);
            atk.setTimers(inf.charge, inf.coolDown, inf.lockAiAfter);
            atk.dynOnChargeStart = function(): Void { atk.playChargeSfx(null, null); };
            atk.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16745984); };
            atk.dynOnChargeComplete = () -> {
            var dir: Int;
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast(this.tcx, Int) + 0.5) * 24.0, (cast(this.tcy, Int) + 0.5) * 24.0, 16737792);
            var tcx2: Int = cast(this.tcx, Int);
            if (this.cx < tcx2) {
                dir = 1;
            } else {
                var tcx3: Int = cast(this.tcx, Int);
                if (tcx3 < this.cx) {
                    dir = -1;
                } else {
                    dir = this.dir;
                }
            }
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            this.setPosCase(cast(this.tcx, Int), cast(this.tcy, Int), null, null);
            atk.playReleaseSfx(null, null);
            this.tcx = this.tcy = null;
            var this3: en.mob.Screamer = this;
            this3.tpCounter--;
            var tpCounter: Int = this.tpCounter;
            if (tpCounter == 0) {
                var cd2: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                cd2.setF("forceStop", (10.0 + Math.random() * 5.0) * cd3.baseFps, false);
                this.getOldSkill("scream").prepare(null);
            }
            return;
        };
        }
    }

    public function getDisabledSword(): en.mob.Screamer.ScreamerSword {
        var s: en.mob.Screamer.ScreamerSword;
        var s: en.mob.Screamer.ScreamerSword;
        for (s2 in this.swords) {
            s = s2;
            if (!s.isActivated) {
                return s;
            }
        }
        s = new en.mob.Screamer.ScreamerSword(this, super.getOldSkillInfos("popSword"));
        s.init();
        this.swords.push(s);
        return s;
    }

    public override function behaviourAi(): Void {
        var aTargetAlive: Bool;
        if (!super.hasSkillCharging() && this.isAwake && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            aTargetAlive = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            aTargetAlive = false;
        }
        if (aTargetAlive) {
            if (!this.elite) {
                var inRange: Bool;
                if (this.tpCounter == 0 && !this.cd.has("forceStop")) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var dx: Float;
                    dx = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
                    var aTargetCenterY: Float;
                    aTargetCenterY = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
                    var dist: Float;
                    dist = Math.sqrt(dx * dx + aTargetCenterY * aTargetCenterY);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    inRange = dist < cast(this._infos.props.near, Float);
                } else {
                    inRange = false;
                }
                if (inRange && this.aTarget.get_pf() == super.get_pf()) {
                    this.tpCounter = 3;
                    this.visitedPoint = ([] : Array<{ var cx: Int; var cy: Int; var radius: Float; }>);
                } else {
                    if (this.tpCounter > 0) {
                        if (super.getOldSkill("teleport").isReady()) {
                            this.prepareTeleport();
                        }
                    } else {
                        super.behaviourAi();
                    }
                }
            } else {
                super.behaviourAi();
            }
        }
    }

    public function prepareTeleport(): Void {
        var s: en.mob.Screamer = this;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var path: tool.Path = new tool.Path();
        var pts: Array<h2d.col.IPoint> = Bresenham.getDisc(this.cx, this.cy, Std.int(inf.radius));
        var radiusCheck: Float = inf.radius;
        var h: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
        for (i in 0...(h.elementsCount)) {
            var flag: Bool;
            if (!h.all[i].out) {
                var item2: h2d.col.IPoint = untyped h.all[i].item;
                var levelMap: LevelMap;
                if (s._level == null) {
                    levelMap = null;
                } else {
                    levelMap = s._level.map;
                }
                var x2: Int;
                x2 = item2.x;
                var y2: Int;
                y2 = item2.y;
                var flag2: Bool;
                if (!(levelMap.hasColl(x2, y2))) {
                    var levelMap2: LevelMap;
                    if (s._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = s._level.map;
                    }
                    var x3: Int;
                    x3 = item2.x;
                    var belowItemY: Int;
                    belowItemY = item2.y + 1;
                    flag2 = !(levelMap2.hasColl(x3, belowItemY));
                } else {
                    flag2 = true;
                }
                if (!flag2) {
                    var levelMap3: LevelMap;
                    if (s._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = s._level.map;
                    }
                    var cellIdx: Int;
                    cellIdx = item2.x + item2.y * levelMap3.wid;
                    if (cellIdx >= levelMap3.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap3.fastSpots[cellIdx];
                        var flag3: Bool;
                        var spotK: Int = 17;
                        if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag3 = true; } else { flag3 = false; }
                        flag = flag3;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
                h.all[i].out = true;
            }
        }
        for (i2 in 0...(h.elementsCount)) {
            var flag4: Bool;
            if (!h.all[i2].out) {
                var item3: h2d.col.IPoint = untyped h.all[i2].item;
                var levelMap4: LevelMap;
                if (s._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = s._level.map;
                }
                if (levelMap4.platformGrid[item3.x + item3.y * levelMap4.wid] != null) {
                    var levelMap5: LevelMap;
                    if (s._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = s._level.map;
                    }
                    flag4 = levelMap5.platformGrid[item3.x + item3.y * levelMap5.wid].wid < 3;
                } else {
                    flag4 = true;
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                h.all[i2].out = true;
            }
        }
        for (i3 in 0...(h.elementsCount)) {
            var flag5: Bool;
            if (!h.all[i3].out) {
                var item4: h2d.col.IPoint = untyped h.all[i3].item;
                var levelMap6: LevelMap;
                if (s._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = s._level.map;
                }
                var roomAt: Room;
                roomAt = levelMap6.getRoomAt(item4.x, item4.y);
                flag5 = roomAt != null && (roomAt.rType == "Trap_1" || roomAt.rType == "Trap_2" || roomAt.rType == "Trap_3");
            } else {
                flag5 = false;
            }
            if (flag5) {
                h.all[i3].out = true;
            }
        }
        for (i4 in 0...(h.elementsCount)) {
            var flag6: Bool;
            if (!h.all[i4].out) {
                var itemX: h2d.col.IPoint = untyped h.all[i4].item;
                path.length = path.offset = 0;
                flag6 = path.length == 0 || path.length >= 10;
            } else {
                flag6 = false;
            }
            if (flag6) {
                h.all[i4].out = true;
            }
        }
        for (i5 in 0...(h.elementsCount)) {
            if (!h.all[i5].out) {
                var item5: h2d.col.IPoint = untyped h.all[i5].item;
                var levelMap7: LevelMap;
                if (s._level == null) {
                    levelMap7 = null;
                } else {
                    levelMap7 = s._level.map;
                }
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = h.all[i5];
                all.score += (levelMap7.platformGrid[item5.x + item5.y * levelMap7.wid] != s.aTarget.get_pf() ? 10.0 : 0.0);
            }
        }
        for (vp in this.visitedPoint) {
            for (i6 in 0...(h.elementsCount)) {
                if (!h.all[i6].out) {
                    var item6: h2d.col.IPoint = untyped h.all[i6].item;
                    var x4: Float;
                    x4 = item6.x;
                    var y3: Float;
                    y3 = item6.y;
                    var vpCx: Float;
                    vpCx = vp.cx;
                    var vpCy: Float;
                    vpCy = vp.cy;
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = h.all[i6];
                    all2.score += ((x4 - vpCx) * (x4 - vpCx) + (y3 - vpCy) * (y3 - vpCy) < radiusCheck * radiusCheck ? -15 : 0);
                }
            }
        }
        for (i7 in 0...(h.elementsCount)) {
            if (!h.all[i7].out) {
                var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                all3 = h.all[i7];
                var score: Float;
                score = all3.score;
                var item7: h2d.col.IPoint = untyped h.all[i7].item;
                var levelMap8: LevelMap;
                if (s._level == null) {
                    levelMap8 = null;
                } else {
                    levelMap8 = s._level.map;
                }
                var roomAt2: Room;
                roomAt2 = levelMap8.getRoomAt(item7.x, item7.y);
                all3.score = score + (roomAt2 != null && roomAt2.rType != "Combat" && roomAt2.rType != "Corridor" ? -100.0 : 0.0);
            }
        }
        for (i8 in 0...(h.elementsCount)) {
            if (!h.all[i8].out) {
                var item8: h2d.col.IPoint = untyped h.all[i8].item;
                var sCellX: Float;
                sCellX = s.cx + s.xr;
                var sCenterY: Float;
                sCenterY = s.cy + s.yr - 0.020833333333333332 * s.hei;
                var value3: Float;
                value3 = item8.x + 0.5;
                var value4: Float;
                value4 = item8.y + 0.5;
                var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                all4 = h.all[i8];
                all4.score += Math.sqrt((sCellX - value3) * (sCellX - value3) + (sCenterY - value4) * (sCenterY - value4));
            }
        }
        for (i9 in 0...(h.elementsCount)) {
            if (!h.all[i9].out) {
                var item9: h2d.col.IPoint = untyped h.all[i9].item;
                var aTarget: Entity;
                aTarget = s.aTarget;
                var aTargetCellX: Float;
                aTargetCellX = aTarget.cx + aTarget.xr;
                var aTargetCenterY: Float;
                aTargetCenterY = aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei;
                var value7: Float;
                value7 = item9.x + 0.5;
                var value8: Float;
                value8 = item9.y + 0.5;
                var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                all5 = h.all[i9];
                all5.score += Math.sqrt((aTargetCellX - value7) * (aTargetCellX - value7) + (aTargetCenterY - value8) * (aTargetCenterY - value8));
            }
        }
        for (dbg in this.dbgs) {
            if (dbg != null && dbg.parent != null) {
                dbg.parent.removeChild(dbg);
            }
        }
        var best: h2d.col.IPoint = h.getBest();
        if (best != null) {
            this.teleportTo(best.x, best.y);
        }
    }

    public function teleportTo(x: Null<Int>, y: Null<Int>): Bool {
        var s: OldSkill = super.getOldSkill("teleport");
        this.tcx = x;
        this.tcy = y;
        this.move.stop();
        s.prepare(null);
        return true;
    }

    public override function onDamage(ad: tool.atk.AttackData): Void {
        super.onDamage(ad);
        if (!this.isAwake && ad.finalDmg > 0) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("forceStop", 5.0 * this.cd.baseFps, false);
            this.isAwake = true;
            this.isAlwaysUpdated = true;
            super.setNemesisTarget(this._level.game.hero);
            var gameLog: LogManager = this._level.game.log;
            var langT: GetText = Lang.t;
            var langT2: GetText = Lang.t;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            gameLog.textWithTitle(langT.get("Vous avez réveillé un ::name:: !", { _name: langT2.get(this._infos.name, null) }), Lang.t.get("Rattrapez le vite !", null), null, null);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.pointer != null) {
            this.pointer.destroyed = true;
        }
        for (s in this.swords) {
            s.destroy();
        }
        this.swords = null;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if ((this.pointer == null || this.pointer.destroyed) && this.isAwake && this.life > 0 && !this.destroyed) {
            this.pointer = new Pointer(this, Lang.t.get("Éliminez le !",null), 99999.0, 13503262);
            this.pointer.closeDistCase = 5.0;
        }
        for (b in this.birds) {
            if (b.life > 0 && !b.destroyed) {
                continue;
            }
            this.birds.remove(b);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Screamer.__eclids;
    }
}

class ScreamerSword extends Entity {
    @:generated public static var __eclids: Array<Int> = [49729, 38538];

    @:s public var inf: CdbRow<Rows.MobSkillRow2>;
    @:s public var scr: en.mob.Screamer;
    public var area: tool.Area;
    @:s public var isActivated: Bool;

    public function new(scr: en.mob.Screamer, inf: Rows.MobSkillRow) {
        super(scr._level, 0, scr.cy);
        this.isActivated = false;
        this.scr = scr;
        this.inf = inf;
        super.disableAllPhysics(true);
        this.baseWeight = 0.0;
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.set_team(this._level.teamMob);
        this.isAlwaysUpdated = true;
    }

    public override function init(): Void {
        super.init();
        this.area = new tool.Area(24.0, cast(this.inf.props.height, Float) * 24.0);
        this.area.setRelativePos(this, 0.0, 0.0);
    }

    public function prepare(xp: Float): Void {
        this.cy = this.scr.cy;
        this.yr = this.scr.yr;
        super.setPosPixel(xp, (this.cy + this.yr) * 24.0);
        var _tween: Tween = this.tw.createS(this.sprScaleY, 1.0, cast(this.inf.props.duration, Float));
        var t: Tween = _tween;
        _tween.onUpdate = function(): Void { this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0; };
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("goBackIn", (cast(this.inf.props.duration, Float) + cast(this.inf.props.stayDuration, Float)) * this.cd.baseFps, false);
        this.isActivated = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "screamerSword", 0.5, cast 1, Const.DP_ROOM_MAIN_BACK, null, null, null);
        this.sprScaleY = 0.0;
        var spr: HSprite = this.spr;
        spr.scaleY = this.sprScaleY;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "goBackIn") {
            var _tween: Tween = this.tw.createS(this.sprScaleY, 0.0, cast(this.inf.props.duration, Float));
            var t: Tween = _tween;
            _tween.onUpdate = function(): Void { this.area.heiPx = this.sprScaleY * cast(this.inf.props.height, Float) * 24.0; };
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("disable", (cast(this.inf.props.duration, Float) + 0.1) * this.cd.baseFps, false);
        }
        if (k == "disable") {
            this.isActivated = false;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.isActivated) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var area: tool.Area = this.area;
            var flag: Bool;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                }
                            }
                            flag = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value6 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                }
                            }
                            flag = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                            }
                        }
                        var eX: Float;
                        eX = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float;
                        eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            flag7 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                }
                            }
                            flag = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && !e.cd.hasSetS("screamerSwordTick", 0.5, false)) {
                var scr: en.mob.Screamer = this.scr;
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.scr, this.inf.power, Std.int((scr.brutalityTier + scr.survivalTier + scr.tacticTier) / 3.0));
                ad.addTag(7);
                ad.addTag(9);
                ad.addTag(14);
                tool.atk.AttackUtils.hit(ad, e);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Screamer.ScreamerSword.__eclids;
    }
}
