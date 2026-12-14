// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class Buer extends en.Mob {
    public static var __eclids: Array<Int> = [12297, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Buer);

    public var backFx: HSprite;
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var trailPointId: Int;
    public var touchedByFire: Array<Entity>;
    public var fireBuildUp: haxe.ds.ObjectMap<Dynamic,Int>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.trailPointId = 0;
        super(lvl, x, y, "Buer", dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 30.0;
        this.pfEndMinDist = 2;
        this.frict = 0.85;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Buer {
        var e: en.mob.Buer = new en.mob.Buer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.touchedByFire = ([] : Array<Entity>);
        this.fireBuildUp = new haxe.ds.ObjectMap<Dynamic,Int>();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/buer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/buer0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("Atk", 4, null, function(): Bool {
        if (!this.cd.fastCheck.exists(1700790272)) {
            return this.cd.fastCheck.exists(1702887424);
        }
        return true;
    }, true, null);
        this.spr.get_anim().registerStateAnim("Load", 3, null, () -> this.hasSkillCharging(), true, null);
        this.spr.get_anim().registerStateAnim("Stun", 2, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("Walk", 0, null, null, true, null);
        var fxBuer: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxBuer);
        if (fxBuer != null) {
            this.backFx = new HSprite(fxBuer, "fxBuerIdle", 0, null);
            var backFxPivot: SpritePivot = this.backFx.pivot;
            backFxPivot.centerFactorX = 0.5;
            backFxPivot.centerFactorY = 0.5;
            backFxPivot.usingFactor = true;
            backFxPivot.isUndefined = false;
            this.backFx.alpha = 0.5;
            this._level.scroller.addChildAt(this.backFx, Const.DP_ROOM_BACK_FX);
        }
        this.backFx.get_anim().registerStateAnim("fxBuerAtk", 4, null, function(): Bool {
        if (!this.cd.fastCheck.exists(1700790272)) {
            return this.cd.fastCheck.exists(1702887424);
        }
        return true;
    }, true, null);
        this.backFx.get_anim().registerStateAnim("fxBuerLoad", 3, null, () -> this.hasSkillCharging(), true, null);
        this.backFx.get_anim().registerStateAnim("fxBuerWalk", 1, null, () -> this.isWalking(), true, null);
        this.backFx.get_anim().registerStateAnim("fxBuerIdle", 0, null, () -> this.affects[8].length <= 0, true, null);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.backFx != null) {
            var backFx2: HSprite = this.backFx;
            if (backFx2 != null && backFx2.parent != null) {
                backFx2.parent.removeChild(backFx2);
            }
            this.backFx = null;
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("superRush");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float), 4.0, null, null, null);
        atk.canUse = () -> {
        if (this.get_pf() != null && this.get_mvWalk().curJump == null) {
            return Math.random() < cast(inf.props.chance, Float);
        }
        return false;
    };
        atk.dynOnChargeStart = () -> atk.playChargeSfx(null, null, false, 0.0, null);
        atk.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 16711680);
        atk.dynOnChargeComplete = () -> {
        var cdInst: tool.Cooldown.CdInst;
        atk.playReleaseSfx(null, null, false, 0.0, null);
        this.bump(this.dir * 0.2, -0.1, null);
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = Math.ffloor(cast(inf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1702887424);
        if (get2 == null || var36 >= get2.frames || !false) {
            if (var36 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var36;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1702887424, var36);
                    cd2.fastCheck.set(1702887424, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var propsDuration: Null<Float> = inf.props.duration;
        var var61: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        this.setAffectS(96, cast(propsDuration, Float), var61, null);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("rush");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(cast(inf1.props.distance, Float), 4.0, null, null, null);
        atk1.canUse = () -> this.get_pf() != null && this.aTarget != null && this.aTarget.get_pf() == this.get_pf() && this.get_mvWalk().curJump == null;
        atk1.dynOnChargeStart = () -> atk1.playChargeSfx(null, null, false, 0.0, null);
        atk1.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 16711680);
        atk1.dynOnChargeComplete = () -> {
        var cdInst: tool.Cooldown.CdInst;
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        this.bump(this.dir * 0.2, -0.1, null);
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1700790272);
        if (get2 == null || var36 >= get2.frames || !false) {
            if (var36 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var36;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1700790272, var36);
                    cd2.fastCheck.set(1700790272, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = () -> ([] : Array<Entity>);
        this.teleJump.chooseDestination = this.findJumpDestination;
        this.teleJump.chargeAnimSequence = __anon_27641;
        this.teleJump.onJumpEndCallback = function() {
        this.removeAllAffects(64);
        this.dx = this.dir * this.teleJump.jumpData.jumpSpeed * 2.0;
    };
        this.teleJump.dynOnExecute = function(ratio: Float) {
        var currentSpeed: Float = Math.abs(this.dx);
        this.teleJump.defaultOnExecute(ratio);
        this.teleJump.jumpData.jumpSpeed = currentSpeed * 0.15;
    };
    }

    public override function fixedUpdate(): Void {
        var var7: LevelMap;
        var var43: LevelMap;
        var cx2: Int;
        var var46: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var69: LevelMap;
        var var71: Int;
        var var72: Int;
        var var102: Int;
        var scaleMobValueToTier2: Float;
        this.touchedByFire = ([] : Array<Entity>);
        if (this._level != null) {
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            if (var7 != null) {
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                cx2 = this.cx;
                var46 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var43.wid || var46 < 0 || var46 >= var43.hei || var43.collisions[cx2 + var46 * var43.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var12 = null;
                    } else {
                        var12 = this._level.map;
                    }
                    groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var22 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var69 = null;
                            } else {
                                var69 = this._level.map;
                            }
                            var71 = this.cx;
                            var72 = this.cy;
                            var22 = var71 >= 0 && var71 < var69.wid && var72 >= 0 && var72 < var69.hei && var69.collisions[var71 + var72 * var69.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var69 = null;
                        } else {
                            var69 = this._level.map;
                        }
                        var71 = this.cx;
                        var72 = this.cy;
                        var22 = var71 >= 0 && var71 < var69.wid && var72 >= 0 && var72 < var69.hei && var69.collisions[var71 + var72 * var69.wid] & 512 != 0;
                    } else {
                        var22 = false;
                    }
                }
            } else {
                var22 = false;
            }
        } else {
            var22 = false;
        }
        this.bumpFrict = (var22 ? 0.82 : 0.92);
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.cd.fastCheck.exists(1700790272)) {
            this.rushUpdate(false);
        } else {
            if (this.cd.fastCheck.exists(1702887424)) {
                this.rushUpdate(true);
            }
        }
        var sRushInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("superRush");
        var e: { function hasNext(): Bool; function next(): Entity; } = this.fireBuildUp.keys();
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var102 = -1;
            var var103: Int = -1;
            for (var35 in this.touchedByFire) {
                var103++;
                if (var35 == e1) {
                    var102 = var103;
                    break;
                }
            }
            if (var102 >= 0) {
                var var113: Int = cast(this.fireBuildUp.get(e1), Int) + 1;
                this.fireBuildUp.set(e1, var113);
                var get2: Int = cast(this.fireBuildUp.get(e1), Int);
                if (cast(sRushInf.props.count, Int) < get2) {
                    if (e1.affects[88].length <= 0) {
                        scaleMobValueToTier2 = Const.scaleMobValueToTier(sRushInf.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                        e1.setAffectS(88, 2.0, scaleMobValueToTier2, null);
                    }
                }
            } else {
                this.fireBuildUp.remove(e1);
            }
        }
    }

    public override function postUpdate(): Void {
        var var10: LevelMap;
        var var36: LevelMap;
        var cx2: Int;
        var var39: Int;
        var yr2: Float;
        var var14: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var64: LevelMap;
        var var66: Int;
        var var67: Int;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.cd.fastCheck.exists(1702887424)) {
            this._level.fx.frontShield(this, this.radius, 10522555);
            if (this._level != null) {
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                if (var10 != null) {
                    if (this._level == null) {
                        var36 = null;
                    } else {
                        var36 = this._level.map;
                    }
                    cx2 = this.cx;
                    var39 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var36.wid || var39 < 0 || var39 >= var36.hei || var36.collisions[cx2 + var39 * var36.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var14 = null;
                        } else {
                            var14 = this._level.map;
                        }
                        groundYr = var14.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var23 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var64 = null;
                                } else {
                                    var64 = this._level.map;
                                }
                                var66 = this.cx;
                                var67 = this.cy;
                                var23 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var64 = null;
                            } else {
                                var64 = this._level.map;
                            }
                            var66 = this.cx;
                            var67 = this.cy;
                            var23 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
            if (var23) {
                inf = super.getOldSkillInfos("superRush");
                this._level.fx.buerFireTrail((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast(inf.props.duration2, Float), true);
            }
        }
    }

    public override function spriteUpdate(): Void {
        super.spriteUpdate();
        if (this.backFx == null) {
            return;
        }
        var backFx2: HSprite = this.backFx;
        backFx2.posChanged = true;
        backFx2.x = this.spr.x;
        var backFx3: HSprite = this.backFx;
        backFx3.posChanged = true;
        backFx3.y = this.spr.y;
        var backFx4: HSprite = this.backFx;
        backFx4.posChanged = true;
        backFx4.scaleX = this.spr.scaleX;
        var backFx5: HSprite = this.backFx;
        backFx5.posChanged = true;
        backFx5.scaleY = this.spr.scaleY;
        this.backFx.set_visible(this.spr.visible);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8) {
            if (isActive) {
                this.backFx.get_anim().play("fxBuerStun", null, null);
            } else {
                this.backFx.get_anim().stopWithStateAnims();
            }
        }
    }

    public function rushUpdate(sRush: Bool): Void {
        var var6: Int;
        var aTarget2: Entity;
        var var70: Float;
        var var11: Bool;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var var19: LevelMap;
        var var86: LevelMap;
        var cx2: Int;
        var var90: Int;
        var yr2: Float;
        var var22: LevelMap;
        var groundYr: Float;
        var var29: Bool;
        var var116: LevelMap;
        var var118: Int;
        var var119: Int;
        var var150: Float;
        var var154: Float;
        var var157: Int;
        var pf: Platform;
        var var165: Float;
        var var38: Bool;
        var lMap2: LevelMap;
        var var174: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var196: Int;
        var var199: Int;
        var var216: Bool;
        var lMap4: LevelMap;
        var var224: Int;
        var walkY3: Int;
        var lMap5: LevelMap;
        var var250: Int;
        var var253: Int;
        var cd2: tool.Cooldown;
        var var274: Float;
        var var41: Bool;
        var var282: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var309: tool.Team;
        var e1: Entity;
        var var315: Float;
        var var321: Float;
        var var331: Float;
        var var337: Float;
        var var345: Float;
        var var356: Bool;
        var a: tool.atk.AttackData;
        var var377: Int;
        if (!super.moveBlocked() && !super.isUnconscious() && this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget3 == null) {
                var6 = this.dir;
            } else {
                var6 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (dir2 != var6) {
                aTarget2 = this.aTarget;
                var70 = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
                var11 = (var70 < 0.0 ? -var70 : var70) > 20.0;
            } else {
                var11 = false;
            }
        } else {
            var11 = true;
        }
        if (var11) {
            if (this.cd.fastCheck.exists(1700790272)) {
                this.stopRush(false, null);
            } else {
                if (this.cd.fastCheck.exists(1702887424)) {
                    this.stopSRush(false, null);
                }
            }
            return;
        }
        if (sRush) {
            inf = super.getOldSkillInfos("superRush");
        } else {
            inf = super.getOldSkillInfos("rush");
        }
        if (this._level != null) {
            if (this._level == null) {
                var19 = null;
            } else {
                var19 = this._level.map;
            }
            if (var19 != null) {
                if (this._level == null) {
                    var86 = null;
                } else {
                    var86 = this._level.map;
                }
                cx2 = this.cx;
                var90 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var86.wid || var90 < 0 || var90 >= var86.hei || var86.collisions[cx2 + var90 * var86.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var22 = null;
                    } else {
                        var22 = this._level.map;
                    }
                    groundYr = var22.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var29 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var116 = null;
                            } else {
                                var116 = this._level.map;
                            }
                            var118 = this.cx;
                            var119 = this.cy;
                            var29 = var118 >= 0 && var118 < var116.wid && var119 >= 0 && var119 < var116.hei && var116.collisions[var118 + var119 * var116.wid] & 512 != 0;
                        } else {
                            var29 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var116 = null;
                        } else {
                            var116 = this._level.map;
                        }
                        var118 = this.cx;
                        var119 = this.cy;
                        var29 = var118 >= 0 && var118 < var116.wid && var119 >= 0 && var119 < var116.hei && var116.collisions[var118 + var119 * var116.wid] & 512 != 0;
                    } else {
                        var29 = false;
                    }
                }
            } else {
                var29 = false;
            }
        } else {
            var29 = false;
        }
        if ((var29 || this.cd.fastCheck.exists(39845888)) && !this.cd.fastCheck.exists(73400320)) {
            this.dx += this.dir * cast(inf.props.speed, Float);
        }
        if (super.get_pf() != null) {
            var dir3: Int = this.dir;
            if (super.get_pf() == null) {
                var150 = 0.0;
            } else {
                var154 = this.cx + this.xr;
                if (dir3 == -1) {
                    var157 = super.get_pf().left;
                } else {
                    pf = super.get_pf();
                    var157 = pf.left + pf.wid - 1 + 1;
                }
                var165 = var154 - var157;
                var150 = (var165 < 0.0 ? -var165 : var165);
            }
            var38 = var150 <= 1.5;
        } else {
            var38 = false;
        }
        if (var38) {
            var pf2: Platform = super.get_pf();
            if (this.dir == -1) {
                lMap2 = pf2.lMap;
                var174 = pf2.left - 1;
                walkY2 = pf2.walkY;
                if (!(var174 < 0 || var174 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var174 + walkY2 * lMap2.wid] & 1 != 0)) {
                    lMap3 = pf2.lMap;
                    var196 = pf2.left - 1;
                    var199 = pf2.walkY + 1;
                    var216 = !(var196 < 0 || var196 >= lMap3.wid || var199 < 0 || var199 >= lMap3.hei || lMap3.collisions[var196 + var199 * lMap3.wid] & 1 != 0);
                } else {
                    var216 = false;
                }
            } else {
                lMap4 = pf2.lMap;
                var224 = pf2.left + pf2.wid - 1 + 1;
                walkY3 = pf2.walkY;
                if (!(var224 < 0 || var224 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var224 + walkY3 * lMap4.wid] & 1 != 0)) {
                    lMap5 = pf2.lMap;
                    var250 = pf2.left + pf2.wid - 1 + 1;
                    var253 = pf2.walkY + 1;
                    var216 = !(var250 < 0 || var250 >= lMap5.wid || var253 < 0 || var253 >= lMap5.hei || lMap5.collisions[var250 + var253 * lMap5.wid] & 1 != 0);
                } else {
                    var216 = false;
                }
            }
        } else {
            var216 = false;
        }
        if (var216) {
            if (sRush) {
                cd2 = this.cd;
                var274 = 0.5 * this.cd.baseFps;
                if (cd2.fastCheck.exists(1704984576)) {
                    var41 = true;
                } else {
                    var282 = Math.ffloor(var274 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1704984576);
                    if (get2 == null || var282 >= get2.frames || !false) {
                        if (var282 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var282;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1704984576, var282);
                                cd2.fastCheck.set(1704984576, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var41 = false;
                }
                if (!var41) {
                    this.teleJump.prepare(null);
                }
            } else {
                this.stopRush(true, null);
            }
        }
        if (this.affects[23].length <= 0) {
            if (this._team == null) {
                e = null;
            } else {
                var309 = this._team;
                e = var309.opponentsIterator.reset(var309);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.canBeHitBy(this)) {
                    if (e1 == null) {
                        var315 = 99999.0;
                    } else {
                        var321 = (this.cx + this.xr) * 24.0;
                        var331 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var337 = (e1.cx + e1.xr) * 24.0;
                        var345 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        var315 = Math.sqrt((var321 - var337) * (var321 - var337) + (var331 - var345) * (var331 - var345));
                    }
                    var356 = var315 <= this.radius + e1.radius;
                } else {
                    var356 = false;
                }
                if (var356 && !this.cd.fastCheck.exists(1707081728 | (e1.__uid & 2097151))) {
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        if (e1 == null) {
                            var377 = this.dir;
                        } else {
                            var377 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        e1.bump(var377 * cast(inf.props.bump, Float), 0.0, null);
                    }
                    if (a.hitResult != HitResult.Miss && !Std.is(e1, en.PerfectDodgeCollision)) {
                        if (sRush) {
                            this.stopSRush(true, -this.dir);
                        } else {
                            this.stopRush(true, -this.dir);
                        }
                        break;
                    }
                }
            }
        }
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked() && !this.cd.fastCheck.exists(1700790272) && !this.cd.fastCheck.exists(1702887424)) {
            return this.cd.fastCheck.exists(73400320);
        }
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "rushing":
                this.stopRush(true, null);
            case "sRushing":
                this.stopSRush(true, null);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.fastCheck.exists(1700790272)) {
            this.stopRush(true, -this.dir);
        } else {
            if (this.cd.fastCheck.exists(1702887424)) {
                this.stopSRush(true, -this.dir);
            }
        }
    }

    public function stopRush(turnBack: Bool, bumpDir: Null<Int> = 0): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1700790272);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("rush");
        if (bumpDir != 0) {
            this._level.viewport.shakeS(0.8, 0.4, 0.5);
            super.bump(cast(bumpDir, Int) * 0.3, -0.25, null);
        }
        super.lockAiS(inf.lockAiAfter);
        super.setAffectS(63, 2.0, 0.0, null);
        if (turnBack) {
            var var41: Int = (this.dir * -1 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var41) {
                this.onDirChange(var41);
            }
            this.dir = var41;
        }
        this.trailPointId = 0;
    }

    public function stopSRush(turnBack: Bool, bumpDir: Null<Int> = 0): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1702887424);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("superRush");
        if (bumpDir != 0) {
            this._level.viewport.shakeS(0.9, 0.6, 0.5);
            super.bump(cast(bumpDir, Int) * 0.9, -1.0, null);
        }
        super.lockAiS(inf.lockAiAfter);
        super.setAffectS(63, 3.0, 0.0, null);
        if (turnBack) {
            var var44: Int = (this.dir * -1 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var44) {
                this.onDirChange(var44);
            }
            this.dir = var44;
        }
        if (this.affects[96].length > 0) {
            super.removeAffects(super.getAffect(96, null));
        }
    }

    public function findJumpDestination(): { var x: Int; var y: Int; } {
        var var20: LevelMap;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleportJump");
        var startCx: Int = Std.int(this.cx + this.dir * cast(inf.props.x, Float));
        var endCx: Int = Std.int(this.cx + this.dir * cast(inf.props.distance, Float));
        var startCy: Int = Std.int(this.cy - (cast(inf.props.max, Int) : Int));
        var endCy: Int = Std.int(this.cy + cast(inf.props.y, Float));
        var curCx: Int = startCx;
        var curCy: Int = startCy;
        while (true) {
            var var46: Float = curCx - startCx;
            if (!(Math.abs(var46) < Math.abs(endCx - startCx))) {
                break;
            }
            while (curCy < endCy) {
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                if (var20.platformGrid[curCx + curCy * var20.wid] != null) {
                    return { x: curCx, y: curCy };
                }
                curCy++;
            }
            curCy = startCy;
            curCx += this.dir;
        }
        return null;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Buer.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Buer.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Buer.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.trailPointId = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }

    public static function __anon_27641(): Void {
    }
}
