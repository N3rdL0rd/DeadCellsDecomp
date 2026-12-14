// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class OrbLauncher extends en.Mob {
    public static var __eclids: Array<Int> = [7250, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.OrbLauncher);

    public var flail: en.bu.Flail;
    public var launchAtk: tool.skill.OldMobSkill;
    public var color: Int;
    public var smokeBombAttk: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.color = 16777215;
        super(lvl, x, y, "OrbLauncher", dmgTier, lifeTier);
        this.hei = 72.0;
        this.onScreenPadding = 0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.OrbLauncher {
        var e: en.mob.OrbLauncher = new en.mob.OrbLauncher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/rockLauncher.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/rockLauncher_n.png", hxd.res.Image) : hxd.res.Image)));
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
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.cd.fastCheck.exists(-1637875712) ? 3 : 1);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("launch");
        this.launchAtk = super.createOldMobSkill(inf);
        this.launchAtk.addFrontRect(cast(super.getOldSkillInfos("launch").props.range, Int), 3.0, cast 5, null, null);
        this.launchAtk.dynOnChargeStart = function() {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        var flail2: en.bu.Flail = new en.bu.Flail(this);
        flail2.init();
        this.flail = flail2;
        this.launchAtk.playChargeSfx(null, null, false, 0.0, null);
    };
        this.launchAtk.dynOnAttackAnim = () -> this.spr.get_anim().play("atk", null, null);
        this.launchAtk.dynOnExecute = function(r: Float) {
        this.launchAtk.playReleaseSfx(null, null, false, 0.0, null);
        this.flail.launch();
    };
        this.launchAtk.dynOnInterrupt = (r) -> this.flail.destroy();
        this.launchAtk.canUse = () -> this.isOnScreen;
        inf = super.getOldSkillInfos("smokeBomb");
        this.smokeBombAttk = super.createOldSkill("smokeBomb", null);
        this.smokeBombAttk.setTimers(inf.charge, inf.coolDown, null);
        this.smokeBombAttk.useSoundsFromMob(inf);
        this.smokeBombAttk.dynOnChargeStart = function() {
        this.move.stop();
        this.smokeBombAttk.playChargeSfx(null, null, false, 0.0, null);
    };
        this.smokeBombAttk.dynOnCharging = (r) -> this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0, r, 1370595);
        this.smokeBombAttk.dynOnAttackAnim = __anon_28381;
        this.smokeBombAttk.dynOnExecute = function(r: Float) {
        var item2: Int;
        var viewport2: Viewport;
        var var25: Float;
        var arg0OnScreenPadding: Int;
        var var70: Float;
        var var78: Float;
        var var30: Bool;
        var var85: Bool;
        var var112: Float;
        var var115: tool.DecisionHelper.DecisionElement;
        if (this.get_pf() != null && this.aTarget != null) {
            var pf: Platform = this.get_pf();
            var var5: Array<Int> = ([] : Array<Int>);
            var intIterator: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (intIterator.hasNext()) {
                var5.push(intIterator.next());
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var5 : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var58 in 0...dhElementsCount) {
                if (!dh.all[var58].out) {
                    item2 = cast(dh.all[var58].item, Int);
                    viewport2 = this._level.viewport;
                    var25 = this.get_pf().walkY * 24;
                    arg0OnScreenPadding = this.onScreenPadding;
                    var70 = item2 * 24 - viewport2.x;
                    if (((viewport2.wid >> 1) + arg0OnScreenPadding : Float) >= (var70 < 0.0 ? -var70 : var70)) {
                        var78 = var25 - viewport2.y;
                        var30 = (var78 < 0.0 ? -var78 : var78) <= ((viewport2.hei >> 1) + arg0OnScreenPadding : Float);
                    } else {
                        var30 = false;
                    }
                    var85 = !var30;
                } else {
                    var85 = false;
                }
                if (var85) {
                    dh.all[var58].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var95 in 0...dhElementsCount2) {
                if (!dh.all[var95].out) {
                    var112 = this.aTarget.cx - (cast(dh.all[var95].item, Int) : Int);
                    var115 = dh.all[var95];
                    var115.score += (var112 < 0.0 ? -var112 : var112);
                }
            }
            var nextX: Null<Int> = dh.getBest();
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(nextX, Int) * 24, this.get_pf().walkY * 24, 8627132);
            this.setPosCase(cast(nextX, Int), this.get_pf().walkY, null, null);
            this.smokeBombAttk.playReleaseSfx(null, null, false, 0.0, null);
            this.spr.get_anim().stopWithStateAnims();
        }
    };
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.flail != null && !this.flail.destroyed && !this.flail.isLaunched && !this._level.destroyed) {
            this.flail.kill();
        }
    }

    public override function behaviourAi(): Void {
        var var4: Float;
        var var39: Float;
        var var45: Float;
        var var58: Float;
        var aTarget2: Entity;
        var var66: Float;
        var var68: Float;
        var var78: Float;
        var var92: Float;
        var var16: Bool;
        var aTarget5: Entity;
        var var106: Float;
        var var108: Float;
        var var118: Float;
        var var133: Float;
        var aTarget3: Entity;
        var dir2: Int;
        var var23: Int;
        var var22: Bool;
        var cd2: tool.Cooldown;
        var var163: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var aTarget6: Entity;
        var var183: Float;
        var var185: Float;
        var var195: Float;
        var var210: Float;
        var aTarget7: Entity;
        var move2: tool.AutoMove;
        var cx2: Int;
        var var35: Int;
        var aTarget8: Entity;
        var var246: Float;
        var var248: Float;
        var var258: Float;
        var var272: Float;
        var propsDistance: Float;
        var propsRange: Float;
        var aTarget9: Entity;
        var dir3: Int;
        var var296: Int;
        if (this.aTarget != null) {
            var aTarget4: Entity = this.aTarget;
            if (aTarget4 == null) {
                var4 = 99999.0;
            } else {
                if (aTarget4 == null) {
                    var39 = 99999.0;
                } else {
                    var45 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var58 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                    var39 = var45 * var45 + var58 * var58;
                }
                var4 = Math.sqrt(var39);
            }
            if ((cast 5) < var4) {
                aTarget2 = this.aTarget;
                if (aTarget2 == null) {
                    var66 = 99999.0;
                } else {
                    if (aTarget2 == null) {
                        var68 = 99999.0;
                    } else {
                        var78 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var92 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                        var68 = var78 * var78 + var92 * var92;
                    }
                    var66 = Math.sqrt(var68);
                }
                var16 = var66 < cast(super.getOldSkillInfos("launch").props.distance, Float) + cast(super.getOldSkillInfos("launch").props.range, Int);
            } else {
                var16 = false;
            }
            if (!var16) {
                aTarget5 = this.aTarget;
                if (aTarget5 == null) {
                    var106 = 99999.0;
                } else {
                    if (aTarget5 == null) {
                        var108 = 99999.0;
                    } else {
                        var118 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var133 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                        var108 = var118 * var118 + var133 * var133;
                    }
                    var106 = Math.sqrt(var108);
                }
                if (var106 < (cast 5)) {
                    aTarget3 = this.aTarget;
                    dir2 = this.dir;
                    if (aTarget3 == null) {
                        var23 = this.dir;
                    } else {
                        var23 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var22 = dir2 == var23;
                } else {
                    var22 = false;
                }
            } else {
                var22 = true;
            }
            if (var22 || !this.cd.fastCheck.exists(-1637875712)) {
                this.move.stop();
                cd2 = this.cd;
                var163 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1637875712);
                if (get2 == null || var163 >= get2.frames || !false) {
                    if (var163 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var163;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1637875712, var163);
                            cd2.fastCheck.set(-1637875712, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
            if (!this.move.hasTarget()) {
                aTarget6 = this.aTarget;
                if (aTarget6 == null) {
                    var183 = 99999.0;
                } else {
                    if (aTarget6 == null) {
                        var185 = 99999.0;
                    } else {
                        var195 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var210 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei);
                        var185 = var195 * var195 + var210 * var210;
                    }
                    var183 = Math.sqrt(var185);
                }
                if (var183 < (cast 5)) {
                    if (this.smokeBombAttk != null && this.smokeBombAttk.isReady() && super.get_pf() != null && !super.aiLocked() && !super.hasSkillCharging()) {
                        this.smokeBombAttk.prepare(null);
                    } else {
                        aTarget7 = this.aTarget;
                        move2 = this.move;
                        cx2 = this.cx;
                        if (aTarget7 == null) {
                            var35 = this.dir;
                        } else {
                            var35 = ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        move2.goto(cx2 - 3 * var35, this.cy);
                    }
                } else {
                    aTarget8 = this.aTarget;
                    if (aTarget8 == null) {
                        var246 = 99999.0;
                    } else {
                        if (aTarget8 == null) {
                            var248 = 99999.0;
                        } else {
                            var258 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                            var272 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei);
                            var248 = var258 * var258 + var272 * var272;
                        }
                        var246 = Math.sqrt(var248);
                    }
                    propsDistance = cast(super.getOldSkillInfos("launch").props.distance, Float);
                    propsRange = cast(super.getOldSkillInfos("launch").props.range, Int);
                    if (propsDistance + propsRange < var246) {
                        this.move.goto(this.aTarget.cx, this.aTarget.cy);
                    } else {
                        aTarget9 = this.aTarget;
                        dir3 = this.dir;
                        if (aTarget9 == null) {
                            var296 = this.dir;
                        } else {
                            var296 = ((aTarget9.cx + aTarget9.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (dir3 != var296) {
                            super.lookAtDelayed(this.aTarget);
                        }
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1637875712);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            super.behaviourAi();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.OrbLauncher.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.OrbLauncher.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.flail);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("flail");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.bu.Flail"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.OrbLauncher.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 16777215;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.flail = (cast __ctx.getRef(en.bu.Flail, en.bu.Flail.__clid) : en.bu.Flail);
    }

    public static function __anon_28381(): Void {
    }
}
