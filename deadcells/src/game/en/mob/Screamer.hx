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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Screamer);

    public var birds: Array<en.mob.Fly>;
    public var tcx: Null<Int>;
    public var tcy: Null<Int>;
    public var tpCounter: Int;
    public var chargescreamS: Float;
    public var isAwake: Bool;
    public var pointer: Pointer;
    public var visitedPoint: Array<{ var cx: Int; var cy: Int; var radius: Float; }>;
    public var us: en.inter.UpgradeShrine;
    public var swords: Array<en.mob.ScreamerSword>;
    public var dbgs: Array<h2d.Object<Dynamic>>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.dbgs = ([] : Array<h2d.Object<Dynamic>>);
        this.visitedPoint = ([] : Array<{ var cx: Int; var cy: Int; var radius: Float; }>);
        super(lvl, x, y, "Screamer", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.birds = ([] : Array<en.mob.Fly>);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("scream");
        this.chargescreamS = inf.charge;
        this.isAwake = false;
        this.tpCounter = 0;
        this.swords = ([] : Array<en.mob.ScreamerSword>);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Screamer {
        var e: en.mob.Screamer = new en.mob.Screamer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function addToLoot(lt: LootType, flawless: Bool = false): Void {
        var upgradeShrine: en.inter.UpgradeShrine;
        super.addToLoot(lt);
        if (this._level.map.id == "Castle" && Type.enumIndex(lt) == 5) {
            var ii: tool.InventItem = (Type.enumParameters(lt)[0] : tool.InventItem);
            if (ii.hasTag("TierUpgrade")) {
                upgradeShrine = new en.inter.UpgradeShrine(this._level, this.cx, this.cy, ii);
                upgradeShrine.init();
                this.us = upgradeShrine;
                this.us.breakIt();
                return;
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
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    }, true, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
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
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.7;
        super.colorize(16711680, null);
        en.mob.CastleFly.preloadGfx();
    }

    public override function init(): Void {
        super.init();
        super.setAffectS(66, 99999.0, 0.0, null);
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
        var left: Array<Int> = [0];
        var right: Array<Int> = [0];
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("popSword");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.dynOnChargeStart = () -> {
        var var23: LevelMap;
        var var52: Int;
        var cy2: Int;
        var var29: LevelMap;
        var var77: Int;
        var var81: Int;
        var var31: Bool;
        var var96: Array<Int>;
        var var110: LevelMap;
        var var117: Int;
        var cy3: Int;
        var var139: LevelMap;
        var var146: Int;
        var var150: Int;
        var var167: Bool;
        var var168: Array<Int>;
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        var var14: Array<Int> = right;
        var cx2: Int = this.cx;
        var14[0] = cx2;
        var var41: Array<Int> = left;
        var41[0] = cx2;
        var radius2: Int = Std.int(inf.radius);
        for (i in 0...radius2) {
            if (this._level == null) {
                var23 = null;
            } else {
                var23 = this._level.map;
            }
            var52 = this.cx - (i + 1);
            cy2 = this.cy;
            if (!(var52 < 0 || var52 >= var23.wid || cy2 < 0 || cy2 >= var23.hei || var23.collisions[var52 + cy2 * var23.wid] & 1 != 0)) {
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                var77 = this.cx - (i + 1);
                var81 = this.cy + 1;
                var31 = var77 < 0 || var77 >= var29.wid || var81 < 0 || var81 >= var29.hei || var29.collisions[var77 + var81 * var29.wid] & 1 != 0;
            } else {
                var31 = false;
            }
            if (var31) {
                var96 = left;
                var96[0]--;
            }
        }
        var radius3: Int = Std.int(inf.radius);
        for (i in 0...radius3) {
            if (this._level == null) {
                var110 = null;
            } else {
                var110 = this._level.map;
            }
            var117 = this.cx + i + 1;
            cy3 = this.cy;
            if (!(var117 < 0 || var117 >= var110.wid || cy3 < 0 || cy3 >= var110.hei || var110.collisions[var117 + cy3 * var110.wid] & 1 != 0)) {
                if (this._level == null) {
                    var139 = null;
                } else {
                    var139 = this._level.map;
                }
                var146 = this.cx + i + 1;
                var150 = this.cy + 1;
                var167 = var146 < 0 || var146 >= var139.wid || var150 < 0 || var150 >= var139.hei || var139.collisions[var146 + var150 * var139.wid] & 1 != 0;
            } else {
                var167 = false;
            }
            if (var167) {
                var168 = right;
                var168[0]++;
            }
        }
        return;
    };
        atk.dynOnCharging = (__anon_28635).bind(__ClosureCtx_13957.Ctx(left, right, this), _);
        atk.dynOnAttackAnim = (__anon_28636).bind(__ClosureCtx_13959.Ctx(atk, this));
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
            if (!(var37 < 0 || var37 >= var12.wid || cy2 < 0 || cy2 >= var12.hei || var12.collisions[var37 + cy2 * var12.wid] & 1 != 0)) {
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                var60 = this.cx + i + 1;
                var64 = this.cy + 1;
                var79 = !(var60 < 0 || var60 >= var19.wid || var64 < 0 || var64 >= var19.hei || var19.collisions[var60 + var64 * var19.wid] & 1 != 0);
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
            if (!(var90 < 0 || var90 >= var83.wid || cy3 < 0 || cy3 >= var83.hei || var83.collisions[var90 + cy3 * var83.wid] & 1 != 0)) {
                if (this._level == null) {
                    var25 = null;
                } else {
                    var25 = this._level.map;
                }
                var118 = this.cx - (i + 1);
                var122 = this.cy + 1;
                var137 = !(var118 < 0 || var118 >= var25.wid || var122 < 0 || var122 >= var25.hei || var25.collisions[var118 + var122 * var25.wid] & 1 != 0);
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
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shove");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk2.addFrontCircle(inf1.radius, false, null);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk2.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk2.dynOnChargeComplete = () -> this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk2.getCastSpeed(), null);
        atk2.dynOnTouchEntity = (inf) -> {
        var var12: Int;
        var var22: Float;
        var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (ad.isSuccess()) {
            var propsBump: Float = cast(inf1.props.bump, Float);
            if (inf == null) {
                var12 = this.dir;
            } else {
                var22 = this.cx + this.xr;
                var12 = ((inf.cx + inf.xr) * 24.0 < var22 * 24.0 ? -1 : 1);
            }
            inf.bump(propsBump * var12, 0.0, null);
        }
        return;
    };
        atk2.canUse = () -> this.isAwake;
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("scream");
        var atk1: OldSkill = super.createOldSkill("scream", null);
        atk1.setTimers(this.chargescreamS, inf2.coolDown, inf2.lockAiAfter);
        atk1.dynOnChargeStart = __anon_28644;
        atk1.dynOnAttackAnim = __anon_28645;
        atk1.dynOnCharging = function(r: Float) {
        this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0 * (1.0 - r), r, null);
        this._level.fx.chargeCaster(this, r, 16762368);
    };
        atk1.dynOnChargeComplete = function() {
        var cdInst: tool.Cooldown.CdInst;
        var lifeRatio: Float = this.getLifeRatio();
        this.setElite(false);
        this.eliteWakeUp(null);
        this.eliteAnger();
        this.initLife(this.maxLife * lifeRatio, this.maxLife);
        this.lockAiS(2.0);
        var arg0Cd: tool.Cooldown = this.cd;
        var var55: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(654311424);
        if (get2 == null || var55 >= get2.frames || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(654311424, var55);
                    arg0Cd.fastCheck.set(654311424, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.behemothScream(this.get_headX(), this.get_headY(), this.dir);
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_behemoth_shout.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk11: OldSkill = super.createOldSkill("teleport", null);
        atk11.setTimers(inf3.charge, inf3.coolDown, inf3.lockAiAfter);
        atk11.dynOnChargeStart = () -> atk11.playChargeSfx(null, null, false, 0.0, null);
        atk11.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 16745984);
        atk11.dynOnChargeComplete = () -> {
        var var67: Int;
        var cdInst: tool.Cooldown.CdInst;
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
        this.dir = var75;
        this.setPosCase(cast(this.tcx, Int), cast(this.tcy, Int), null, null);
        atk11.playReleaseSfx(null, null, false, 0.0, null);
        this.tcx = this.tcy = null;
        var var94: en.mob.Screamer = this;
        var94.tpCounter--;
        var tpCounter2: Int = this.tpCounter;
        if (tpCounter2 == 0) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var var113: Float = Math.ffloor((10.0 + Math.random() * 5.0) * cd3.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(656408576);
            if (get2 == null || var113 >= get2.frames || !false) {
                if (var113 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var113;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(656408576, var113);
                        cd2.fastCheck.set(656408576, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.getOldSkill("scream").prepare(null);
        }
        return;
    };
    }

    public function getDisabledSword(): en.mob.ScreamerSword {
        var s: en.mob.ScreamerSword;
        var s: en.mob.ScreamerSword = null;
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
        var aTarget3: Entity;
        var var44: Float;
        var var57: Float;
        var var61: Float;
        var var21: Bool;
        if (!super.hasSkillCharging() && this.isAwake && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var32 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var32 = false;
        }
        if (var32) {
            if (!this.elite) {
                if (this.tpCounter == 0 && !this.cd.fastCheck.exists(656408576)) {
                    aTarget3 = this.aTarget;
                    var44 = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
                    var57 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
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
        var item2: h2d.col.IPoint;
        var var22: LevelMap;
        var x2: Int;
        var y2: Int;
        var var26: LevelMap;
        var x3: Int;
        var var83: Int;
        var var98: Bool;
        var var100: LevelMap;
        var var107: Int;
        var var110: Bool;
        var var34: SpotFlags;
        var var116: Int;
        var var121: Bool;
        var item3: h2d.col.IPoint;
        var var147: LevelMap;
        var var159: LevelMap;
        var var173: Bool;
        var item4: h2d.col.IPoint;
        var var197: LevelMap;
        var roomAt: Room;
        var var206: Bool;
        var var234: Bool;
        var item5: h2d.col.IPoint;
        var var258: LevelMap;
        var var262: tool.DecisionHelper.DecisionElement;
        var hElementsCount6: Int;
        var item6: h2d.col.IPoint;
        var x4: Float;
        var y3: Float;
        var vpCx: Float;
        var vpCy: Float;
        var var305: tool.DecisionHelper.DecisionElement;
        var var327: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item7: h2d.col.IPoint;
        var var338: LevelMap;
        var roomAt2: Room;
        var item8: h2d.col.IPoint;
        var var368: Float;
        var var376: Float;
        var var380: Float;
        var var384: Float;
        var var387: tool.DecisionHelper.DecisionElement;
        var item9: h2d.col.IPoint;
        var aTarget2: Entity;
        var var420: Float;
        var var428: Float;
        var var432: Float;
        var var436: Float;
        var var439: tool.DecisionHelper.DecisionElement;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var path: tool.Path = new tool.Path();
        var pts: Array<h2d.col.IPoint> = Bresenham.getDisc(this.cx, this.cy, Std.int(inf.radius));
        var radiusCheck: Float = inf.radius;
        var h: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var hElementsCount: Int = h.elementsCount;
        for (var57 in 0...hElementsCount) {
            if (!h.all[var57].out) {
                item2 = h.all[var57].item;
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                x2 = item2.x;
                y2 = item2.y;
                if (!(x2 < 0 || x2 >= var22.wid || y2 < 0 || y2 >= var22.hei || var22.collisions[x2 + y2 * var22.wid] & 1 != 0)) {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    x3 = item2.x;
                    var83 = item2.y + 1;
                    var98 = !(x3 < 0 || x3 >= var26.wid || var83 < 0 || var83 >= var26.hei || var26.collisions[x3 + var83 * var26.wid] & 1 != 0);
                } else {
                    var98 = true;
                }
                if (!var98) {
                    if (this._level == null) {
                        var100 = null;
                    } else {
                        var100 = this._level.map;
                    }
                    var107 = item2.x + item2.y * var100.wid;
                    if (var107 >= var100.fastSpots.length) {
                        var110 = false;
                    } else {
                        var34 = var100.fastSpots[var107];
                        if (var34 != null) {
                            if (31 < 17) {
                                var116 = var34.high;
                            } else {
                                var116 = var34.low;
                            }
                            var121 = var116 & 1 << 17 != 0;
                        } else {
                            var121 = false;
                        }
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
        var hElementsCount2: Int = h.elementsCount;
        for (var132 in 0...hElementsCount2) {
            if (!h.all[var132].out) {
                item3 = h.all[var132].item;
                if (this._level == null) {
                    var147 = null;
                } else {
                    var147 = this._level.map;
                }
                if (var147.platformGrid[item3.x + item3.y * var147.wid] != null) {
                    if (this._level == null) {
                        var159 = null;
                    } else {
                        var159 = this._level.map;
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
        var hElementsCount3: Int = h.elementsCount;
        for (var182 in 0...hElementsCount3) {
            if (!h.all[var182].out) {
                item4 = h.all[var182].item;
                if (this._level == null) {
                    var197 = null;
                } else {
                    var197 = this._level.map;
                }
                roomAt = var197.getRoomAt(item4.x, item4.y);
                var206 = roomAt != null && (roomAt.rType == "Trap_1" || roomAt.rType == "Trap_2" || roomAt.rType == "Trap_3");
            } else {
                var206 = false;
            }
            if (var206) {
                h.all[var182].out = true;
            }
        }
        var hElementsCount4: Int = h.elementsCount;
        for (var215 in 0...hElementsCount4) {
            if (!h.all[var215].out) {
                h.all[var215].item;
                path.length = path.offset = 0;
                var234 = path.length == 0 || path.length >= 10;
            } else {
                var234 = false;
            }
            if (var234) {
                h.all[var215].out = true;
            }
        }
        var hElementsCount5: Int = h.elementsCount;
        for (var243 in 0...hElementsCount5) {
            if (!h.all[var243].out) {
                item5 = h.all[var243].item;
                if (this._level == null) {
                    var258 = null;
                } else {
                    var258 = this._level.map;
                }
                var262 = h.all[var243];
                var262.score += (var258.platformGrid[item5.x + item5.y * var258.wid] != this.aTarget.get_pf() ? 10.0 : 0.0);
            }
        }
        for (vp in this.visitedPoint) {
            hElementsCount6 = h.elementsCount;
            for (var284 in 0...hElementsCount6) {
                if (!h.all[var284].out) {
                    item6 = h.all[var284].item;
                    x4 = item6.x;
                    y3 = item6.y;
                    vpCx = vp.cx;
                    vpCy = vp.cy;
                    var305 = h.all[var284];
                    var305.score += ((x4 - vpCx) * (x4 - vpCx) + (y3 - vpCy) * (y3 - vpCy) < radiusCheck * radiusCheck ? -15 : 0);
                }
            }
        }
        var hElementsCount7: Int = h.elementsCount;
        for (var318 in 0...hElementsCount7) {
            if (!h.all[var318].out) {
                var327 = h.all[var318];
                score2 = var327.score;
                item7 = h.all[var318].item;
                if (this._level == null) {
                    var338 = null;
                } else {
                    var338 = this._level.map;
                }
                roomAt2 = var338.getRoomAt(item7.x, item7.y);
                var327.score = score2 + (roomAt2 != null && roomAt2.rType != "Combat" && roomAt2.rType != "Corridor" ? -100.0 : 0.0);
            }
        }
        var hElementsCount8: Int = h.elementsCount;
        for (var351 in 0...hElementsCount8) {
            if (!h.all[var351].out) {
                item8 = h.all[var351].item;
                var368 = this.cx + this.xr;
                var376 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var380 = item8.x + 0.5;
                var384 = item8.y + 0.5;
                var387 = h.all[var351];
                var387.score += Math.sqrt((var368 - var380) * (var368 - var380) + (var376 - var384) * (var376 - var384));
            }
        }
        var hElementsCount9: Int = h.elementsCount;
        for (var402 in 0...hElementsCount9) {
            if (!h.all[var402].out) {
                item9 = h.all[var402].item;
                aTarget2 = this.aTarget;
                var420 = aTarget2.cx + aTarget2.xr;
                var428 = aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei;
                var432 = item9.x + 0.5;
                var436 = item9.y + 0.5;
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
        var cdInst: tool.Cooldown.CdInst;
        super.onDamage(ad);
        if (!this.isAwake && ad.finalDmg > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var37: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(656408576);
            if (get2 == null || var37 >= get2.frames || !false) {
                if (var37 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var37;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(656408576, var37);
                        cd2.fastCheck.set(656408576, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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

    public override function getCLID(): Int {
        return en.mob.Screamer.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out10: haxe.io.BytesBuffer;
        var out13: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out14: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out15: haxe.io.BytesBuffer;
        var out22: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var out23: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out24: haxe.io.BytesBuffer;
        var out25: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var var287: Int;
        var out26: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out27: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out28: haxe.io.BytesBuffer;
        var cx2: Int;
        var out29: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var out30: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out31: haxe.io.BytesBuffer;
        var cy2: Int;
        var out32: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out33: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out34: haxe.io.BytesBuffer;
        var radius2: Float;
        var out35: haxe.io.BytesBuffer;
        var bytesAlignBuffer2: hl.Bytes;
        var out37: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var out38: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var out39: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var birds2: Array<en.mob.Fly> = cast this.birds;
        if (birds2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var31: Int = birds2.length + 1;
            if (var31 >= 0 && var31 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var31;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var31);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in birds2) {
                __ctx.addKnownRef(var11);
            }
        }
        if (this.tcx == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 1;
            var tcx2: Int = cast(this.tcx, Int);
            if (tcx2 >= 0 && tcx2 < 128) {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = tcx2;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b8 = (@:privateAccess out9.b);
                pos8 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos8 + 1;
                b8[pos8] = 128;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), tcx2);
                @:privateAccess out10.pos += 4;
            }
        }
        if (this.tcy == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out12.b);
            var pos10: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos10 + 1;
            b10[pos10] = 1;
            var tcy2: Int = cast(this.tcy, Int);
            if (tcy2 >= 0 && tcy2 < 128) {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b11 = (@:privateAccess out13.b);
                pos11 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos11 + 1;
                b11[pos11] = tcy2;
            } else {
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b12 = (@:privateAccess out14.b);
                pos12 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos12 + 1;
                b12[pos12] = 128;
                out15 = __ctx.out;
                if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                    (@:privateAccess out15.__expand(0));
                }
                (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), tcy2);
                @:privateAccess out15.pos += 4;
            }
        }
        var tpCounter2: Int = this.tpCounter;
        if (tpCounter2 >= 0 && tpCounter2 < 128) {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out16.b);
            var pos13: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos13 + 1;
            b13[pos13] = tpCounter2;
        } else {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out17.b);
            var pos14: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos14 + 1;
            b14[pos14] = 128;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), tpCounter2);
            @:privateAccess out18.pos += 4;
        }
        var chargescreamS2: Float = this.chargescreamS;
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
            (@:privateAccess out19.__expand(0));
        }
        if ((@:privateAccess out19.pos) & 3 == 0) {
            (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), chargescreamS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, chargescreamS2);
            ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out19.pos += 4;
        var var219: Int = (this.isAwake ? 1 : 0);
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
            (@:privateAccess out20.__expand(0));
        }
        var b15: hl.Bytes = (@:privateAccess out20.b);
        var pos15: Int = (@:privateAccess out20.pos);
        @:privateAccess out20.pos = pos15 + 1;
        b15[pos15] = var219;
        var visitedPoint2: Array<{ var cx: Int; var cy: Int; var radius: Float; }> = cast this.visitedPoint;
        if (visitedPoint2 == null) {
            var out21: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                (@:privateAccess out21.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out21.b);
            var pos16: Int = (@:privateAccess out21.pos);
            @:privateAccess out21.pos = pos16 + 1;
            b16[pos16] = 0;
        } else {
            var var240: Int = visitedPoint2.length + 1;
            if (var240 >= 0 && var240 < 128) {
                out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                b17 = (@:privateAccess out22.b);
                pos17 = (@:privateAccess out22.pos);
                @:privateAccess out22.pos = pos17 + 1;
                b17[pos17] = var240;
            } else {
                out23 = __ctx.out;
                if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                    (@:privateAccess out23.__expand(0));
                }
                b18 = (@:privateAccess out23.b);
                pos18 = (@:privateAccess out23.pos);
                @:privateAccess out23.pos = pos18 + 1;
                b18[pos18] = 128;
                out24 = __ctx.out;
                if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                    (@:privateAccess out24.__expand(0));
                }
                (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), var240);
                @:privateAccess out24.pos += 4;
            }
            for (var20 in visitedPoint2) {
                if (var20 == null) {
                    out25 = __ctx.out;
                    if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                        (@:privateAccess out25.__expand(0));
                    }
                    b19 = (@:privateAccess out25.b);
                    pos19 = (@:privateAccess out25.pos);
                    @:privateAccess out25.pos = pos19 + 1;
                    b19[pos19] = 0;
                } else {
                    var287 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        b20 = (@:privateAccess out26.b);
                        pos20 = (@:privateAccess out26.pos);
                        @:privateAccess out26.pos = pos20 + 1;
                        b20[pos20] = var287;
                    } else {
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        b21 = (@:privateAccess out27.b);
                        pos21 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos = pos21 + 1;
                        b21[pos21] = 128;
                        out28 = __ctx.out;
                        if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
                            (@:privateAccess out28.__expand(0));
                        }
                        (@:privateAccess out28.b).setI32((@:privateAccess out28.pos), var287);
                        @:privateAccess out28.pos += 4;
                    }
                    cx2 = var20.cx;
                    if (cx2 >= 0 && cx2 < 128) {
                        out29 = __ctx.out;
                        if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                            (@:privateAccess out29.__expand(0));
                        }
                        b22 = (@:privateAccess out29.b);
                        pos22 = (@:privateAccess out29.pos);
                        @:privateAccess out29.pos = pos22 + 1;
                        b22[pos22] = cx2;
                    } else {
                        out30 = __ctx.out;
                        if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                            (@:privateAccess out30.__expand(0));
                        }
                        b23 = (@:privateAccess out30.b);
                        pos23 = (@:privateAccess out30.pos);
                        @:privateAccess out30.pos = pos23 + 1;
                        b23[pos23] = 128;
                        out31 = __ctx.out;
                        if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                            (@:privateAccess out31.__expand(0));
                        }
                        (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), cx2);
                        @:privateAccess out31.pos += 4;
                    }
                    cy2 = var20.cy;
                    if (cy2 >= 0 && cy2 < 128) {
                        out32 = __ctx.out;
                        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                            (@:privateAccess out32.__expand(0));
                        }
                        b24 = (@:privateAccess out32.b);
                        pos24 = (@:privateAccess out32.pos);
                        @:privateAccess out32.pos = pos24 + 1;
                        b24[pos24] = cy2;
                    } else {
                        out33 = __ctx.out;
                        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                            (@:privateAccess out33.__expand(0));
                        }
                        b25 = (@:privateAccess out33.b);
                        pos25 = (@:privateAccess out33.pos);
                        @:privateAccess out33.pos = pos25 + 1;
                        b25[pos25] = 128;
                        out34 = __ctx.out;
                        if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                            (@:privateAccess out34.__expand(0));
                        }
                        (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), cy2);
                        @:privateAccess out34.pos += 4;
                    }
                    radius2 = var20.radius;
                    out35 = __ctx.out;
                    if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                        (@:privateAccess out35.__expand(0));
                    }
                    if ((@:privateAccess out35.pos) & 3 == 0) {
                        (@:privateAccess out35.b).setF32((@:privateAccess out35.pos), radius2);
                    } else {
                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer2.setF32(0, radius2);
                        ((@:privateAccess out35.b)).blit((@:privateAccess out35.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out35.pos += 4;
                }
            }
        }
        __ctx.addKnownRef(this.us);
        var swords2: Array<en.mob.ScreamerSword> = cast this.swords;
        if (swords2 == null) {
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out36.b);
            var pos26: Int = (@:privateAccess out36.pos);
            @:privateAccess out36.pos = pos26 + 1;
            b26[pos26] = 0;
        } else {
            var var418: Int = swords2.length + 1;
            if (var418 >= 0 && var418 < 128) {
                out37 = __ctx.out;
                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                    (@:privateAccess out37.__expand(0));
                }
                b27 = (@:privateAccess out37.b);
                pos27 = (@:privateAccess out37.pos);
                @:privateAccess out37.pos = pos27 + 1;
                b27[pos27] = var418;
            } else {
                out38 = __ctx.out;
                if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                    (@:privateAccess out38.__expand(0));
                }
                b28 = (@:privateAccess out38.b);
                pos28 = (@:privateAccess out38.pos);
                @:privateAccess out38.pos = pos28 + 1;
                b28[pos28] = 128;
                out39 = __ctx.out;
                if ((@:privateAccess out39.size) < (@:privateAccess out39.pos) + 4) {
                    (@:privateAccess out39.__expand(0));
                }
                (@:privateAccess out39.b).setI32((@:privateAccess out39.pos), var418);
                @:privateAccess out39.pos += 4;
            }
            for (var24 in swords2) {
                __ctx.addKnownRef(var24);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("birds");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.mob.Fly") : Dynamic)));
        schema.fieldsNames.push("tcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("tcy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("tpCounter");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("chargescreamS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("isAwake");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("visitedPoint");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var7[0] = cast { name: "cx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[1] = cast { name: "cy", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[2] = cast { name: "radius", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)) : Dynamic)));
        schema.fieldsNames.push("us");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.UpgradeShrine"));
        schema.fieldsNames.push("swords");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.mob.ScreamerSword") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Screamer.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.visitedPoint = ([] : Array<{ var cx: Int; var cy: Int; var radius: Float; }>);
        this.dbgs = ([] : Array<h2d.Object<Dynamic>>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<en.mob.Fly>;
        var e0: en.mob.Fly;
        var var126: Array<{ var cx: Int; var cy: Int; var radius: Float; }>;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var22: Int;
        var var137: Int;
        var e01: { var cx: Int; var cy: Int; var radius: Float; };
        var input11: haxe.io.Bytes;
        var inPos11: Int;
        var var148: Int;
        var var150: Int;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var27: Int;
        var var160: Int;
        var float2: Float;
        var var189: Array<en.mob.ScreamerSword>;
        var e02: en.mob.ScreamerSword;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var37: Int = input2.get(inPos2);
        if (var37 == 128) {
            var37 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var37 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<en.mob.Fly>);
            var var48: Int = var37 - 1;
            for (var11 in 0...var48) {
                e0 = (cast __ctx.getRef(en.mob.Fly, en.mob.Fly.__clid) : en.mob.Fly);
                var8[var11] = e0;
            }
        }
        this.birds = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var52: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var get2: Int = input3.get(inPos3);
        if (get2 == 0) {
            this.tcx = null;
        } else {
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            var var58: Int = inPos4;
            __ctx.inPos = inPos4 + 1;
            var var60: Int = input4.get(inPos4);
            if (var60 == 128) {
                var60 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.tcx = var60;
        }
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var71: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var get3: Int = input5.get(inPos5);
        if (get3 == 0) {
            this.tcy = null;
        } else {
            var input6: haxe.io.Bytes = __ctx.input;
            var inPos6: Int = __ctx.inPos;
            var var78: Int = inPos6;
            __ctx.inPos = inPos6 + 1;
            var var80: Int = input6.get(inPos6);
            if (var80 == 128) {
                var80 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.tcy = var80;
        }
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var91: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var93: Int = input7.get(inPos7);
        if (var93 == 128) {
            var93 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tpCounter = var93;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.chargescreamS = float;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.isAwake = input8.get(inPos8) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var114: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var116: Int = input9.get(inPos9);
        if (var116 == 128) {
            var116 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var116 == 0) {
            var126 = null;
        } else {
            var126 = ([] : Array<{ var cx: Int; var cy: Int; var radius: Float; }>);
            var var132: Int = var116 - 1;
            for (var133 in 0...var132) {
                input10 = __ctx.input;
                inPos10 = __ctx.inPos;
                var22 = inPos10;
                __ctx.inPos = inPos10 + 1;
                var137 = input10.get(inPos10);
                if (var137 == 128) {
                    var137 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var137 == 0) {
                    e01 = null;
                } else {
                    input11 = __ctx.input;
                    inPos11 = __ctx.inPos;
                    var148 = inPos11;
                    __ctx.inPos = inPos11 + 1;
                    var150 = input11.get(inPos11);
                    if (var150 == 128) {
                        var150 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input12 = __ctx.input;
                    inPos12 = __ctx.inPos;
                    var27 = inPos12;
                    __ctx.inPos = inPos12 + 1;
                    var160 = input12.get(inPos12);
                    if (var160 == 128) {
                        var160 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e01 = { cx: var150, cy: var160, radius: float2 };
                }
                var126[var133] = e01;
            }
        }
        this.visitedPoint = var126;
        this.us = (cast __ctx.getRef(en.inter.UpgradeShrine, en.inter.UpgradeShrine.__clid) : en.inter.UpgradeShrine);
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        var var177: Int = inPos13;
        __ctx.inPos = inPos13 + 1;
        var var179: Int = input13.get(inPos13);
        if (var179 == 128) {
            var179 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var179 == 0) {
            var189 = null;
        } else {
            var189 = ([] : Array<en.mob.ScreamerSword>);
            var var195: Int = var179 - 1;
            for (var196 in 0...var195) {
                e02 = (cast __ctx.getRef(en.mob.ScreamerSword, en.mob.ScreamerSword.__clid) : en.mob.ScreamerSword);
                var189[var196] = e02;
            }
        }
        this.swords = var189;
    }

    public static function __anon_28635(left: __ClosureCtx_13957, right: Float): Void {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var58: en.mob.Screamer;
        var var24: pr.Level;
        var fx2: Fx;
        var var59: Float;
        var var60: en.mob.Screamer;
        var cy2: Int;
        var cd2: tool.Cooldown = (switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; }).cd;
        var var27: Float = 0.06 * (switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(473956352)) {
            var11 = true;
        } else {
            var var30: Float = Math.ffloor(var27 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(473956352);
            if (get2 == null || var30 >= get2.frames || !false) {
                if (var30 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var30;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(473956352, var30);
                        cd2.fastCheck.set(473956352, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var var57: Int = (switch (left) { case __ClosureCtx_13957.Ctx(_, __param, _): __param; })[0] + 1;
            for (i in (switch (left) { case __ClosureCtx_13957.Ctx(__param, _, _): __param; })[0]...var57) {
                var58 = (switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; });
                var24 = var58._level;
                fx2 = var58._level.fx;
                var59 = i * 24;
                var60 = (switch (left) { case __ClosureCtx_13957.Ctx(_, _, __param): __param; });
                cy2 = var60.cy;
                fx2.screamerSwordAnnounce(var59, (var60.cy + 1) * 24, right);
            }
        }
    }

    public static function __anon_28636(atk: __ClosureCtx_13959): Void {
        (switch (atk) { case __ClosureCtx_13959.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_13959.Ctx(__param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }

    public static function __anon_28644(): Void {
    }

    public static function __anon_28645(): Void {
    }
}
