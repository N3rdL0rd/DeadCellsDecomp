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

enum __ClosureCtx_13957 {
    Ctx(arg0: Array<Int>, arg1: Array<Int>, arg2: en.mob.Screamer);
}

enum __ClosureCtx_13959 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Screamer);
}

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
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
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
            var var12: LevelMap;
            var var37: Int;
            var cy2: Int;
            var var19: LevelMap;
            var var60: Int;
            var var64: Int;
            var var79: Bool;
            var var83: LevelMap;
            var var90: Int;
            var cy3: Int;
            var var25: LevelMap;
            var var118: Int;
            var var122: Int;
            var var137: Bool;
            var left: Bool = true;
            var right: Bool = true;
            var radius2: Int = Std.int(inf.radius);
            for (i in 0...radius2) {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                var37 = this.cx + i + 1;
                cy2 = this.cy;
                if (!(var12.hasColl(var37, cy2))) {
                    if (this._level == null) {
                        var19 = null;
                    } else {
                        var19 = this._level.map;
                    }
                    var60 = this.cx + i + 1;
                    var64 = this.cy + 1;
                    var79 = !(var19.hasColl(var60, var64));
                } else {
                    var79 = true;
                }
                if (var79) {
                    left = false;
                }
                if (this._level == null) {
                    var83 = null;
                } else {
                    var83 = this._level.map;
                }
                var90 = this.cx - (i + 1);
                cy3 = this.cy;
                if (!(var83.hasColl(var90, cy3))) {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    var118 = this.cx - (i + 1);
                    var122 = this.cy + 1;
                    var137 = !(var25.hasColl(var118, var122));
                } else {
                    var137 = true;
                }
                if (var137) {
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
            var var55: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(654311424);
            if (get2 == null || !(var55 < get2.frames) || !false) {
                if (var55 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var55;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(654311424, var55);
                        arg0Cd.fastCheck.set(654311424, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            this._level.fx.behemothScream(this.get_headX(), this.get_headY(), this.dir);
            this._level.viewport.shakeS(0.0, 1.0, 3.0);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_behemoth_shout.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            this._level.fx.customMask(16777215, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var var85: Int = 0;
            for (var37 in (cast this._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
                if (var37.life > 0 && !var37.destroyed && var37.get_pf() == this.get_pf()) {
                    var85++;
                }
            }
            if (var85 <= 3) {
                var randList: RandList = new RandList(Std.random, cast null);
                randList.add((["Lancer", "Lancer", "Lancer", "Grenader"] : Array<String>), 5);
                randList.add((["Lancer", "Lancer", "Grenader", "Grenader"] : Array<String>), 5);
                randList.add((["Lancer", "Lancer", "Shield", "Shield"] : Array<String>), 4);
                randList.add((["Lancer", "Grenader", "Shield", "Shield"] : Array<String>), 4);
                randList.add((["Hooker", "Lancer", "Lancer"] : Array<String>), 3);
                randList.add((["Hooker", "Shield", "Shield"] : Array<String>), 2);
                for (var187 in (cast randList.draw(null) : Array<String>)) {
                    en.Mob.create(var187, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                }
            }
        };
            atk1.dynOnInterrupt = (this_) -> {
            var var2: en.mob.Screamer = this;
            var2.chargescreamS *= 0.75;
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
            var var67: Int;
            var cdInst: tool.Cooldown.ToolCdInst;
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast(this.tcx, Int) + 0.5) * 24.0, (cast(this.tcy, Int) + 0.5) * 24.0, 16737792);
            var tcx2: Int = cast(this.tcx, Int);
            if (this.cx < tcx2) {
                var67 = 1;
            } else {
                var tcx3: Int = cast(this.tcx, Int);
                if (tcx3 < this.cx) {
                    var67 = -1;
                } else {
                    var67 = this.dir;
                }
            }
            var var75: Int = (var67 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var75) {
                this.onDirChange(var75);
            }
            @:bypassAccessor this.dir = var75;
            this.setPosCase(cast(this.tcx, Int), cast(this.tcy, Int), null, null);
            atk11.playReleaseSfx(null, null);
            this.tcx = this.tcy = null;
            var var94: en.mob.Screamer = this;
            var94.tpCounter--;
            var tpCounter2: Int = this.tpCounter;
            if (tpCounter2 == 0) {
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
        var var32: Bool;
        if (!super.hasSkillCharging() && this.isAwake && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var32 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var32 = false;
        }
        if (var32) {
            if (!this.elite) {
                var var21: Bool;
                if (this.tpCounter == 0 && !this.cd.fastCheck.exists(656408576)) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var44: Float;
                    var44 = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
                    var var57: Float;
                    var57 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
                    var var61: Float;
                    var61 = Math.sqrt(var44 * var44 + var57 * var57);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var21 = var61 < cast(this._infos.props.near, Float);
                } else {
                    var21 = false;
                }
                if (var21 && this.aTarget.get_pf() == super.get_pf()) {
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
        for (var57 in 0...(h.elementsCount)) {
            var var110: Bool;
            if (!h.all[var57].out) {
                var item2: h2d.col.IPoint = untyped h.all[var57].item;
                var var22: LevelMap;
                if (s._level == null) {
                    var22 = null;
                } else {
                    var22 = s._level.map;
                }
                var x2: Int;
                x2 = item2.x;
                var y2: Int;
                y2 = item2.y;
                var var98: Bool;
                if (!(var22.hasColl(x2, y2))) {
                    var var26: LevelMap;
                    if (s._level == null) {
                        var26 = null;
                    } else {
                        var26 = s._level.map;
                    }
                    var x3: Int;
                    x3 = item2.x;
                    var var83: Int;
                    var83 = item2.y + 1;
                    var98 = !(var26.hasColl(x3, var83));
                } else {
                    var98 = true;
                }
                if (!var98) {
                    var var100: LevelMap;
                    if (s._level == null) {
                        var100 = null;
                    } else {
                        var100 = s._level.map;
                    }
                    var var107: Int;
                    var107 = item2.x + item2.y * var100.wid;
                    if (var107 >= var100.fastSpots.length) {
                        var110 = false;
                    } else {
                        var var34: SpotFlags;
                        var34 = var100.fastSpots[var107];
                        var var121: Bool;
                        var spotK: Int = 17;
                        if (var34 != null && (spotK > 31 ? var34.high : var34.low) & 1 << spotK != 0) { var121 = true; } else { var121 = false; }
                        var110 = var121;
                    }
                } else {
                    var110 = true;
                }
            } else {
                var110 = false;
            }
            if (var110) {
                h.all[var57].out = true;
            }
        }
        for (var132 in 0...(h.elementsCount)) {
            var var173: Bool;
            if (!h.all[var132].out) {
                var item3: h2d.col.IPoint = untyped h.all[var132].item;
                var var147: LevelMap;
                if (s._level == null) {
                    var147 = null;
                } else {
                    var147 = s._level.map;
                }
                if (var147.platformGrid[item3.x + item3.y * var147.wid] != null) {
                    var var159: LevelMap;
                    if (s._level == null) {
                        var159 = null;
                    } else {
                        var159 = s._level.map;
                    }
                    var173 = var159.platformGrid[item3.x + item3.y * var159.wid].wid < 3;
                } else {
                    var173 = true;
                }
            } else {
                var173 = false;
            }
            if (var173) {
                h.all[var132].out = true;
            }
        }
        for (var182 in 0...(h.elementsCount)) {
            var var206: Bool;
            if (!h.all[var182].out) {
                var item4: h2d.col.IPoint = untyped h.all[var182].item;
                var var197: LevelMap;
                if (s._level == null) {
                    var197 = null;
                } else {
                    var197 = s._level.map;
                }
                var roomAt: Room;
                roomAt = var197.getRoomAt(item4.x, item4.y);
                var206 = roomAt != null && (roomAt.rType == "Trap_1" || roomAt.rType == "Trap_2" || roomAt.rType == "Trap_3");
            } else {
                var206 = false;
            }
            if (var206) {
                h.all[var182].out = true;
            }
        }
        for (var215 in 0...(h.elementsCount)) {
            var var234: Bool;
            if (!h.all[var215].out) {
                var itemX: h2d.col.IPoint = untyped h.all[var215].item;
                path.length = path.offset = 0;
                var234 = path.length == 0 || path.length >= 10;
            } else {
                var234 = false;
            }
            if (var234) {
                h.all[var215].out = true;
            }
        }
        for (var243 in 0...(h.elementsCount)) {
            if (!h.all[var243].out) {
                var item5: h2d.col.IPoint = untyped h.all[var243].item;
                var var258: LevelMap;
                if (s._level == null) {
                    var258 = null;
                } else {
                    var258 = s._level.map;
                }
                var var262: tool.DecisionHelper.DecisionElement<Dynamic>;
                var262 = h.all[var243];
                var262.score += (var258.platformGrid[item5.x + item5.y * var258.wid] != s.aTarget.get_pf() ? 10.0 : 0.0);
            }
        }
        for (vp in this.visitedPoint) {
            for (var284 in 0...(h.elementsCount)) {
                if (!h.all[var284].out) {
                    var item6: h2d.col.IPoint = untyped h.all[var284].item;
                    var x4: Float;
                    x4 = item6.x;
                    var y3: Float;
                    y3 = item6.y;
                    var vpCx: Float;
                    vpCx = vp.cx;
                    var vpCy: Float;
                    vpCy = vp.cy;
                    var var305: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var305 = h.all[var284];
                    var305.score += ((x4 - vpCx) * (x4 - vpCx) + (y3 - vpCy) * (y3 - vpCy) < radiusCheck * radiusCheck ? -15 : 0);
                }
            }
        }
        for (var318 in 0...(h.elementsCount)) {
            if (!h.all[var318].out) {
                var var327: tool.DecisionHelper.DecisionElement<Dynamic>;
                var327 = h.all[var318];
                var score2: Float;
                score2 = var327.score;
                var item7: h2d.col.IPoint = untyped h.all[var318].item;
                var var338: LevelMap;
                if (s._level == null) {
                    var338 = null;
                } else {
                    var338 = s._level.map;
                }
                var roomAt2: Room;
                roomAt2 = var338.getRoomAt(item7.x, item7.y);
                var327.score = score2 + (roomAt2 != null && roomAt2.rType != "Combat" && roomAt2.rType != "Corridor" ? -100.0 : 0.0);
            }
        }
        for (var351 in 0...(h.elementsCount)) {
            if (!h.all[var351].out) {
                var item8: h2d.col.IPoint = untyped h.all[var351].item;
                var var368: Float;
                var368 = s.cx + s.xr;
                var var376: Float;
                var376 = s.cy + s.yr - 0.020833333333333332 * s.hei;
                var var380: Float;
                var380 = item8.x + 0.5;
                var var384: Float;
                var384 = item8.y + 0.5;
                var var387: tool.DecisionHelper.DecisionElement<Dynamic>;
                var387 = h.all[var351];
                var387.score += Math.sqrt((var368 - var380) * (var368 - var380) + (var376 - var384) * (var376 - var384));
            }
        }
        for (var402 in 0...(h.elementsCount)) {
            if (!h.all[var402].out) {
                var item9: h2d.col.IPoint = untyped h.all[var402].item;
                var aTarget2: Entity;
                aTarget2 = s.aTarget;
                var var420: Float;
                var420 = aTarget2.cx + aTarget2.xr;
                var var428: Float;
                var428 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var var432: Float;
                var432 = item9.x + 0.5;
                var var436: Float;
                var436 = item9.y + 0.5;
                var var439: tool.DecisionHelper.DecisionElement<Dynamic>;
                var439 = h.all[var402];
                var439.score += Math.sqrt((var420 - var432) * (var420 - var432) + (var428 - var436) * (var428 - var436));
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

    @:generated public static function __anon_28635(left: __ClosureCtx_13957, right: Float): Void {
        if (!(switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; }).cd._hasSetF(473956352, 0.06 * (switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; }).cd.baseFps, false)) {
            var var57: Int = (switch (left) { case __ClosureCtx_13957.Ctx(_, __param, _): __param; })[0] + 1;
            for (i in (switch (left) { case __ClosureCtx_13957.Ctx(__param, _, _): __param; })[0]...var57) {
                var var58: en.mob.Screamer;
                var58 = (switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; });
                var var24: pr.Level;
                var24 = var58._level;
                var fx2: Fx;
                fx2 = var58._level.fx;
                var var59: Float;
                var59 = i * 24;
                var var60: en.mob.Screamer;
                var60 = (switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; });
                var cy2: Int;
                cy2 = var60.cy;
                fx2.screamerSwordAnnounce(var59, (var60.cy + 1) * 24, right);
            }
        }
    }

    @:generated public static function __anon_28636(atk: __ClosureCtx_13959): Void {
        (switch (atk) { case __ClosureCtx_13959.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_13959.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
    }

}
