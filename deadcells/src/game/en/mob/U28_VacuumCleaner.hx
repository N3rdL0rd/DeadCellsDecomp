// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class U28_VacuumCleaner extends en.Mob {
    public static var __eclids: Array<Int> = [40139, 32068, 38538];

    @:s public var state: en.mob.VacuumState = en.mob.VacuumState.Small;
    @:s public var moneyValue: Int = 0;
    @:s public var upgradeMultiplier: Float = 1.0;
    @:s public var groundSpikeRange: Float = 0.0;
    public var spikes: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var light: tool.EntityLight;
    @:s public var tcx: Int;
    @:s public var tcy: Int;
    @:s public var haveSeenHero: Bool = false;
    public var nextIsTeleport: Bool = false;
    public var countForTeleport: Int = 2;
    public var sbFx: HSpriteBatch;
    public var fxGoldGorger: SpriteLib;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "U28_VacuumCleaner", dmgTier, lifeTier);
        this.tcx = this.tcy = -1;
        this.hei = 48.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.U28_VacuumCleaner {
        var e: en.mob.U28_VacuumCleaner = new en.mob.U28_VacuumCleaner(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    @:generated public static function preloadGfx(): SpriteLib {
        Assets.lib.get("atlas/GoldGorgerbig.atlas");
        return Assets.lib.get("atlas/GoldGorgerMiddle.atlas");
    }

    public override function init(): Void {
        super.init();
        this.bumpResistance = 0.0;
        this.spikes = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.light = super.createLight(cast(this._infos.glowInnerColor, Int), cast 0, cast 8, null);
    }

    public override function initGfx(): Void {
        if (this.spr == null) {
            super.initGfx();
        }
        this.fxGoldGorger = Assets.tryGetAtlas(DynamicLoadAtlas.FxGoldGorger);
        if (this.fxGoldGorger != null) {
            var fxGoldGorger: SpriteLib = this.fxGoldGorger;
            if (fxGoldGorger.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxGoldGorger.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var enumIndex: Int = Type.enumIndex(this.state);
        switch (enumIndex) {
            case 0:
                super.initSprite((Assets.lib.get("atlas/GoldGorgerSmall.atlas")), null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast (hxd.Res.get_loader()).loadCache("atlas/GoldGorgerSmall0_n.png", hxd.res.Image) : hxd.res.Image)));
            case 1:
                super.initSprite((Assets.lib.get("atlas/GoldGorgerMiddle.atlas")), null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast (hxd.Res.get_loader()).loadCache("atlas/GoldGorgerMiddle0_n.png", hxd.res.Image) : hxd.res.Image)));
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                super.setGlowColor(cast(this._infos.glowInnerColor, Int), 16768303, null, this.spr);
            case 2:
                super.initSprite((Assets.lib.get("atlas/GoldGorgerbig.atlas")), null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast (hxd.Res.get_loader()).loadCache("atlas/GoldGorgerbig0_n.png", hxd.res.Image) : hxd.res.Image)));
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                super.setGlowColor(cast(this._infos.glowInnerColor, Int), 16768303, null, this.spr);
        }
        this.spr.get_anim().registerStateAnim("Stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("Stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("Fall", 10, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var enumIndex: Int;
        var cy: Int;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap2.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        enumIndex = this.cx;
                        cy = this.cy;
                        flag = enumIndex >= 0 && enumIndex < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[enumIndex + cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("Land", 9, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var enumIndex: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap2.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        enumIndex = this.cx;
                        cy = this.cy;
                        flag = enumIndex >= 0 && enumIndex < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[enumIndex + cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        var flag3: Bool = this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize;
        var anim: AnimManager = this.spr.get_anim();
        anim.registerStateAnim("Walk", 1, ((flag3 ? cast 1 : 1.5) : Null<Float>), this.isWalking);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, null);
        if (this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize) {
            this.spr.get_anim().registerTransition("Idle", "LoadAtkA", "IdleLoadAtkA", cast 1, null, null);
            this.spr.get_anim().registerTransition("AtkA", "Idle", "AtkAIdle", cast 1, null, null);
            this.spr.get_anim().registerTransition("AtkB", "Idle", "AtkBIdle", cast 1, null, null);
        }
        if (this.state == en.mob.VacuumState.OofSize) {
            this.spr.get_anim().registerTransition("AtkSpikes", "Idle", "AtkSpikesIdle", cast 1, null, null);
        }
        this.spr.get_anim().registerTransition("Land", "Idle", "Rise", 1.3, null, null);
        en.mob.U28_VacuumCleaner.preloadGfx();
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        if (this.elite) {
            return;
        }
        this.elite = true;
        var tier: Int = Std.int(((this : en.Mob).brutalityTier + (this : en.Mob).survivalTier + (this : en.Mob).tacticTier) / 3.0) + 1;
        super.setBrutalityTier(tier);
        super.setSurvivalTier(tier);
        super.setTacticTier(tier);
        if (disableEliteSkill) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(102760448, 99999.0 * this.cd.baseFps, false);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(102760448);
        }
        this.state = en.mob.VacuumState.OofSize;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var propsPickUpScale: Null<Float> = this._infos.props.pickUpScale;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var dyn: Float = cast(this._infos.props.evolveThreshold[1], Float);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.upgrade(1, Math.ceil(cast(propsPickUpScale, Float) * (dyn - cast(this._infos.props.evolveThreshold[0], Float))), cast 2, true);
        super.setAffectResist(89, 0.5);
        super.setAffectResist(90, 0.5);
        super.setAffectResist(88, 0.5);
        super.setAffectResist(91, 0.5);
        super.createConfLight("Elite");
        super.createLight(16711680, 1.8, cast 10, 0.5);
        if (this.affects[60].length <= 0) {
            this.customStatuses.remove("elite");
            super.refreshIcons();
            this.customStatuses.push("elite");
            super.refreshIcons();
        }
        super.clearNemesisTarget();
        super.setAttackTarget(null);
        super.refreshIcons();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("megaPunchSmall", "FxGoldgorgerSmallAtkA/FxGoldgorgerSmallATKa");
        fxs.set("megaPunchMedium", "FxGoldGorgerMiddleAtkA/FxGoldGorgerMiddleAtkA");
        fxs.set("megaPunchBig", "FxGoldGorgerBigAtkA/FxGoldGorgerBigAtkA");
        fxs.set("comboMedium", "FxGoldGorgerMiddleAtkB/FxGoldGorgerMiddleAtkB");
        fxs.set("comboBig", "FxGoldGorgerBigAtkB/FxGoldGorgerBigAtkB");
        fxs.set("spike", "FxGoldGorgerBigAtkSpikes/FxGoldGorgerBigAtkSpikes");
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("megaPunch");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(471859200);
        var enumIndex: Int = Type.enumIndex(this.state);
        switch (enumIndex) {
            case 0:
                atk.addFrontRect(inf.radius, cast(inf.props.height, Float), null, null, null);
            case 1:
                atk.addFrontRect(inf.radius * 2.1, cast(inf.props.height, Float) * 2.0, null, null, null);
            case 2:
                atk.addFrontRect(inf.radius * 3.0, cast(inf.props.height, Float) * 3.0, null, null, null);
        }
        atk.dynOnChargeStart = () -> {
            atk.playChargeSfx(null, null);
            var state2: en.mob.VacuumState = this.state;
            if (state2 == en.mob.VacuumState.Small) {
                this.spr.get_anim().play("AtkA", null, null);
            } else {
                this.spr.get_anim().play("LoadAtkA", null, null).loop(null);
            }
            return;
        };
        atk.dynOnAttackAnim = function(): Void { atk.playReleaseSfx(null, null); };
        atk.dynOnExecute = function(value: Float): Void {
            var enumIndex2: Int = Type.enumIndex(this.state);
            switch (enumIndex2) {
                case 0:
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("megaPunchSmall"), (this.cx + this.xr) * 24.0 + -this.dir, (this.cy + this.yr) * 24.0, -this.dir, 90, 1.0, atk.getCastSpeed());
                case 1:
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("megaPunchMedium"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk.getCastSpeed());
                case 2:
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("megaPunchBig"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk.getCastSpeed());
            }
            var state2: en.mob.VacuumState = this.state;
            if (state2 != en.mob.VacuumState.Small) {
                this.spr.get_anim().play("AtkA", null, null).loop(null).stopOnLastFrame();
            }
        };
        atk.dynOnChargeComplete = () -> {
            var value2: Float;
            var pf: Platform;
            var downcast: tool.skill.OldMobSkill;
            var value3: Float = this.dir * (this.state == en.mob.VacuumState.Small ? 0.2 : 0.4);
            var life: Int = this.life;
            if (life > 0 && !this.destroyed) {
                var n: Int = (value3 > 0.0 ? 1 : -1);
                var value4: Float = 0.5 + (this.dx + this.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                var rpAbs2: Float;
                if (this.get_pf() == null) {
                    rpAbs2 = 0.0;
                } else {
                    value2 = this.cx + this.xr;
                    var left: Int;
                    if (n == -1) {
                        left = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float = value2 - left;
                    var rpAbs:Float = (value5 < 0.0 ? -value5 : value5);
                    rpAbs2 = rpAbs;
                }
                if (value4 < rpAbs2) {
                    this.bump(value3, 0.0, true);
                }
            }
            var state2: en.mob.VacuumState = this.state;
            var oldSkill: OldSkill;
            if(state2==en.mob.VacuumState.Medium || this.state==en.mob.VacuumState.OofSize) {
                oldSkill = this.getOldSkill("megaPunchCombo");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "megaPunchCombo";
                }
                downcast = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast, false, null);
                this.resetNextIsTeleport();
            }
            var state4: en.mob.VacuumState = this.state;
            if (state4 == en.mob.VacuumState.OofSize) {
                var value6: Float = atk.framesToSec(atk.coolDownF) / 2.0;
                var secToFrames: Float = atk.secToFrames(value6);
                atk.coolDownF = secToFrames;
                atk.onSetCooldown(secToFrames);
            }
            return;
        };
        atk.dynOnTouchEntity = (this_) -> {
            if (this.aTarget != null) {
                var aTarget3: Entity = this.aTarget;
                this.aTarget.bump((aTarget3==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget3.cx+aTarget3.xr)*24.0 ? -1:1))*cast(inf.props.bump,Float),0.0,null);
            }
            tool.atk.AttackUtils.createFromMobAndHit(this, cast(inf.power, Float) * (this.upgradeMultiplier * 0.7), null, this_);
            return;
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("megaPunchCombo");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var enumIndex3: Int = Type.enumIndex(this.state);
        switch (enumIndex3) {
            case 0:
            case 1:
                atk1.addFrontRect(inf1.radius * 2.4, cast(inf1.props.height, Float) * 2.4, null, null, null);
            case 2:
                atk1.addFrontRect(inf1.radius * 3.5, cast(inf1.props.height, Float) * 3.0, null, null, null);
        }
        atk1.dynOnChargeStart = () -> {
            atk1.playChargeSfx(null, null);
            this.spr.get_anim().play("AtkB", null, null);
            return;
        };
        atk1.dynOnAttackAnim = function(): Void { atk1.playReleaseSfx(null, null); };
        atk1.dynOnChargeComplete = function(): Void { this.resetNextIsTeleport(); };
        atk1.dynOnExecute = (this_) -> {
            var enumIndex2: Int = Type.enumIndex(this.state);
            switch (enumIndex2) {
                case 0:
                case 1:
                    this._level.viewport.shakeS(0.6, 0.9, 0.35);
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("comboMedium"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk1.getCastSpeed());
                case 2:
                    this._level.viewport.shakeS(1.6, 1.9, 0.35);
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("comboBig"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk1.getCastSpeed());
            }
            return;
        };
        atk1.dynOnTouchEntity = (inf) -> {
            var value7: Float;
            tool.atk.AttackUtils.createFromMobAndHit(this, cast(inf1.power, Float) * (this.upgradeMultiplier * 0.7), null, inf);
            if (this.aTarget != null) {
                var aTarget3: Entity = this.aTarget;
                this.aTarget.bump((aTarget3==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget3.cx+aTarget3.xr)*24.0 ? -1:1))*cast(inf1.props.bump,Float)*(this.upgradeMultiplier*0.7),0.0,null);
            }
            return;
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addSurroundingCircle(inf2.radius);
        atk2.canUse = () -> !this.moveBlocked();
        atk2.dynOnChargeStart = function(): Void { atk2.playChargeSfx(null, null); };
        atk2.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16745984); };
        atk2.dynOnChargeComplete = () -> {
            var dir: Int;
            this.resetNextIsTeleport();
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
            var dir = this.tcx > this.cx ? 1 : this.tcx < this.cx ? -1 : this.dir;
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            this.setPosCase(this.tcx, this.tcy, null, null);
            this.interruptRunningEliteSkills();
            atk2.playReleaseSfx(null, null);
            return;
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("groundSpikes");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var atkPos: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var targetPf: Array<Platform> = ([] : Array<Platform>);
        atk3.addSurroundingCircle(inf3.radius * this.upgradeMultiplier);
        atk3.addFrontRect(cast(inf3.props.range, Int), cast(inf3.props.height, Float), cast 3, null, null);
        this.groundSpikeRange = inf3.radius * this.upgradeMultiplier;
        atk3.dynNeedFacing = () -> false;
        atk3.canUseOn = function(e: Entity): Bool {
            var enumIndex: LevelMap;
            var arg0Cx: Int;
            var n2: Int;
            var arg0Yr: Float;
            var groundYr: Float;
            var downcast: Bool;
            var dir2: LevelMap;
            var n3: Int;
            var n4: Int;
            if (!this.cd.fastCheck.exists(471859200) && this.state == en.mob.VacuumState.OofSize && this.countForTeleport > 0) {
                downcast = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                downcast = false;
            }
            var flag: Bool;
            if (downcast && this.get_pf() != null && e.distToGroundCase() < 3.0 && e.get_pf() != null) {
                var arg0Cx2: Float = this.cx;
                var arg0Cy: Float = this.cy;
                var eCx: Float = e.cx;
                var eCy: Float = e.cy;
                return Math.sqrt((arg0Cx2 - eCx) * (arg0Cx2 - eCx) + (arg0Cy - eCy) * (arg0Cy - eCy)) > 3.0;
            } else {
                return false;
            }
        };
        atk3.dynOnChargeStart = () -> {
            atk3.playChargeSfx(null, null);
            this.spr.get_anim().play("AtkSpikes", null, null);
            if(this.aTarget!=null && this.aTarget.get_pf()!=null && this.get_pf()!=null){ var pf=this.get_pf();
                var lMap2: LevelMap = pf.lMap;
                var dir = pf.left - 1;
                var walkY2: Int = pf.walkY;
                var value6:Bool;
                if (!(lMap2.hasColl(dir, walkY2))) {
                    var lMap3: LevelMap = pf.lMap;
                    var n5: Int = pf.left - 1;
                    var n6: Int = pf.walkY + 1;
                    value6 = !(lMap3.hasColl(n5, n6));
                } else {
                    value6 = false;
                }
                var flag2:Bool;
                if (!(value6 && this.cx-4<=this.get_pf().left+this.pfEndMinDist && this.setDirDelayed(-1))) {
                    var right=this.get_pf();
                    var sideOpen=!right.lMap.hasColl(right.left+right.wid-1+1,right.walkY) && !right.lMap.hasColl(right.left+right.wid-1+1,right.walkY+1);
                    var near:Bool;
                    if(sideOpen){var x=this.cx+4; var p=this.get_pf();near=x>=p.left+p.wid-1-this.pfEndMinDist;} else near=false;
                    if(near && this.setDirDelayed(1)) {
                        var cx:Float=this.cx;var cy:Float=this.cy;var cx2:Float=this.aTarget.cx;var cy3:Float=this.aTarget.cy;
                        flag2 = Math.sqrt((cx - cx2) * (cx - cx2) + (cy - cy3) * (cy - cy3)) > 4.5;} else flag2=false;
                }else flag2=true;
                if(flag2){var d=-this.dir;var dir3=(d>=0?1:-1);if(this.onDirChange!=null&&this.dir!=dir3){this.onDirChange(dir3);}@:bypassAccessor this.dir=dir3;}else{
                    var aTarget = this.aTarget;
                    var n7:Int=aTarget==null?this.dir:((this.cx+this.xr)*24.0>(aTarget.cx+aTarget.xr)*24.0?-1:1);
                    var dir4:Int=(n7>=0?1:-1);
                    if (this.onDirChange != null && this.dir != dir4) {
                        this.onDirChange(dir4);
                    }
                    @:bypassAccessor this.dir = dir4;
                }
                atkPos[0]=new tool.CPoint(0,0);
                var pf2: Platform = this.aTarget.get_pf();
                targetPf[0] = pf2;
                var aTargetCx: Int = this.aTarget.cx;
                var cy4: Int = this.aTarget.get_pf().walkY + 1;
                atkPos[0].cx = aTargetCx;
                atkPos[0].cy = cy4;
            }else{targetPf[0]=null;atkPos[0]=null;}
            return;
        };
        atk3.dynOnCharging = (this_) -> {
            var value6: Float;
            var levelMap: LevelMap;
            var cy2: Int;
            var levelMap2: LevelMap;
            var sprFrame: Int = this.spr.frame;
            if (sprFrame == 11) {
                var sprGroupName: String = this.spr.groupName;
                if (sprGroupName == "AtkSpikes") {
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("spike"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk3.getCastSpeed());
                }
            }
            var atkPo: tool.CPoint = atkPos[0];
            if (atkPo != null) {
                if (!this.cd._hasSetF(473956352, 0.04 * this.cd.baseFps, false)) {
                    var _radius: Int = Std.int(cast(inf3.props.width, Float) * (this.upgradeMultiplier * 2.5) / 2.0);
                    for (tcx in atkPos[0].cx - _radius...(atkPos[0].cx + _radius + 1)) {
                        levelMap = (this._level == null ? null : this._level.map);
                        var cy2 = atkPos[0].cy;
                        var flag3: Bool;
                        if (levelMap.hasColl(tcx, cy2)) {
                            levelMap2 = (this._level == null ? null : this._level.map);
                            var n8: Int = atkPos[0].cy - 1;
                            flag3 = !(levelMap2.hasColl(tcx, n8));
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            this._level.fx.mushroomAnnounce(tcx * 24, atkPos[0].cy * 24, this_ * 1.5);
                        }
                    }
                }
            }
            return;
        };
        atk3.dynOnChargeComplete = () -> {
            var value4: Bool;
            var a: tool.atk.AttackData;
            var value2: LevelMap;
            var levelMap3: LevelMap;
            var o1Cx: Int;
            var n9: Int;
            var o1Yr: Float;
            var levelMap4: LevelMap;
            var levelMap5: LevelMap;
            var n10: Int;
            var n11: Int;
            var pf: Platform;
            this.updateNextIsTeleport();
            this._level.viewport.bumpAng(Math.PI / 2.0, 0.6);
            this._level.viewport.shakeS(0.5, 1.5, 0.35);
            var atkPo2: LevelMap;
            var atkPo2: tool.CPoint = atkPos[0];
            if (atkPo2 == null) {
                return;
            }
            pr.Game.ME.curLevel.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_vaccum_ground_release.wav", hxd.res.Sound); }) : hxd.res.Sound), atkPos[0].cx * 24, atkPos[0].cy * 24, null, null, null);
            this.addSpikes(atkPos[0].cx,atkPos[0].cy,cast(inf3.props.width,Float)*(this.upgradeMultiplier*2.5));
            var aTarget: Entity = this.aTarget;
            var area: tool.Area = atk3.getArea(1);
            var flag4: Bool;
            if (aTarget != atk3.owner && aTarget.life > 0 && area != null) {
                if(aTarget.life<=0 || aTarget.destroyed)flag4=false;else {
                    if (aTarget.useRectHitbox) {
                        if (area.isCircle) {
                            var rpHit0Var17: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var17 = area.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = area.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (aTarget.cx + aTarget.xr) * 24.0 - aTarget.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var64 = area.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = area.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (aTarget.cx + aTarget.xr) * 24.0 + aTarget.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var95 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = area.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = area.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - aTarget.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var153 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = area.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = area.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area.y;
                                    }
                                }
                                flag4 = rpHit0Var153 < (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 + aTarget.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag4 = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var215 = area.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = area.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (aTarget.cx + aTarget.xr) * 24.0 - aTarget.radius - area.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var241 = area.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = area.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (aTarget.cx + aTarget.xr) * 24.0 + aTarget.radius + area.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var268 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = area.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = area.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - aTarget.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var323 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = area.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = area.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area.y;
                                    }
                                }
                                flag4 = rpHit0Var323 < (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 + aTarget.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var rpHit0Var16: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var16 = area.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = area.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var396 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = area.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = area.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area.y;
                                }
                            }
                            var rpHit0Var438: Float;
                            rpHit0Var438 = (aTarget.cx + aTarget.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5;
                            flag4 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + aTarget.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + aTarget.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var476 = area.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = area.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((aTarget.cx + aTarget.xr) * 24.0 >= rpHit0Var476 - area.widPx * 0.5 - aTarget.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var506 = area.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = area.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var534 = (aTarget.cx + aTarget.xr) * 24.0 < rpHit0Var506 + area.widPx * 0.5 + aTarget.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var537 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = area.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = area.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var592 = (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 >= rpHit0Var537 - area.heiPx * 0.5 - aTarget.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var595 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = area.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = area.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area.y;
                                    }
                                }
                                flag4 = (aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 < rpHit0Var595 + area.heiPx * 0.5 + aTarget.radius * 0.75;
                            } else {
                                flag4 = false;
                            }
                        }
                    }
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                tool.atk.AttackUtils.hit(a, this.aTarget);
                var aTarget3: Entity = this.aTarget;
                this.aTarget.bump((aTarget3==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget3.cx+aTarget3.xr)*24.0 ? -1:1))*cast(inf3.props.bump,Float),0.0,null);
            }
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var team: tool.Team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o1: Entity = o.next();
                var flag5: Bool = o1._level != null && (o1._level == null ? null : o1._level.map) != null && ((o1._level == null ? null : o1._level.map).hasColl(o1.cx, o1.cy + 1) && o1.yr >= (o1._level == null ? null : o1._level.map).getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr) && o1.dy == 0.0 || !o1.ignoreSlopes && Math.abs(o1.dy) < 0.1 && ({ var slopeMap: LevelMap = (o1._level == null ? null : o1._level.map); var slopeX: Int = o1.cx; var slopeY: Int = o1.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag5) {
                    var o1Cx2: Int = o1.cx;
                    var atkPo3: tool.CPoint = atkPos[0];
                    if (Math.abs(o1Cx2 - atkPo3.cx) < (cast(inf3.props.width, Float) * (this.upgradeMultiplier * 2.5) + 1.0) / 2.0) {
                        var pf = o1.get_pf();
                        var targetPf2: Platform = targetPf[0];
                        if (pf == targetPf2) {
                            a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                            a.addTag(7);
                            a.addTag(14);
                            tool.atk.AttackUtils.hit(a, o1);
                            if (a.isSuccess()) {
                                o1.setAffectS(8,cast(inf3.props.stunTime,Float),true);
                            }
                        }
                    }
                }
            }
            return;
        };
    }

    public function updateNextIsTeleport(): Void {
        this.countForTeleport -= (this.countForTeleport > 0 ? 1 : 0);
        this.nextIsTeleport = this.countForTeleport == 0;
    }

    public function resetNextIsTeleport(newCount: Int = 2): Void {
        this.countForTeleport = newCount;
        this.nextIsTeleport = false;
    }

    public function teleportTo(x: Int, y: Int): Bool {
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (s.isReady() && !super.aiLocked() && !super.isUnconscious()) {
            this.tcx = x;
            this.tcy = y;
            if (this.delayedVolte != null) {
                super.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
        } else {
            this.resetNextIsTeleport();
            return false;
        }
        this.move.stop();
        s.prepare(null);
        return true;
    }

    public function addSpikes(tcx: Int, tcy: Int, width: Float = 1.0): Void {
        var n: Int = Std.int((5 + Std.random(2)) * width);
        var radius: Float = 24.0 * width;
        var spawnRangeRadius: Float = radius / 2.0;
        var spawnRange: Float = radius / n;
        for (i in 0...n) {
            var spawnPosX: Float;
            spawnPosX = tcx * 24 + (-spawnRangeRadius + spawnRange * i);
            var spawnPosY: Int;
            spawnPosY = tcy * 24;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n2: Int;
            n2 = Std.int(spawnPosX / 24.0);
            var flag: Bool = (n2 >= 0 && n2 < levelMap.wid && tcy >= 0 && tcy < levelMap.hei ? levelMap.collisions[n2 + tcy * levelMap.wid] & 1 != 0 : true);
            if (flag && this.fxGoldGorger != null) {
                var fxGoldGorger: SpriteLib;
                fxGoldGorger = this.fxGoldGorger;
                var __dcRandom: ((Int) -> Int) = null;
                var __dcNp: Null<h2d.Object> = null;
                var frame: Int = 0;
                if (frame < 0 || !fxGoldGorger.groups.exists("goldGorgerOrgue") || (fxGoldGorger.groups.get("goldGorgerOrgue") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "goldGorgerOrgue";
                }
                var n3: Null<Int>;
                n3 = (__dcRandom == null ? Std.random : __dcRandom)((fxGoldGorger.groups.get("goldGorgerOrgue") : LibGroup).frames.length);
                var __dcNs: Null<Bool> = null;
                if (n3 == null) {
                    n3 = 0;
                }
                var e: HSprite;
                e = new HSprite(fxGoldGorger, "goldGorgerOrgue", n3);
                if (__dcNp != null) {
                    __dcNp.addChild(e);
                }
                var ePivot: SpritePivot;
                ePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (__dcNs != null) {
                    e.smooth = __dcNs;
                }
                var ePivot2: SpritePivot;
                ePivot2 = e.pivot;
                ePivot2.centerFactorX = 0.5;
                ePivot2.centerFactorY = 0.95;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
                e.x = spawnPosX;
                e.y = spawnPosY;
                var s: Float;
                s = 0.9 + Math.random() * 0.4999999999999999;
                e.scaleX = s;
                e.scaleY = s;
                this.spikes.push({ e: e, s: s, t: cast 0 });
            }
        }
    }

    public function pickUp(value: Int = 1): Void {
        this.moneyValue += value;
        this.haveSeenHero = true;
        this.updateVisual(value);
        if (!this._level.cd.fastCheck.exists(138412032)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(476053504, 0.05 * this.cd.baseFps, false);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_vaccum_absorb.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function upgrade(tier: Int, lifeToAdd: Int = 1, newUpgradeMul: Float = 1.0, instantEvolve: Bool = false): Void {
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(15, 1.0);
        if (!instantEvolve) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(471859200, this.cd.baseFps, false);
        }
        super.lockAiS(1.6);
        super.setAffectS(16, 1.6);
        super.setAffectS(28, 1.2);
        if (super.hasSkillCharging()) {
            super.interruptSkills();
        }
        super.resetQueuedOldSkill();
        if (tier == 0 || tier == 1) {
            this.spr.get_anim().play("Transform", null, null).loop(null);
        }
        this.initSkills();
        this.life += Math.ceil(Const.scaleMobLifeToTier(lifeToAdd + (this.elite ? 420 : 0), this.trueLifeTier));
        super.initLife(this.life, this.maxLife + Math.ceil(Const.scaleMobLifeToTier(lifeToAdd + (this.elite ? 420 : 0), this.trueLifeTier)));
        this.upgradeMultiplier = newUpgradeMul;
        if (this.aTarget != null && !this.elite) {
            super.setNemesisTarget(this.aTarget);
        }
        this.setAffectResistPerState();
        if (instantEvolve) {
            this.endEvolve();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "evolving") {
            this.endEvolve();
        }
    }

    public function endEvolve(): Void {
        if (this.spriteClones != null) {
            for (spr in this.spriteClones) {
                var sprE: HSprite;
                sprE = spr.e;
                if (sprE != null && sprE.parent != null) {
                    sprE.parent.removeChild(sprE);
                }
            }
        }
        this.spriteClones = null;
        this.iceClones = null;
        this.necromancyClones = null;
        this.initGfx();
        this._level.fx.eliteWakeUp((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null);
        this._level.viewport.shakeS(0.3 * this.upgradeMultiplier, 0.3 * this.upgradeMultiplier, 1.0);
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.4 * this.upgradeMultiplier;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(7379394, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this.setAffectResistPerState();
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_vaccum_evolve.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var enumIndex: Int = Type.enumIndex(this.state);
        switch (enumIndex) {
            case 0:
            case 1:
                this.hei = 84.0;
                this.radius = 36.0;
                var light2: tool.EntityLight = this.light;
                light2.invalidateDebug = true;
                light2.l.shader.intensity = 0.4 * light2.globalAlpha;
                light2.intensity = 0.4;
                var light3: tool.EntityLight = this.light;
                light3.invalidateDebug = true;
                light3.l.setColor(16768303);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                super.setAffectS(120, 99999.0, this._infos.props.armor, null);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                this.bumpResistance = cast(this._infos.props.bumpResistance, Float);
                this._level.fx.impact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 35, 16757319, 1.7);
            case 2:
                this.hei = 91.19999999999999;
                this.radius = 39.599999999999994;
                var light4: tool.EntityLight = this.light;
                light4.invalidateDebug = true;
                light4.l.shader.intensity = 2.0 * light4.globalAlpha;
                light4.intensity = 2.0;
                var light5: tool.EntityLight = this.light;
                light5.invalidateDebug = true;
                light5.l.setColor(16711680);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                this.bumpResistance = cast(this._infos.props.bumpResistance, Float) * 2.0;
                this._level.fx.impact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 55, 16757319, 2.0);
        }
    }

    public function setAffectResistPerState(): Void {
        var enumIndex: Int = Type.enumIndex(this.state);
        switch (enumIndex) {
            case 0:
                super.setAffectResist(8, 0.0);
                super.setAffectResist(23, 0.0);
                super.setAffectResist(46, 0.0);
                super.setAffectResist(15, 0.0);
            case 1:
                super.setAffectResist(8, 0.3);
                super.setAffectResist(23, 0.3);
                super.setAffectResist(46, 0.3);
                super.setAffectResist(15, 0.3);
            case 2:
                super.setAffectResist(15, 0.6);
                super.setAffectResist(23, 0.6);
                super.setAffectResist(46, 0.6);
                super.setAffectResist(133, 0.3);
                super.setAffectResist(8, 0.6);
        }
    }

    public function updateVisual(goldPickValue: Int = 1): Void {
        var propsPickUpScale: Null<Float>;
        var propsPickUpScale2: Null<Float>;
        var dyn3: Float;
        var enumIndex: Int = Type.enumIndex(this.state);
        switch (enumIndex) {
            case 0:
                var moneyValue2: Int = this.moneyValue;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var moneyValue: Float = moneyValue2;
                var dyn: Float = cast(this._infos.props.evolveThreshold[0], Float);
                if (dyn < moneyValue) {
                    this.state = en.mob.VacuumState.Medium;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    propsPickUpScale = this._infos.props.pickUpScale;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.upgrade(0, Math.ceil(cast(propsPickUpScale, Float) * cast(this._infos.props.evolveThreshold[0], Float) + 120.0), 1.5);
                }
            case 1:
                var moneyValue3: Int = this.moneyValue;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var moneyValue4: Float = moneyValue3;
                var dyn2: Float = cast(this._infos.props.evolveThreshold[1], Float);
                if (dyn2 < moneyValue4) {
                    this.state = en.mob.VacuumState.OofSize;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    propsPickUpScale2 = this._infos.props.pickUpScale;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    dyn3 = cast(this._infos.props.evolveThreshold[1], Float);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.upgrade(1, Math.ceil(cast(propsPickUpScale2, Float) * (dyn3 - cast(this._infos.props.evolveThreshold[0], Float))), cast 2);
                }
            case 2:
                if (this.life < this.maxLife) {
                    this.life += Math.ceil(Const.scaleMobLifeToTier(goldPickValue, this.trueLifeTier));
                }
        }
    }

    public override function onDie(): Void {
        if (this.moneyValue > 0) {
            var value: Float = 10.0 + this.moneyValue / 25.0;
            var value2: Int = Std.int((value < 10.0 ? 10.0 : (value > 500.0 ? 500.0 : value)));
            var value3: Float = 0.8 + 0.03 * (this.moneyValue / 50.0);
            this.dropStackedGold(this.moneyValue, value2, (value3 < 0.8 ? 0.8 : (value3 > 1.5 ? 1.5 : value3)));
        }
        super.onDie();
    }

    public function drop(amount: Int, speed: Float): Void {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this._level, this.cx, this.cy);
        droppedGold.dy = Math.random() * speed * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * speed * (Std.random(2) * 2 - 1);
    }

    public function dropStackedGold(goldAmount: Int, dropNumber: Int, speed: Float = 0.6): Void {
        var totalDropped: Int = 0;
        var i: Int = 0;
        var n: Int = dropNumber - 1;
        while (i < n) {
            i++;
            var droppedAmount: Int = Math.floor(goldAmount / dropNumber);
            totalDropped += droppedAmount;
            this.drop(droppedAmount, speed);
        }
        if (goldAmount - totalDropped > 0) {
            this.drop(goldAmount - totalDropped, speed);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        if ((this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize) && this.haveSeenHero) {
            return true;
        }
        if (Std.is(e, en.Hero) && super.inDetectArea(e)) {
            this.haveSeenHero = true;
        }
        return super.inDetectArea(e);
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        if (super.get_pf() == null || this.cd.fastCheck.exists(471859200)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
            var cx2: Float = this.cx;
            var cy2: Float = this.cy;
            var aTargetCx: Float = this.aTarget.cx;
            var aTargetCy: Float = this.aTarget.cy;
            var value: Float = Math.sqrt((cx2 - aTargetCx) * (cx2 - aTargetCx) + (cy2 - aTargetCy) * (cy2 - aTargetCy));
            if (inf.radius < value) {
                super.clearNemesisTarget();
                super.setAttackTarget(null);
                return;
            }
                var flag: Bool;
            if (this.state != en.mob.VacuumState.Medium && this.state != en.mob.VacuumState.OofSize || !this.nextIsTeleport) {
                if (this.state == en.mob.VacuumState.OofSize) {
                    var cx3: Float;
                    cx3 = this.cx;
                    var cy: Float = this.cy;
                    var aTargetCx2: Float;
                    aTargetCx2 = this.aTarget.cx;
                    var aTargetCy2: Float;
                    aTargetCy2 = this.aTarget.cy;
                    flag = Math.sqrt((cx3 - aTargetCx2) * (cx3 - aTargetCx2) + (cy - aTargetCy2) * (cy - aTargetCy2)) > this.groundSpikeRange * 1.1;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
            var flag2: Bool;
            if (!flag) {
                if (this.state == en.mob.VacuumState.Medium || (this.state == en.mob.VacuumState.Small && this._level.game.user.br_hasAggressiveMobs())) {
                    if (this.aTarget.get_pf() == super.get_pf()) {
                        var cx4: Float;
                        cx4 = this.cx;
                        var cy: Float = this.cy;
                        var aTargetCx3: Float;
                        aTargetCx3 = this.aTarget.cx;
                        var aTargetCy3: Float;
                        aTargetCy3 = this.aTarget.cy;
                        flag2 = Math.sqrt((cx4 - aTargetCx3) * (cx4 - aTargetCx3) + (cy - aTargetCy3) * (cy - aTargetCy3)) > this.groundSpikeRange / 2.0;
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            var isReady: Bool;
            if (flag2 && super.canTeleportNow()) {
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                isReady = Std.downcast(oldSkill, tool.skill.OldMobSkill).isReady();
            } else {
                isReady = false;
            }
            var canUse: Bool;
            if (isReady) {
                var oldSkill2: OldSkill;
                oldSkill2 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                canUse = Std.downcast(oldSkill2, tool.skill.OldMobSkill).canUse();
            } else {
                canUse = false;
            }
            var flag3: Bool;
            if (canUse) {
                var cx5: Float;
                cx5 = this.cx;
                var cy: Float = this.cy;
                var aTargetCx4: Float;
                aTargetCx4 = this.aTarget.cx;
                var aTargetCy4: Float;
                aTargetCy4 = this.aTarget.cy;
                flag3 = Math.sqrt((cx5 - aTargetCx4) * (cx5 - aTargetCx4) + (cy - aTargetCy4) * (cy - aTargetCy4)) < inf.radius;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                flag4 = aTarget2._level != null && (aTarget2._level == null ? null : aTarget2._level.map) != null && ((aTarget2._level == null ? null : aTarget2._level.map).hasColl(aTarget2.cx, aTarget2.cy + 1) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0 || !aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map); var slopeX: Int = aTarget2.cx; var slopeY: Int = aTarget2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag4 = false;
            }
            if (flag4 && this.aTarget.get_pf() != null) {
                var infRadius: Float;
                infRadius = inf.radius;
                var pts: Array<h2d.col.IPoint>;
                pts = ([] : Array<h2d.col.IPoint>);
                for (item in Bresenham.getDisc(this.cx, this.cy, Std.int(infRadius))) {
                    var levelMap: LevelMap;
                    levelMap = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                    var x2: Int;
                    x2 = item.x;
                    var y2: Int;
                    y2 = item.y;
                    var hasColl: Bool;
                    if (!(levelMap.hasColl(x2, y2))) {
                        var levelMap2: LevelMap;
                        levelMap2 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                        var x3: Int;
                        x3 = item.x;
                        var n: Int;
                        n = item.y + 1;
                        hasColl = levelMap2.hasColl(x3, n);
                    } else {
                        hasColl = false;
                    }
                    var flag5: Bool;
                    if (hasColl) {
                        var levelMap3: LevelMap;
                        levelMap3 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                        var spotK: Int = 17;
                        var n2: Int;
                        n2 = item.x + item.y * levelMap3.wid;
                        var flag6: Bool;
                        if (n2 >= levelMap3.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap3.fastSpots[n2];
                            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag6 = true; } else { flag6 = false; }
                        }
                        flag5 = !flag6;
                    } else {
                        flag5 = false;
                    }
                    var flag7: Bool;
                    if (flag5) {
                        var levelMap4: LevelMap;
                        levelMap4 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                        var flag8: Bool;
                        if (levelMap4.platformGrid[item.x + item.y * levelMap4.wid] != null) {
                            var levelMap5: LevelMap;
                            levelMap5 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                            flag8 = levelMap5.platformGrid[item.x + item.y * levelMap5.wid].wid < 3;
                        } else {
                            flag8 = false;
                        }
                        flag7 = !flag8;
                    } else {
                        flag7 = false;
                    }
                    if (flag7) {
                        pts.push(item);
                    }
                }
                var h: tool.DecisionHelper<h2d.col.IPoint>;
                h = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
                h.score(function(element1) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var value2: Float;
                    value2 = aTarget3.cx + aTarget3.xr;
                    var value3: Float;
                    value3 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                    var value4: Float;
                    value4 = element1.x + 0.5;
                    var value5: Float;
                    value5 = element1.y + 0.5;
                    var value6: Float;
                    value6 = 1.0 - Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5)) / 10.0;
                    return 10.0 * (value6 < 0.0 ? 0.0 : value6);
                });
                h.score(function(element2) {
                    var value7: Float;
                    value7 = element2.x - this.aTarget.cx;
                    return (value7 < 0.0 ? -value7 : value7) == 1.0 && element2.y == this.aTarget.cy ? 8.0 : 0.0;
                });
                h.score(function(element3) {
                    var pf: Platform;
                    pf = this.get_pf();
                    var x4: Int;
                    x4 = element3.x;
                    var elemY = element3.y;
                    return x4 >= pf.left && pf.left + pf.wid - 1 >= x4 && elemY >= pf.walkY && pf.collY >= elemY ? 0.0 : 5.0;
                });
                h.score(function(element4) {
                    var flag9: Bool;
                    if (this.aTarget.get_pf() != null) {
                        var pf2: Platform;
                        pf2 = this.aTarget.get_pf();
                        var x5: Int;
                        x5 = element4.x;
                        var y3: Int;
                        y3 = element4.y;
                        flag9 = x5 >= pf2.left && pf2.left + pf2.wid - 1 >= x5 && y3 >= pf2.walkY && pf2.collY >= y3;
                    } else {
                        flag9 = false;
                    }
                    return flag9 ? 20.0 : 0.0;
                });
                var best: h2d.col.IPoint;
                best = h.getBest();
                if (best != null) {
                    var pf3: Platform;
                    pf3 = super.get_pf();
                    var bestX: Int;
                    bestX = best.x;
                    var bestY = best.y;
                    var flag10: Bool;
                    if (bestX >= pf3.left && pf3.left + pf3.wid - 1 >= bestX && bestY >= pf3.walkY && pf3.collY >= bestY && super.sightCheckCase(best.x, best.y, (null : Null<Int>))) {
                        var cx7: Float;
                        cx7 = this.cx;
                        var cy3: Float;
                        cy3 = this.cy;
                        var aTargetCx5: Float;
                        aTargetCx5 = this.aTarget.cx;
                        var aTargetCy5: Float;
                        aTargetCy5 = this.aTarget.cy;
                        flag10 = Math.sqrt((cx7 - aTargetCx5) * (cx7 - aTargetCx5) + (cy3 - aTargetCy5) * (cy3 - aTargetCy5)) < this.groundSpikeRange * 1.1;
                    } else {
                        flag10 = false;
                    }
                    if (flag10) {
                        this.resetNextIsTeleport(1);
                        this.walkToTarget();
                    } else {
                        this.teleportTo(best.x, best.y);
                    }
                }
            } else {
                this.walkToTarget();
            }
        }
    }

    public function walkToTarget(): Void {
        if (super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var dir: Int = this.dir;
            var dir3: Int = aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1);
            if (dir != dir3) {
                super.lookAtDelayed(this.aTarget);
            } else {
                var aTarget4: Entity = this.aTarget;
                var value: Float;
                if (aTarget4 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget4 == null) {
                        value2 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var value3: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var value4: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget4.cy + aTarget4.yr - ctlHalf * aTarget4.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (value > 2.0) {
                    var aTarget2: Entity = this.aTarget;
                    var move: tool.AutoMove = this.move;
                    move.goto(this.aTarget.cx - (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * 2, super.get_pf().walkY);
                } else {
                    this.move.stop();
                }
            }
        } else {
            if (this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize) {
                var pf3: Platform = super.get_pf();
                var lMap2: LevelMap = pf3.lMap;
                var n: Int = pf3.left - 1;
                var walkY2: Int = pf3.walkY;
                var flag: Bool;
                if (!(lMap2.hasColl(n, walkY2))) {
                    var lMap3: LevelMap = pf3.lMap;
                    var n2: Int = pf3.left - 1;
                    var n3: Int = pf3.walkY + 1;
                    flag = !(lMap3.hasColl(n2, n3));
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var n4: Int = this.cx - 6;
                    var left: Int = super.get_pf().left;
                    flag2 = left + this.pfEndMinDist >= n4 && this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                } else {
                    flag2 = false;
                }
                if (flag2 && super.setDirDelayed(-1)) {
                    this.move.stop();
                } else {
                    var pf4: Platform = super.get_pf();
                    var lMap4: LevelMap = pf4.lMap;
                    var n5: Int = pf4.left + pf4.wid - 1 + 1;
                    var walkY3: Int = pf4.walkY;
                    var flag3: Bool;
                    if (!(lMap4.hasColl(n5, walkY3))) {
                        var lMap5: LevelMap = pf4.lMap;
                        var n6: Int = pf4.left + pf4.wid - 1 + 1;
                        var n7: Int = pf4.walkY + 1;
                        flag3 = !(lMap5.hasColl(n6, n7));
                    } else {
                        flag3 = false;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var n8: Int = this.cx + 6;
                        var pf: Platform = super.get_pf();
                        flag4 = n8 >= pf.left + pf.wid - 1 - this.pfEndMinDist;
                    } else {
                        flag4 = false;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        flag5 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    } else {
                        flag5 = false;
                    }
                    if (flag5 && super.setDirDelayed(1)) {
                        this.move.stop();
                    } else {
                        super.behaviour_platformPatrol();
                    }
                }
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.spikes) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.spikes = null;
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        return super.createBodyPart();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.state == en.mob.VacuumState.Small) {
            var spr: HSprite = this.spr;
            spr.scaleX = this.dir * -1;
        }
        for (e in this.spikes) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                var eE: HSprite;
                eE = e.e;
                eE.scaleX += ((e.s - e.e.scaleX) * 0.15);
                var eE2: HSprite;
                eE2 = e.e;
                eE2.scaleY += ((e.s - e.e.scaleY) * 0.15);
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.scaleX += (e.s * 1.5 - e.e.scaleX) * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.scaleY += (e.s * 1.5 - e.e.scaleY) * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.scaleX += ((0.0 - e.e.scaleX) * 0.25);
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.scaleY += ((0.0 - e.e.scaleY) * 0.25);
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite;
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.spikes.remove(e);
                    }
                }
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx: HSpriteBatch = this.sbFx;
            if (sbFx != null && sbFx.parent != null) {
                sbFx.parent.removeChild(sbFx);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.U28_VacuumCleaner.__eclids;
    }
}
