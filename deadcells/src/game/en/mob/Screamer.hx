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
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;
import ui.LogManager;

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
    @:s public var swords: Array<en.mob.ScreamerSword>;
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
        this.swords = ([] : Array<en.mob.ScreamerSword>);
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
        var get2: SpriteLib = Assets.lib.get("atlas/hammer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/hammer_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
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
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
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
                if (!this.cd._hasSetF(473956352, 0.06 * this.cd.baseFps, false)) {
                    for (i in left...right + 1) {
                        this._level.fx.screamerSwordAnnounce(i * 24, (this.cy + 1) * 24, r);
                    }
                }
            };
            atk.dynOnAttackAnim = function(): Void {
                this.spr.get_anim().play("atk", null, null);
                atk.playReleaseSfx(null, null);
            };
            atk.dynOnExecute = (this_) -> {
            var levelMap: LevelMap;
            var n: Int;
            var cy2: Int;
            var levelMap2: LevelMap;
            var n2: Int;
            var n3: Int;
            var flag: Bool;
            var levelMap3: LevelMap;
            var n4: Int;
            var cy3: Int;
            var levelMap4: LevelMap;
            var n5: Int;
            var n6: Int;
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
                n = this.cx + i + 1;
                cy2 = this.cy;
                if (!(levelMap.hasColl(n, cy2))) {
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    n2 = this.cx + i + 1;
                    n3 = this.cy + 1;
                    flag = !(levelMap2.hasColl(n2, n3));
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
                n4 = this.cx - (i + 1);
                cy3 = this.cy;
                if (!(levelMap3.hasColl(n4, cy3))) {
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    n5 = this.cx - (i + 1);
                    n6 = this.cy + 1;
                    flag2 = !(levelMap4.hasColl(n5, n6));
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
            var inf1: Rows.MobSkillRow = super.getOldSkillInfos("shove");
            var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
            atk2.addFrontCircle(inf1.radius, false, null);
            atk2.dynOnChargeStart = () -> {
            this.spr.get_anim().play("atkLoadA", null, null).loop(null);
            atk2.playChargeSfx(null, null);
            return;
        };
            atk2.dynOnAttackAnim = () -> {
            this.spr.get_anim().play("atkA", null, null);
            atk2.playReleaseSfx(null, null);
            return;
        };
            atk2.dynOnChargeComplete = function(): Void {
                this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk2.getCastSpeed(), null);
            };
            atk2.dynOnTouchEntity = function(e: Entity): Void {
                var ad = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, e);
                if (ad.isSuccess()) {
                    e.bump(cast(inf1.props.bump, Float) * (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)), 0.0, null);
                }
            };
            atk2.canUse = () -> this.isAwake;
        }
        {
            var inf2: Rows.MobSkillRow = super.getOldSkillInfos("scream");
            var atk1: OldSkill = super.createOldSkill("scream", null);
            atk1.setTimers(this.chargescreamS, inf2.coolDown, inf2.lockAiAfter);
            atk1.dynOnChargeStart = () -> {};
            atk1.dynOnAttackAnim = () -> {};
            atk1.dynOnCharging = function(r: Float) {
            this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0 * (1.0 - r), r, null);
            this._level.fx.chargeCaster(this, r, 16762368);
        };
            atk1.dynOnChargeComplete = function() {
            var cdInst: tool.Cooldown.ToolCdInst;
            var lifeRatio: Float = this.getLifeRatio();
            this.setElite(false);
            this.eliteWakeUp(null);
            this.eliteAnger();
            this.initLife(this.maxLife * lifeRatio, this.maxLife);
            this.lockAiS(2.0);
            var arg0Cd: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(654311424);
            if (get2 == null || !(frames < get2.frames) || !false) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(654311424, frames);
                        arg0Cd.fastCheck.set(654311424, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            this._level.fx.behemothScream(this.get_headX(), this.get_headY(), this.dir);
            this._level.viewport.shakeS(0.0, 1.0, 3.0);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_behemoth_shout.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
            atk1.dynOnInterrupt = (this_) -> {
            var this2: en.mob.Screamer = this;
            this2.chargescreamS *= 0.75;
            atk1.setTimers(this.chargescreamS, inf2.coolDown, inf2.lockAiAfter);
            atk1.startCooldown(null);
            return;
        };
        }
        {
            var inf3: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
            var atk11: OldSkill = super.createOldSkill("teleport", null);
            atk11.setTimers(inf3.charge, inf3.coolDown, inf3.lockAiAfter);
            atk11.dynOnChargeStart = function(): Void { atk11.playChargeSfx(null, null); };
            atk11.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16745984); };
            atk11.dynOnChargeComplete = () -> {
            var dir: Int;
            var cdInst: tool.Cooldown.ToolCdInst;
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
            atk11.playReleaseSfx(null, null);
            this.tcx = this.tcy = null;
            var this3: en.mob.Screamer = this;
            this3.tpCounter--;
            var tpCounter: Int = this.tpCounter;
            if (tpCounter == 0) {
                var cd2: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                cd2._setF(656408576, (10.0 + Math.random() * 5.0) * cd3.baseFps, false);
                this.getOldSkill("scream").prepare(null);
            }
            return;
        };
        }
    }

    public function getDisabledSword(): en.mob.ScreamerSword {
        var s: en.mob.ScreamerSword;
        var s: en.mob.ScreamerSword;
        for (s_it in this.swords) {
            s = s_it;
            if (!s.isActivated) {
                return s;
            }
        }
        s = new en.mob.ScreamerSword(this, super.getOldSkillInfos("popSword"));
        s.init();
        this.swords.push(s);
        return s;
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (!super.hasSkillCharging() && this.isAwake && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            flag = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            if (!this.elite) {
                var flag2: Bool;
                if (this.tpCounter == 0 && !this.cd.fastCheck.exists(656408576)) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var value: Float;
                    value = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
                    var value2: Float;
                    value2 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
                    var value3: Float;
                    value3 = Math.sqrt(value * value + value2 * value2);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    flag2 = value3 < cast(this._infos.props.near, Float);
                } else {
                    flag2 = false;
                }
                if (flag2 && this.aTarget.get_pf() == super.get_pf()) {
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
                    var n: Int;
                    n = item2.y + 1;
                    flag2 = !(levelMap2.hasColl(x3, n));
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
                    var n2: Int;
                    n2 = item2.x + item2.y * levelMap3.wid;
                    if (n2 >= levelMap3.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap3.fastSpots[n2];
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
                var value: Float;
                value = s.cx + s.xr;
                var value2: Float;
                value2 = s.cy + s.yr - 0.020833333333333332 * s.hei;
                var value3: Float;
                value3 = item8.x + 0.5;
                var value4: Float;
                value4 = item8.y + 0.5;
                var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                all4 = h.all[i8];
                all4.score += Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
            }
        }
        for (i9 in 0...(h.elementsCount)) {
            if (!h.all[i9].out) {
                var item9: h2d.col.IPoint = untyped h.all[i9].item;
                var aTarget: Entity;
                aTarget = s.aTarget;
                var value5: Float;
                value5 = aTarget.cx + aTarget.xr;
                var value6: Float;
                value6 = aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei;
                var value7: Float;
                value7 = item9.x + 0.5;
                var value8: Float;
                value8 = item9.y + 0.5;
                var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                all5 = h.all[i9];
                all5.score += Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8));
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
            cd2._setF(656408576, 5.0 * this.cd.baseFps, false);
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
            this.pointer = new Pointer(this, GetText.inlineL113(Lang.t, "Éliminez le !", null), 99999.0, 13503262);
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
