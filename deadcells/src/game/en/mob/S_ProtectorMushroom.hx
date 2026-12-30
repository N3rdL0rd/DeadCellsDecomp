// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class S_ProtectorMushroom extends en.pet.PetMob {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.S_ProtectorMushroom);
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem): en.mob.S_ProtectorMushroom {
        var e: en.mob.S_ProtectorMushroom = new en.mob.S_ProtectorMushroom(lvl, x, y, dmgTier, lifeTier, parent, item);
        e.init();
        return e;
    }

    public var sacrifice: Bool;
    public var chargingSkill: tool.skill.OldMobSkill;
    public var chargingSkillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var explosion: OldSkill;
    public var chargingDir: Int;
    public var chargingTarget: en.Mob;
    public var explosionTexts: Array<String>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem) {
        var var9: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var9[0] = Lang.t.get("Pourquoi ?", null);
        var9[1] = Lang.t.get("Bien maman !", null);
        var9[2] = Lang.t.get("Je voulais pas...", null);
        var9[3] = Lang.t.get("Aaah !", null);
        this.explosionTexts = cast hl.types.ArrayObj.alloc(var9);
        super(lvl, x, y, "S_ProtectorMushroom", dmgTier, lifeTier, parent, item);
        this.hei = 24.0;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        super.setAffectS(5, 99999.0);
        this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
        this.canBePet = true;
    }

    public static var __eclids: Array<Int> = [8604, 35936, 32068, 38538];

    public override function getDepopSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function getUseSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_mushroom_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Hardypet.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Hardypet0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jump", 20, null, function(): Bool {
        var var7: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var7 = 0.0;
            } else {
                var7 = get2.frames;
            }
            return var7 / this.cd.baseFps >= 0.1;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get3: LevelMap;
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !var71;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        var var8: Float;
        var var7: Bool;
        if (this.cd.fastCheck.exists(780140544)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(780140544);
            if (get2 == null) {
                var8 = 0.0;
            } else {
                var8 = get2.frames;
            }
            var7 = var8 / this.cd.baseFps > 0.15;
        } else {
            var7 = false;
        }
        if (!var7) {
            var var20 = this.affects[8];
            return var20.length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get3: LevelMap;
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("charge", 5, 1.5, () -> this.cd.fastCheck.exists(134217728));
        this.spr.get_anim().registerStateAnim("run", 1, 1.1, () -> this.isWalking());
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
    }

    public override function getJumpingSpot(): { var x: Int; var y: Int; } {
        var pts: Array<{ var x: Int; var y: Int; }>;
        var var21: Float;
        var var56: Float;
        var var29: Bool;
        var var15: Array<{ var x: Int; var y: Int; }>;
        var item2: { var x: Int; var y: Int; };
        var var135: Bool;
        var item3: { var x: Int; var y: Int; };
        var var43: LevelMap;
        var var180: Float;
        var item4: { var x: Int; var y: Int; };
        var room: Room;
        var var284: LevelMap;
        if (this.cd.fastCheck.exists(1551892480)) {
            pts = ([] : Array<{ var x: Int; var y: Int; }>);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (e._team != this.parent._team && e.get_pf() != null) {
                    if (e == null) {
                        var21 = 99999.0;
                    } else {
                        if (e == null) {
                            var56 = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var var63: Float = this.cx + this.xr - (e.cx + e.xr);
                            var var76: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                            var56 = var63 * var63 + var76 * var76;
                        }
                        var21 = Math.sqrt(var56);
                    }
                    var29 = var21 <= this.teleJumpInf.radius;
                } else {
                    var29 = false;
                }
                if (var29) {
                    var15 = ([] : Array<{ var x: Int; var y: Int; }>);
                    for (var33 in e.get_pf().getPoints()) {
                        var15.push({ x: var33.cx, y: var33.cy });
                    }
                    pts = cast pts.concat(var15);
                }
            }
            var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper<{ var x: Int; var y: Int; }>((cast pts : Array<{ var x: Int; var y: Int; }>));
            dh.score(function(element1) {
                item2 = element1;
                var viewport2: Viewport = this._level.viewport;
                var margin: Int = 100;
                var var114: Float = item2.x * 24 - viewport2.x;
                if ((var114 < 0.0 ? -var114 : var114) <= ((viewport2.wid >> 1) + margin : Float)) {
                    var var127: Float = item2.y * 24 - viewport2.y;
                    var135 = (var127 < 0.0 ? -var127 : var127) <= ((viewport2.hei >> 1) + margin : Float);
                } else {
                    var135 = false;
                }
                return var135 ? 100.0 : 0.0;
            });
            dh.score(function(element2) {
                item3 = element2;
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                var var176: Platform = var43.platformGrid[item3.x + (item3.y + 1) * var43.wid];
                if (var176 == null) {
                    var180 = 0.0;
                } else {
                    var var184: Array<en.Mob> = ([] : Array<en.Mob>);
                    for (var16 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                        if (var16.get_pf() == var176) {
                            var184.push(var16);
                        }
                    }
                    var180 = var184.length * 10.0 / var176.wid;
                }
                return var180;
            });
            dh.score(function(element3) {
                item4 = element3;
                var var223: Float = this.cx + this.xr;
                var var231: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var235: Float = item4.x + 0.5;
                var var239: Float = item4.y + 0.5;
                return -Math.sqrt((var223 - var235) * (var223 - var235) + (var231 - var239) * (var231 - var239));
            });
            dh.score(function(element4) {
                element4;
                return Math.random();
            });
            var pt: { var x: Int; var y: Int; } = dh.getBest();
            var parent2: Entity = this.parent;
            if (parent2._level == null) {
                room = null;
            } else {
                if (parent2._level == null) {
                    var284 = null;
                } else {
                    var284 = parent2._level.map;
                }
                room = var284.getRoomAt(parent2.cx, parent2.cy);
            }
            if (pt == null && room != null && room.rTemplate == "SwampAltar") {
                var marker: Marker = room.getMarker("Examinable", "altar");
                if (marker != null) {
                    pt = { x: room.x + marker.cx, y: room.y + marker.cy - 1 };
                    this.sacrifice = true;
                }
            }
            if (pt != null) {
                return pt;
            }
            return { x: this.cx, y: this.cy };
        }
        return super.getJumpingSpot();
    }


    public function getDangerousMobs(): Array<en.Mob> {
        var ret: Array<en.Mob> = ([] : Array<en.Mob>);
        var e: en.Mob;
        if (this.cd.fastCheck.exists(1551892480)) {
            var parent2: Entity = this.parent;
            var var11: tool.Team.TeamMobIterator;
            if (parent2._team == null) {
                var11 = null;
            } else {
                var var33: tool.Team;
                var33 = parent2._team;
                var11 = var33.opponentMobsIterator.reset(var33);
            }
            while (var11.team.opposingTeams != null) {
                if (var11.teamIdx >= var11.team.opposingTeams.length) {
                    break;
                }
                if (var11.team.opposingTeams[var11.teamIdx] != null) {
                    if (var11.memberIdx >= var11.team.opposingTeams[var11.teamIdx].asMobs.length) {
                        break;
                    }
                    e = var11.next();
                    var var28: Bool;
                    if (e.get_pf() == super.get_pf() && e.life > 0 && !e.destroyed) {
                        if (e.affects[5].length <= 0) {
                            if (e.affects[76].length <= 0 && this.parent.isOpponent(e)) {
                                var var20: Float;
                                if (e == null) {
                                    var20 = 99999.0;
                                } else {
                                    var var75: Float;
                                    if (e == null) {
                                        var75 = 99999.0;
                                    } else {
                                        var var82: Float;
                                        var82 = this.cx + this.xr - (e.cx + e.xr);
                                        var var95: Float;
                                        var95 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                        var75 = var82 * var82 + var95 * var95;
                                    }
                                    var20 = Math.sqrt(var75);
                                }
                                var28 = var20 < cast(this.chargingSkillInf.props.range, Int);
                            } else {
                                var28 = false;
                            }
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = false;
                    }
                    if (var28) {
                        ret.push(e);
                    }
                } else {
                    break;
                }
            }
        } else {
            var parent3: Entity = this.parent;
            var var106: tool.Team.TeamMobIterator;
            if (parent3._team == null) {
                var106 = null;
            } else {
                var var107: tool.Team;
                var107 = parent3._team;
                var106 = var107.opponentMobsIterator.reset(var107);
            }
            while (var106.team.opposingTeams != null) {
                if (var106.teamIdx >= var106.team.opposingTeams.length) {
                    break;
                }
                if (var106.team.opposingTeams[var106.teamIdx] != null) {
                    if (var106.memberIdx >= var106.team.opposingTeams[var106.teamIdx].asMobs.length) {
                        break;
                    }
                    e = var106.next();
                    var var195: Bool;
                    if (e.get_pf() == super.get_pf() && e.life > 0 && !e.destroyed) {
                        if (e.affects[5].length <= 0) {
                            if (e.affects[76].length <= 0 && this.parent.isOpponent(e)) {
                                var parent4: Entity;
                                parent4 = this.parent;
                                var var158: Float;
                                if (parent4 == null) {
                                    var158 = 99999.0;
                                } else {
                                    var var160: Float;
                                    if (parent4 == null) {
                                        var160 = 99999.0;
                                    } else {
                                        var var170: Float;
                                        var170 = e.cx + e.xr - (parent4.cx + parent4.xr);
                                        var var185: Float;
                                        var185 = e.cy + e.yr - 0.020833333333333332 * e.hei - (parent4.cy + parent4.yr - 0.020833333333333332 * parent4.hei);
                                        var160 = var170 * var170 + var185 * var185;
                                    }
                                    var158 = Math.sqrt(var160);
                                }
                                var195 = var158 < cast(this.chargingSkillInf.props.range, Int);
                            } else {
                                var195 = false;
                            }
                        } else {
                            var195 = false;
                        }
                    } else {
                        var195 = false;
                    }
                    if (var195 && !e.cd.fastCheck.exists(1553989632)) {
                        ret.push(e);
                    }
                } else {
                    break;
                }
            }
        }
        return ret;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var startX: Array<Float> = ([] : Array<Float>);
        this.chargingSkillInf = super.getOldSkillInfos("charge");
        this.chargingSkill = super.createOldMobSkill(this.chargingSkillInf);
        this.chargingSkill.canUse = () -> this.parent.affects[48].length <= 0;
        this.chargingSkill.lockControlsAfterUseS = 0.0;
        this.chargingSkill.dynOnChargeStart = () -> {
            var item2: en.Mob;
            var parent2: Entity;
            var var197: tool.DecisionHelper.DecisionElement<en.Mob>;
            var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper((cast this.getDangerousMobs() : Array<en.Mob>));
            for (var8 in 0...dh.elementsCount) {
                if (!dh.all[var8].out) {
                    var var56: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[var8];
                    var score2: Float = var56.score;
                    item2 = dh.all[var8].item;
                    var var92: Float;
                    if (this.cd.fastCheck.exists(1551892480)) {
                        parent2 = this.parent;
                        var var21: Float;
                        if (item2 == null) {
                            var21 = 99999.0;
                        } else {
                            var var67: Float;
                            if (item2 == null) {
                                var67 = 99999.0;
                            } else {
                                var rpHalf = 0.020833333333333332;
                                var var74: Float = parent2.cx + parent2.xr - (item2.cx + item2.xr);
                                var var87: Float = parent2.cy + parent2.yr - rpHalf * parent2.hei - (item2.cy + item2.yr - rpHalf * item2.hei);
                                var67 = var74 * var74 + var87 * var87;
                            }
                            var21 = Math.sqrt(var67);
                        }
                        var92 = -var21;
                    } else {
                        var var94: Float;
                        if (item2 == null) {
                            var94 = 99999.0;
                        } else {
                            var var96:Float;                    if (item2 == null) {
                                var96 = 99999.0;
                            } else {
                                var rpHalf2 = 0.020833333333333332;
                                var var108: Float = this.cx + this.xr - (item2.cx + item2.xr);
                                var var125: Float = this.cy + this.yr - rpHalf2 * this.hei - (item2.cy + item2.yr - rpHalf2 * item2.hei);
                                var96 = var108 * var108 + var125 * var125;
                            }
                            var94 = Math.sqrt(var96);
                        }
                        var92 = -var94;
                    }
                    var56.score = score2 + var92 * 10.0;
                }
            }
            for (var135 in 0...dh.elementsCount) {
                if (!dh.all[var135].out) {
                    var var144: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[var135];
                    var144.score += ((dh.all[var135].item : en.Mob).aTarget == this.parent ? 3.0 : 0.0);
                }
            }
            for (var161 in 0...dh.elementsCount) {
                if (!dh.all[var161].out) {
                    var var170: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[var161];
                    var170.score += ((dh.all[var161].item : en.Mob).isFacing(this.parent) ? 2.0 : 0.0);
                }
            }
            for (var188 in 0...dh.elementsCount) {
                if (!dh.all[var188].out) {
                    var197 = dh.all[var188];
                    var197.score += (!this.parent.isFacing(dh.all[var188].item) ? 1.0 : 0.0);
                }
            }
            this.chargingTarget = dh.getBest();
            if (this.chargingTarget == null) {
                this.chargingSkill.interrupt();
                return;
            }
            this.aTarget = this.chargingTarget;
            var play2: AnimManager = this.spr.get_anim().play(this.chargingSkillInf.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(this.chargingSkillInf.chargeAnimSpd, Float);
            }
            play2.stopOnLastFrame();
            var var241: Int = (this.chargingDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var241) {
                this.onDirChange(var241);
            }
            this.dir = var241;
            this.chargingSkill.playChargeSfx(null, null);
            this._level.fx.wakeUp(this);
            var var51: Array<Float> = startX;
            var51[0] = (this.cx + this.xr) * 24.0;
            return;
        };
        this.chargingSkill.dynOnChargeComplete = function() {
            var var30: Int;
            var cdInst: tool.Cooldown.CdInst;
            if (this.chargingTarget != null && this.chargingTarget.life > 0) {
                var arg0ChargingTarget: en.Mob = this.chargingTarget;
                if (arg0ChargingTarget == null) {
                    var30 = this.dir;
                } else {
                    var px=(this.cx+this.xr)*24.0;            var30 = ((arg0ChargingTarget.cx + arg0ChargingTarget.xr) * 24.0 < px ? -1 : 1);
                }
                var var41: Int = (var30 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var41) {
                    this.onDirChange(var41);
                }
                this.dir = var41;
                this.move.goto(this.chargingTarget.cx + this.dir, this.chargingTarget.cy);
                var arg0Cd: tool.Cooldown = this.cd;
                var var57: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(134217728);
                if (get2 != null && var57 < get2.frames && false) {} else {
                    if (var57 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var57;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(134217728, var57);
                            arg0Cd.fastCheck.set(134217728, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
                this.spr.get_anim().stopWithStateAnims();
                this.chargingSkill.playReleaseSfx(null, null);
                this.chargingSkill.startCooldown(null);
            }
        };
        this.chargingSkill.dynOnInterrupt = function(_arg: Float) {
            if (this.cd.fastCheck.exists(1551892480)) {
                this.explosion.prepare(null);
            }
        };
        this.teleJump.chargeAnimSequence = function() {
            var play2: AnimManager = this.spr.get_anim().play("idleJumpLoad", null, null);
            play2.play(this.teleJumpInf.chargeAnim, 99999, true);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(this.teleJumpInf.chargeAnimSpd, Float);
            }
        };
        this.teleJump.dynOnExecute = function(ratio: Float) {
            var cdInst: tool.Cooldown.CdInst;
            var arg0Parent: Entity = this.parent;
            var var5: Float;
            if (arg0Parent == null) {
                var5 = 99999.0;
            } else {
                var var36: Float;
                if (arg0Parent == null) {
                    var36 = 99999.0;
                } else {
                    var rpHalf3 = 0.020833333333333332;
                    var var42: Float = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                    var var55: Float = this.cy + this.yr - rpHalf3 * this.hei - (arg0Parent.cy + arg0Parent.yr - rpHalf3 * arg0Parent.hei);
                    var36 = var42 * var42 + var55 * var55;
                }
                var5 = Math.sqrt(var36);
            }
            if (this.teleJumpInf.radius < var5) {
                this.tpTo(this.parent);
                this.teleJump.interrupt();
            }
            this.sacrifice = false;
            var pt: { var x: Int; var y: Int; } = this.getJumpingSpot();
            if (pt != null && (this.parent.get_pf() != this.get_pf() || this.cd.fastCheck.exists(1551892480))) {
                this.teleJump.defaultOnExecute(ratio);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var flesh12: Int = cast(this._infos.flesh1, Int);
                var arg0Cd: tool.Cooldown = this.cd;
                var var76: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(377487360);
                if (get2 == null || !(var76 < get2.frames)) {
                    if (var76 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var76;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(377487360, var76);
                            arg0Cd.fastCheck.set(377487360, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                var arg0Cd2: tool.Cooldown = this.cd;
                arg0Cd2._unsetK(494927872);
                var pet:en.pet.PetMob = this;        this.tailUpdate = () -> {
                    if(!(pet.cd.fastCheck.exists(377487360) && !pet.cd.fastCheck.exists(494927872))) return;
                    var fx2: Fx = pet._level.fx;
                    var var25: Float = 0.1 + 0.9 * pet.cd._getRatio(377487360);
                    fx2.tailLine(pet, flesh12, var25, 0.5, null);
                    return;
                };
                if (this.sacrifice) {
                    this.cd._setF(1556086784, 99999.0 * this.cd.baseFps, false);
                }
            } else {
                this.teleJump.interrupt();
                this.teleJump.resetCoolDown();
            }
        };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("explosion");
        this.explosion = super.createOldSkill(inf.id, null);
        this.explosion.setTimers(inf.charge, inf.coolDown, null);
        this.explosion.dynOnChargeComplete = () -> {
            var var197: en.mob.S_ProtectorMushroom;
            var var30: LevelMap;
            var var330: Int;
            var var441: Int;
            var var57: Int;
            var var570: Int;
            var var693: Int;
            var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
            var ratio: Float;
            var typeof2: Type.ValueType;
            var var85: String;
            var var79: Array<Float>;
            var var831: Float;
            var var839: Float;
            var seed2: Float;
            var var844: Float;
            var var856: Float;
            var typeof3: Type.ValueType;
            var var83: Type.ValueType;
            var var869: Float;
            var var887: Float;
            var var903: Float;
            var seed3: Float;
            var var911: Float;
            var var1129: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var typeof4: Type.ValueType;
            var var1263: String;
            var var1146: Array<Float>;
            var var1159: Float;
            var var1168: Float;
            var seed4: Float;
            var var1173: Float;
            var var1186: Float;
            var typeof5: Type.ValueType;
            var var1195: Type.ValueType;
            var var1202: Float;
            var var1220: Float;
            var var1236: Float;
            var seed5: Float;
            var var1244: Float;
            var cdInst: tool.Cooldown.CdInst;
            var range: Float = inf.radius;
            var fullDist: Int = 3;
            this.hei = 48.0;
            this.radius = 48.0;
            var target: tool.Team.TeamIterator;
            if (this._team == null) {
                target = null;
            } else {
                var var115: tool.Team = this._team;
                target = var115.opponentsIterator.reset(var115);
            }
            var dc: Float;
            var atk: tool.atk.AttackData;
            while (target.hasNext()) {
                var target1: Entity = target.next();
                var var118: Float;
                if (target1 == null) {
                    var118 = 99999.0;
                } else {
                    var var119: Float;
                    if (target1 == null) {
                        var119 = 99999.0;
                    } else {
                        var scale=0.020833333333333332;var dx=this.cx+this.xr-(target1.cx+target1.xr);var dy=this.cy+this.yr-scale*this.hei-(target1.cy+target1.yr-scale*target1.hei); var119=dx*dx+dy*dy;
                    }
                    var118 = Math.sqrt(var119);
                }
                var var182: Bool;
                if(range>=var118 && target1.canBeHitBy(this)){
                    var tr0_var9: level.LevelMap;
                    var tr0_var129: level.LevelMap;
                    var tr0_var16: level.LevelMap;
                    var tr0_var215: level.LevelMap;
                    var tr0_var41: level.LevelTypes.SpotFlags;
                    var tr0_var231: level.LevelMap;
                    var tr0_var35: level.LevelMap;
                    var tr0_var322: level.LevelMap;
                    var tr0_var332: level.LevelTypes.SpotFlags;
                    var tr0_var354: Int;
                    var tr0_var364: level.LevelMap;
                    var tr0_var397: level.LevelMap;
                    var tr0_var451: level.LevelMap;
                    var tr0_var461: level.LevelTypes.SpotFlags;
                    var tr0_var480: level.LevelMap;
                    var tr0_var516: level.LevelMap;
                    var tr0_var573: level.LevelMap;
                    var tr0_var584: level.LevelTypes.SpotFlags;
                    var tr0_var615: Int;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = this;
                    var tr0_var13: Bool;
                    if (Std.is(target1, en.inter.Door) || Std.is(target1, en.active.EtheralDoorSocle)) {
                        if (this._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = this._level.map;
                        }
                        var tr0_eCx: Int = target1.cx;
                        var tr0_eCy: Int = target1.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        var182 = this.sightCheckCase(target1.cx - 1, target1.cy, (null : Null<Int>)) || this.sightCheckCase(target1.cx + 1, target1.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0_var182: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((target1.cx + target1.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((target1.cy + target1.yr) * 24.0 - target1.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var182;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var182 >= 0 && tr0_var182 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var182) && tr0_var129.collisions[tr0_var95 + tr0_var182 * tr0_var129.wid] & 4 == 0) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var182 >= 0 && tr0_var182 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var182 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var182 + 1)) {
                                            var tr0_rtIndex = tr0_var182 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = true;
                            }
                            var tr0_var40: Bool;
                            if (!tr0_var37) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var220: Int = tr0_var95 + tr0_var182 * tr0_var215.wid;
                                if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                    if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = true;
                                }
                                var tr0_var45: Bool;
                                if (!tr0_var44) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                    if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                        if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                    }
                                } else {
                                    tr0_var45 = true;
                                }
                                tr0_var341 = !tr0_var45;
                            } else {
                                tr0_var341 = true;
                            }
                            if (tr0_var341) {
                                var182 = false;
                            } else {
                                var tr0_var344: Int = tr0_var126 - tr0_var182;
                                var tr0_var345: Int = tr0_var115 - tr0_var95;
                                var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                if (tr0_var350) {
                                    tr0_var127 = tr0_var182;
                                    tr0_var29 = tr0_var95;
                                    tr0_var30 = tr0_var126;
                                    tr0_var31 = tr0_var115;
                                }
                                if (tr0_var30 < tr0_var127) {
                                    var tr0_var351: Int = tr0_var127;
                                    tr0_var127 = tr0_var30;
                                    tr0_var30 = tr0_var351;
                                    var tr0_var352: Int = tr0_var29;
                                    tr0_var29 = tr0_var31;
                                    tr0_var31 = tr0_var352;
                                }
                                var tr0_var353: Int = tr0_var30 - tr0_var127;
                                var tr0_var354: Int = tr0_var31 - tr0_var29;
                                var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                var tr0_var356: Int = Math.floor(tr0_var356T);
                                var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var364 = null;
                                        } else {
                                            tr0_var364 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = true;
                                        }
                                        var tr0_var60: Bool;
                                        if (!tr0_var58) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var451 = null;
                                            } else {
                                                tr0_var451 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                            if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                            }
                                        } else {
                                            tr0_var60 = true;
                                        }
                                        if (!tr0_var60) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var471: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var471;
                                        if (tr0_var471 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                } else {
                                    for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var480 = null;
                                        } else {
                                            tr0_var480 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = true;
                                        }
                                        var tr0_var581: Bool;
                                        if (!tr0_var571) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var573 = null;
                                            } else {
                                                tr0_var573 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                            if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                            }
                                        } else {
                                            tr0_var581 = true;
                                        }
                                        if (!tr0_var581) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var594: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var594;
                                        if (tr0_var594 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                }
                                var182 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var182;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
                            if (!(tr0_var61(tr0_var95, tr0_var182) && tr0_var61(tr0_var115, tr0_var126))) {
                                var182 = false;
                            } else {
                                var tr0_var605: Int = tr0_var126 - tr0_var182;
                                var tr0_var606: Int = tr0_var115 - tr0_var95;
                                var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                if (tr0_var611) {
                                    tr0_var598 = tr0_var182;
                                    tr0_var599 = tr0_var95;
                                    tr0_var600 = tr0_var126;
                                    tr0_var601 = tr0_var115;
                                }
                                if (tr0_var600 < tr0_var598) {
                                    var tr0_var612: Int = tr0_var598;
                                    tr0_var598 = tr0_var600;
                                    tr0_var600 = tr0_var612;
                                    var tr0_var613: Int = tr0_var599;
                                    tr0_var599 = tr0_var601;
                                    tr0_var601 = tr0_var613;
                                }
                                var tr0_var614: Int = tr0_var600 - tr0_var598;
                                var tr0_var615: Int = tr0_var601 - tr0_var599;
                                var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                var tr0_var619: Int = Math.floor(tr0_var619T);
                                var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                var tr0_var624: Int = tr0_var599;
                                var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                var tr0_var626: Bool = true;
                                if (tr0_var611) {
                                    for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var624, tr0_var630)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var633: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var633;
                                        if (tr0_var633 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                } else {
                                    for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var640, tr0_var624)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var643: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var643;
                                        if (tr0_var643 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                }
                                var182 = tr0_var626;
                            }
                        }
                    }
                }else var182=false;
                if (var182) {
                    var var755: Float;
                    if (target1 == null) {
                        var755 = 99999.0;
                    } else {
                        var var757: Float;
                        if (target1 == null) {
                            var757 = 99999.0;
                        } else {
                            var scale=0.020833333333333332;var dx=this.cx+this.xr-(target1.cx+target1.xr);var dy=this.cy+this.yr-scale*this.hei-(target1.cy+target1.yr-scale*target1.hei); var757=dx*dx+dy*dy;
                        }
                        var755 = Math.sqrt(var757);
                    }
                    var target1Radius: Float = target1.radius;
                    dc = var755 - target1Radius / 24.0;
                    var var794: Float = fullDist;
                    if (var794 >= dc) {
                        ratio = 1.0;
                    } else {
                        ratio = 0.6 + 0.4 * (1.0 - (dc - fullDist) / (inf.radius - fullDist));
                    }
                    var var807: en.mob.S_ProtectorMushroom = this;
                    var item2: tool.InventItem = var807.item;
                    var var808: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                    var power3: Dynamic = var808.power;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    var var812: Float;
                    if (power3 == null) {
                        var812 = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(power3);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                var812 = cast(power3, Float);
                            case TBool:
                                var812 = (cast(power3, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float> = power3;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        var812 = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        var812 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        var812 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            var812 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            var812 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                var812 = cast(Std.parseInt("0x" + (power3 == null ? null : Std.string(power3)).substr(1, 999)), Int);
                            default:
                                var812 = 0.0;
                        }
                    }
                    var var937: en.mob.S_ProtectorMushroom = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(var937, item2, var812 * ratio);
                    tool.atk.AttackUtils.hit(atk, target1);
                    if (atk.isSuccess()) {
                        target1.bump(0.5*(target1==null?this.dir:((this.cx+this.xr)*24.0>(target1.cx+target1.xr)*24.0?-1:1))*ratio,ratio*-0.5,null);
                    }
                }
            }
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_mushroom_die.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var var1002: Bool;
            if (this._level != null) {
                var rpGen: Null<Int> = null;
                var rpLoot: Null<Int> = null;
                var var96: Null<Int> = 5;
                var rpMeta: Null<Int> = null;
                var rpVisual: Null<Int> = null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
                if (rpGen != null) {
                    var1002 = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
                } else {
                    if (rpLoot != null) {
                        var1002 = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                    } else {
                        if (var96 != null) {
                            var1002 = infosFlagsProps.gameplayFlags & 1 << cast(var96, Int) != 0;
                        } else {
                            if (rpMeta != null) {
                                var1002 = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                            } else {
                                if (rpVisual != null) {
                                    var1002 = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                                } else {
                                    var1002 = true;
                                }
                            }
                        }
                    }
                }
            } else {
                var1002 = false;
            }
            if (var1002) {
                for (entity in this._level.listCurrentQuadElements) {
                    var var1036: Float;
                    if (entity == null) {
                        var1036 = 99999.0;
                    } else {
                        var var1038: Float;
                        if (entity == null) {
                            var1038 = 99999.0;
                        } else {
                            var var1040: en.mob.S_ProtectorMushroom = this;
                            var cx10: Int = var1040.cx;
                            var cx11: Float = cx10;
                            var var1043: en.mob.S_ProtectorMushroom = this;
                            var xr6: Float = var1043.xr;
                            var var1045: Float = cx11 + xr6;
                            var entityCx: Int = entity.cx;
                            var entityCx2: Float = entity.cx;
                            var entityXr: Float = entity.xr;
                            var var1050: Float = var1045 - (entityCx2 + entityXr);
                            var var1051: en.mob.S_ProtectorMushroom = this;
                            var cy8: Int = var1051.cy;
                            var cy9: Float = cy8;
                            var var1054: en.mob.S_ProtectorMushroom = this;
                            var yr5: Float = var1054.yr;
                            var var1056: Float = cy9 + yr5;
                            var var1057: en.mob.S_ProtectorMushroom = this;
                            var hei5: Float = var1057.hei;
                            var var1060: Float = var1056 - 0.020833333333333332 * hei5;
                            var entityCy: Int = entity.cy;
                            var entityCy2: Float = entity.cy;
                            var entityYr: Float = entity.yr;
                            var var1064: Float = entityCy2 + entityYr;
                            var entityHei: Float = entity.hei;
                            var var1067: Float = var1064 - 0.020833333333333332 * entityHei;
                            var1038 = var1050 * var1050 + (var1060 - var1067) * (var1060 - var1067);
                        }
                        var1036 = Math.sqrt(var1038);
                    }
                    if (range >= var1036) {
                        var var1074: Float;
                        if (entity == null) {
                            var1074 = 99999.0;
                        } else {
                            var var1076: Float;
                            if (entity == null) {
                                var1076 = 99999.0;
                            } else {
                                var var1078: en.mob.S_ProtectorMushroom = this;
                                var cx12: Int = var1078.cx;
                                var cx13: Float = cx12;
                                var var1081: en.mob.S_ProtectorMushroom = this;
                                var xr7: Float = var1081.xr;
                                var var1083: Float = cx13 + xr7;
                                var entityCx3: Int = entity.cx;
                                var entityCx4: Float = entityCx3;
                                var entityXr2: Float = entity.xr;
                                var var1088: Float = var1083 - (entityCx4 + entityXr2);
                                var var1089: en.mob.S_ProtectorMushroom = this;
                                var cy10: Int = var1089.cy;
                                var cy11: Float = cy10;
                                var var1092: en.mob.S_ProtectorMushroom = this;
                                var yr6: Float = var1092.yr;
                                var var1094: Float = cy11 + yr6;
                                var var1095: en.mob.S_ProtectorMushroom = this;
                                var hei6: Float = var1095.hei;
                                var var1098: Float = var1094 - 0.020833333333333332 * hei6;
                                var entityCy3: Int = entity.cy;
                                var entityCy4: Float = entityCy3;
                                var entityYr2: Float = entity.yr;
                                var var1102: Float = entityCy4 + entityYr2;
                                var entityHei2: Float = entity.hei;
                                var var1105: Float = var1102 - 0.020833333333333332 * entityHei2;
                                var1076 = var1088 * var1088 + (var1098 - var1105) * (var1098 - var1105);
                            }
                            var1074 = Math.sqrt(var1076);
                        }
                        var entityRadius: Float = entity.radius;
                        dc = var1074 - entityRadius / 24.0;
                        var var1114: Float = fullDist;
                        if (var1114 >= dc) {
                            ratio = 1.0;
                        } else {
                            ratio = 0.6 + 0.4 * (1.0 - (dc - fullDist) / (inf.radius - fullDist));
                        }
                        var var1127: en.mob.S_ProtectorMushroom = this;
                        var item3: tool.InventItem = var1127.item;
                        var1129 = inf;
                        var power4: Dynamic = var1129.power;
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        var var1134: Float;
                        if (power4 == null) {
                            var1134 = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(power4);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    var1134 = cast(power4, Float);
                                case TBool:
                                    var1134 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float> = power4;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            var1134 = trR1_var15[0];
                                        } else {
                                            var trR1_var41: Float = trR1_var15[0];
                                            var trR1_var19: Float;
                                            if (trR1_var2 == null) {
                                                trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var51;
                                                trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var trR1_var63: Float = trR1_var41 * trR1_var19;
                                            var1134 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            var1134 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                var1134 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                var1134 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    var1134 = cast(Std.parseInt("0x" + (power4 == null ? null : Std.string(power4)).substr(1, 999)), Int);
                                default:
                                    var1134 = 0.0;
                            }
                        }
                        var var1272: en.mob.S_ProtectorMushroom = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(var1272, item3, var1134 * ratio);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
            this.mushExplose(range);
            var var1278: String = GetText.inlineL113(Lang.t, "Pourquoi ?", null);
            this.popText(var1278, 11141120);
            Achievements.setAchievement(EAchievement.FEAT_EXPLODE_MUSHROOM_BOI);
            var parent2: en.Hero = (cast this.parent : en.Hero);
            var var1289: Bool;
            if (parent2 != null) {
                var parent3: en.Hero = (cast this.parent : en.Hero);
                var1289 = parent3.life > 0 && !parent3.destroyed;
            } else {
                var1289 = false;
            }
            if (var1289) {
                var cd2: tool.Cooldown = (cast this.parent : en.Hero).cd;
                cd2._setF(778043392, 99999.0 * (cast this.parent : en.Hero).cd.baseFps, false);
            }
            if (this.cd.fastCheck.exists(1556086784)) {
                this.triggerSacrifice();
            }
            return;
        };
    }

    public function mushExplose(range: Float): Void {
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 11141120, range * 24.0 * 1.3, 2.5, 1.5, null);
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, range * 24.0, 11141120, 12277077);
        this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 1);
        this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -1);
        var n: Int = 12;
        var dist: Int = 12;
        for (x in 0...n) {
            var ang: Float;
            ang = Math.PI * 2.0 / n * x;
            var var109: pr.Level;
            var109 = this._level;
            var var114: Float;
            var114 = (this.cx + this.xr) * 24.0;
            var var115: Float;
            var115 = Math.cos(ang);
            var var118: Float;
            var118 = var114 + var115 * dist;
            var var127: Float;
            var127 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var128: Float;
            var128 = Math.sin(ang);
            Splatter.directionalThin(var109, var118, var127 + var128 * dist, ang, 100.0 + Math.random() * 50.0);
            var var147: Float;
            var147 = ang + (0.1 + Math.random() * 0.4) * (Std.random(2) * 2 - 1);
            ang = var147;
            Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + Math.cos(ang) * dist * (1.5 + Math.random() * 0.5), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(ang) * dist * (1.5 + Math.random() * 0.5), ang, 100.0 + Math.random() * 50.0);
        }
        Splatter.explosion(this);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        super.depop();
    }

    public function triggerSacrifice(): Void {
        var var18: String;
        var itemToRemoveKind2: tool.InventItemKind;
        var var21: Bool;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38784) : Array<en.inter.npc.TickPriest>)) {
            e.reactToSacrifice();
        }
        var hero: en.Hero = (cast this.parent : en.Hero);
        var itemToRemove: tool.InventItem = hero.inventory.getByPermanentId(this.item.permanentId);
        if (itemToRemove != null) {
            var itemToRemoveKind: tool.InventItemKind = itemToRemove.kind;
            switch (itemToRemoveKind) {
                case Weapon(enumParam58):
                    var18 = enumParam58;
                case Active(enumParam59):
                    var18 = enumParam59;
                case Talisman(enumParam60):
                    var18 = enumParam60;
                case BagItem(enumParam61):
                    var18 = enumParam61;
                case __D_Passive:
                    var18 = null;
                case Consumable(enumParam62):
                    var18 = enumParam62;
                case PreciousLoot(enumParam63):
                    var18 = enumParam63;
                case Meta(enumParam64):
                    var18 = enumParam64;
                case Perk(enumParam65):
                    var18 = enumParam65;
                case Skin(enumParam66):
                    var18 = enumParam66;
                case Head(enumParam67):
                    var18 = enumParam67;
                case Aspect(enumParam68):
                    var18 = enumParam68;
                case BossRushStatueUnlock(enumParam69):
                    var18 = enumParam69;
            }
            var var19: String = "SpawnFriendlyHardy";
            if (var18 != "SpawnFriendlyHardy") {
                itemToRemoveKind2 = itemToRemove.kind;
                switch (itemToRemoveKind2) {
                    case Weapon(enumParam70):
                        var19 = enumParam70;
                    case Active(enumParam71):
                        var19 = enumParam71;
                    case Talisman(enumParam72):
                        var19 = enumParam72;
                    case BagItem(enumParam73):
                        var19 = enumParam73;
                    case __D_Passive:
                        var19 = null;
                    case Consumable(enumParam74):
                        var19 = enumParam74;
                    case PreciousLoot(enumParam75):
                        var19 = enumParam75;
                    case Meta(enumParam76):
                        var19 = enumParam76;
                    case Perk(enumParam77):
                        var19 = enumParam77;
                    case Skin(enumParam78):
                        var19 = enumParam78;
                    case Head(enumParam79):
                        var19 = enumParam79;
                    case Aspect(enumParam80):
                        var19 = enumParam80;
                    case BossRushStatueUnlock(enumParam81):
                        var19 = enumParam81;
                }
                var21 = var19 == "ExplodeFriendlyHardy";
            } else {
                var21 = true;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            hero.inventory.remove(itemToRemove);
            hero.onEquipedItemsChange(true);
        }
    }

    public override function onBuff(): Void {
        this.giveExplodeOrder();
    }

    public override function onDebuff(): Void {
        this.explosion.prepare(null);
    }

    public function giveExplodeOrder(): Void {
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0 && s != this.chargingSkill) {
                s.interrupt();
            }
        }
        super.unlockAi();
        this._level.fx.wakeUp(this);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1551892480, 99999.0 * this.cd.baseFps, false);
        var length2: Int = this.getDangerousMobs().length;
        if (length2 > 0) {
            if (!this.cd.fastCheck.exists(134217728) && !(0.0 < this.chargingSkill.chargeF)) {
                this.chargingSkill.setTimers(0.1, 0.1, null);
                this.chargingSkill.resetCoolDown();
                this.chargingSkill.prepare(null);
            }
        } else {
            if (this.getJumpingSpot() != null) {
                this.teleJump.prepare(null);
            } else {
                this.explosion.prepare(null);
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.fastCheck.exists(134217728) && e == this.chargingTarget) {
            if (Std.is(this.parent, en.Hero)) {
                (cast this.parent : en.Hero).onInvisibilityBreakingAction();
            }
            if (this.cd.fastCheck.exists(1551892480)) {
                this.explosion.prepare(null);
            } else {
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromHeroItem(this, this.item, this.chargingSkillInf.power);
                tool.atk.AttackUtils.hit(a, e);
                this._level.fx.playEnmAnim("fxPetHardyCharge/fxPetHardyCharge", (this.cx + this.xr) * 24.0 + this.dir * 24 * 0.5, (this.cy + this.yr) * 24.0, this.dir, 0.75, null, null);
                if (a.isSuccess()) {
                    var factor: Float;
                    factor = e.getDiminishingFactor(58, 1, 3, null);
                    var nnFactor: Float;
                    nnFactor = Math.max(0.25, factor);
                    e.bump(cast(this.chargingSkillInf.props.x, Float) * this.dir * nnFactor, cast(this.chargingSkillInf.props.y, Float) * nnFactor, null);
                    e.setAffectS(8, factor * 0.5);
                    var propsPower2: Dynamic;
                    propsPower2 = this.chargingSkillInf.props.power2;
                    var var106: Float;
                    var var45: Float;
                    var rangeRng: libs.Rand = null;
                    var rangeDeterministic: Bool = false;
                    if (propsPower2 == null) {
                        var106 = 0.0;
                    } else {
                        switch (Type.typeof(propsPower2)) {
                            case TInt, TFloat:
                                var106 = cast(propsPower2, Float);
                            case TBool:
                                var106 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var range: Array<Float> = propsPower2;
                                if (range.length == 1) {
                                    if (rangeDeterministic || Cdb.NO_RANDOM) {
                                        var106 = range[0];
                                    } else {
                                        var first: Float = range[0];
                                        var spread: Float;
                                        if (rangeRng == null) {
                                            spread = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            spread = 0.9 + rangeRng.rand() * 0.20000000000000007;
                                        }
                                        var scaled: Float = first * spread;
                                        var rounded: Float = (Type.typeof(range[0]) == Type.ValueType.TInt ? Std.int((scaled > 0.0 ? scaled + 0.5 : (scaled < 0.0 ? scaled - 0.5 : 0.0))) : scaled);
                                        var106 = rounded;
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        var106 = (range[0] + range[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var low: Float = range[0];
                                            var high: Float = range[1];
                                            var106 = low + Math.random() * (high - low);
                                        } else {
                                            var low2: Float = range[0];
                                            var106 = low2 + rangeRng.rand() * (range[1] - low2);
                                        }
                                    }
                                }
                            case TClass(String):
                                var106 = cast(Std.parseInt("0x" + ((propsPower2 == null ? null : Std.string(propsPower2))).substr(1, 999)), Int);
                            default:
                                var106 = 0.0;
                        }
                    }
                    var tierF: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                    e.setAffectS(104, 0.66, Const.scaleHeroValueToTier(var106, Std.int(tierF)) * (1.0 + this.item.getDamageBonus()) * nnFactor, null);
                    e.cd._setF(1553989632, cast(this.chargingSkillInf.props.delay, Float) * e.cd.baseFps, false);
                }
                this.stopCharging();
            }
        }
    }

    public override function onTeleJumpEnd(): Void {
        if (this.cd.fastCheck.exists(1551892480) && this.getDangerousMobs().length == 0) {
            this.explosion.prepare(null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(230686720) && !this.cd.fastCheck.exists(1551892480)) {
            this.giveExplodeOrder();
        }
    }

    public override function behaviourAi(): Void {
        if (this.parent.life <= 0 || this.cd.fastCheck.exists(73400320) || this.explosion.chargeF > 0.0 || this.chargingSkill.chargeF > 0.0) {
            return;
        }
        var var48: Bool;
        if (this.cd.fastCheck.exists(134217728)) {
            var var41: Bool;
            if (this.parent.affects[48].length <= 0 && this.chargingTarget != null) {
                var chargingTarget2: en.Mob;
                chargingTarget2 = this.chargingTarget;
                var41 = !(chargingTarget2.life > 0 && !chargingTarget2.destroyed);
            } else {
                var41 = true;
            }
            var48 = var41 || this.chargingTarget.get_pf() != super.get_pf() || !this.move.goto(this.chargingTarget.cx, this.chargingTarget.cy);
        } else {
            var48 = false;
        }
        if (var48) {
            this.stopCharging();
        } else {
            if (this.parent.get_pf() != null && this.parent.get_pf() != super.get_pf() && !this.cd.fastCheck.exists(1551892480)) {
                this.teleJump.prepare(null);
            } else {
                if (super.get_pf() != null) {
                    if (this.cd != null && this.cd.fastCheck.exists(46137344) || this.life <= 0 || this.destroyed || super.aiLocked()) {
                        if (this.shouldFollowParent()) {
                            this.followParent();
                        }
                    } else {
                        if (this.affects[23].length <= 0) {
                            if (!this.cd.fastCheck.exists(134217728)) {
                                var length2: Int;
                                length2 = this.getDangerousMobs().length;
                                if (length2 > 0 && this.chargingSkill.canUse()) {
                                    this.chargingSkill.prepare(null);
                                } else {
                                    if (this.cd.fastCheck.exists(1551892480)) {
                                        this.explosion.prepare(null);
                                    } else {
                                        if (this.shouldFollowParent()) {
                                            this.followParent();
                                        }
                                    }
                                }
                            }
                        } else {
                            if (this.shouldFollowParent()) {
                                this.followParent();
                            }
                        }
                    }
                }
            }
        }
    }

    public override function shouldFollowParent(): Bool {
        if (super.shouldFollowParent()) {
            return !this.cd.fastCheck.exists(1551892480);
        }
        return false;
    }

    public function followParent(): Void {
        var targetX: Int = this.parent.cx + this.parent.dir * Std.int(this.followDistance * 2 / 3.0);
        var pf: Platform = super.get_pf();
        var pfEndXR: Int = pf.left + pf.wid - 1;
        var pfEndXL: Int = super.get_pf().left;
        while ((pfEndXR < targetX || targetX < pfEndXL) && targetX != this.parent.cx) {
            targetX -= this.parent.dir;
        }
        this.move.goto(targetX, super.get_pf().walkY);
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var2: Null<Float> = (this.cd.fastCheck.exists(134217728) ? this.chargingSkillInf.props.speed : super.moveSpeedDistMul());
        return moveSpeedMul * cast(var2, Float);
    }

    public function stopCharging(): Void {
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 0 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 2 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 3 * 5, (this.cy + this.yr) * 24.0, this.dir);
        }
        if (this.cd.fastCheck.exists(134217728)) {
            super.lockAiS(this.chargingSkillInf.lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(780140544, this.chargingSkillInf.lockAiAfter * this.cd.baseFps, false);
        }
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(134217728);
        this.chargingSkill.interrupt();
        this.chargingSkill.startCooldown(null);
        if (this.cd.fastCheck.exists(1551892480)) {
            this.explosion.prepare(null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "charging" && !(0.0 < this.chargingSkill.chargeF)) {
            this.stopCharging();
        }
    }

    public override function canApplyRepelling(): Bool {
        if (!this.cd.fastCheck.exists(134217728)) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public override function postUpdate(): Void {
        var anim: AnimManager = this.spr.get_anim();
        var var4: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        if (var4 == "charge" && !this.cd._hasSetF(987758592, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function noPetReaction(): Void {
        var var25: String = GetText.inlineL113(Lang.t, "U30_HARDY_NOPAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var25, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var var18: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var18 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var var25: String = GetText.inlineL113(Lang.t, "U30_HARDY_PAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var25, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var var18: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, var18 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getCLID(): Int {
        return en.mob.S_ProtectorMushroom.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        var var3: hl.NativeArray<String> = new hl.NativeArray<String>(4);
        var langT: GetText = Lang.t;
        var3[0] = GetText.inlineL113(langT, "Pourquoi ?", null);
        var langT2: GetText = Lang.t;
        var3[1] = GetText.inlineL113(langT2, "Bien maman !", null);
        var langT3: GetText = Lang.t;
        var3[2] = GetText.inlineL113(langT3, "Je voulais pas...", null);
        var langT4: GetText = Lang.t;
        var3[3] = GetText.inlineL113(langT4, "Aaah !", null);
        this.explosionTexts = cast hl.types.ArrayObj.alloc(var3);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_ProtectorMushroom.__eclids;
    }
}
