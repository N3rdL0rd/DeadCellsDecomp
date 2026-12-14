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
    public static var __eclids: Array<Int> = [8604, 35936, 32068, 38538];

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
        super.setAffectS(5, 99999.0, 0.0, null);
        this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
        this.canBePet = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem): en.mob.S_ProtectorMushroom {
        var e: en.mob.S_ProtectorMushroom = new en.mob.S_ProtectorMushroom(lvl, x, y, dmgTier, lifeTier, parent, item);
        e.init();
        return e;
    }

    public override function getDepopSound(): hxd.res.Sound {
        return (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function getUseSound(): hxd.res.Sound {
        return (cast hxd.Res.get_loader().loadCache("sfx/active/active_mushroom_use.wav", hxd.res.Sound) : hxd.res.Sound);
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
        } else {
            return false;
        }
        return var7 / this.cd.baseFps >= 0.1;
    }, true, null);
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
        if (this._level != null) {
            if (this._level == null) {
                get3 = null;
            } else {
                get3 = this._level.map;
            }
            if (get3 != null) {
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        var var8: Float;
        var var7: Bool;
        var var20: Array<Dynamic>;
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
            var20 = this.affects[8];
        } else {
            return true;
        }
        return var20.length > 0 && this.getHighestAffectDurationS(8) > 0.15;
    }, true, null);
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
        if (this._level != null) {
            if (this._level == null) {
                get3 = null;
            } else {
                get3 = this._level.map;
            }
            if (get3 != null) {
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
        this.spr.get_anim().registerStateAnim("charge", 5, 1.5, () -> this.cd.fastCheck.exists(134217728), true, null);
        this.spr.get_anim().registerStateAnim("run", 1, 1.1, () -> this.isWalking(), true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
    }

    public override function getJumpingSpot(): { var x: Int; var y: Int; } {
        var pts: Array<{ var x: Int; var y: Int; }>;
        var var13: Array<en.Mob>;
        var var21: Float;
        var var56: Float;
        var var63: Float;
        var var76: Float;
        var var29: Bool;
        var var15: Array<{ var x: Int; var y: Int; }>;
        var item2: { var x: Int; var y: Int; };
        var viewport2: Viewport;
        var var114: Float;
        var var127: Float;
        var var135: Bool;
        var var138: tool.DecisionHelper.DecisionElement;
        var var155: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item3: { var x: Int; var y: Int; };
        var var43: LevelMap;
        var var176: Platform;
        var var180: Float;
        var var184: Array<en.Mob>;
        var item4: { var x: Int; var y: Int; };
        var var223: Float;
        var var231: Float;
        var var235: Float;
        var var239: Float;
        var var242: tool.DecisionHelper.DecisionElement;
        var var274: tool.DecisionHelper.DecisionElement;
        var room: Room;
        var var284: LevelMap;
        if (this.cd.fastCheck.exists(1551892480)) {
            pts = ([] : Array<{ var x: Int; var y: Int; }>);
            var13 = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
        } else {
            return super.getJumpingSpot();
        }
        for (e in var13) {
            if (e._team != this.parent._team && e.get_pf() != null) {
                if (e == null) {
                    var21 = 99999.0;
                } else {
                    if (e == null) {
                        var56 = 99999.0;
                    } else {
                        var63 = this.cx + this.xr - (e.cx + e.xr);
                        var76 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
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
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pts : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var96 in 0...dhElementsCount) {
            if (!dh.all[var96].out) {
                item2 = dh.all[var96].item;
                viewport2 = this._level.viewport;
                var114 = item2.x * 24 - viewport2.x;
                if (((viewport2.wid >> 1) + 100 : Float) >= (var114 < 0.0 ? -var114 : var114)) {
                    var127 = item2.y * 24 - viewport2.y;
                    var135 = (var127 < 0.0 ? -var127 : var127) <= ((viewport2.hei >> 1) + 100 : Float);
                } else {
                    var135 = false;
                }
                var138 = dh.all[var96];
                var138.score += (var135 ? 100.0 : 0.0);
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var146 in 0...dhElementsCount2) {
            if (!dh.all[var146].out) {
                var155 = dh.all[var146];
                score2 = var155.score;
                item3 = dh.all[var146].item;
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                var176 = var43.platformGrid[item3.x + (item3.y + 1) * var43.wid];
                if (var176 == null) {
                    var180 = 0.0;
                } else {
                    var184 = ([] : Array<en.Mob>);
                    for (var16 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                        if (var16.get_pf() == var176) {
                            var184.push(var16);
                        }
                    }
                    var180 = var184.length * 10.0 / var176.wid;
                }
                var155.score = score2 + var180;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var206 in 0...dhElementsCount3) {
            if (!dh.all[var206].out) {
                item4 = dh.all[var206].item;
                var223 = this.cx + this.xr;
                var231 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var235 = item4.x + 0.5;
                var239 = item4.y + 0.5;
                var242 = dh.all[var206];
                var242.score += -Math.sqrt((var223 - var235) * (var223 - var235) + (var231 - var239) * (var231 - var239));
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var258 in 0...dhElementsCount4) {
            if (!dh.all[var258].out) {
                dh.all[var258].item;
                var274 = dh.all[var258];
                var274.score += Math.random();
            }
        }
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

    public function getDangerousMobs(): Array<en.Mob> {
        var var11: tool.Team.TeamMobIterator;
        var var33: tool.Team;
        var e: en.Mob;
        var var20: Float;
        var var75: Float;
        var var82: Float;
        var var95: Float;
        var var28: Bool;
        var var106: tool.Team.TeamMobIterator;
        var var107: tool.Team;
        var parent4: Entity;
        var var158: Float;
        var var160: Float;
        var var170: Float;
        var var185: Float;
        var var195: Bool;
        var ret: Array<en.Mob> = ([] : Array<en.Mob>);
        if (this.cd.fastCheck.exists(1551892480)) {
            var parent2: Entity = this.parent;
            if (parent2._team == null) {
                var11 = null;
            } else {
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
                    if (e.get_pf() == super.get_pf() && e.life > 0 && !e.destroyed) {
                        if (e.affects[5].length <= 0) {
                            if (e.affects[76].length <= 0 && this.parent.isOpponent(e)) {
                                if (e == null) {
                                    var20 = 99999.0;
                                } else {
                                    if (e == null) {
                                        var75 = 99999.0;
                                    } else {
                                        var82 = this.cx + this.xr - (e.cx + e.xr);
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
            if (parent3._team == null) {
                var106 = null;
            } else {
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
                    if (e.get_pf() == super.get_pf() && e.life > 0 && !e.destroyed) {
                        if (e.affects[5].length <= 0) {
                            if (e.affects[76].length <= 0 && this.parent.isOpponent(e)) {
                                parent4 = this.parent;
                                if (parent4 == null) {
                                    var158 = 99999.0;
                                } else {
                                    if (parent4 == null) {
                                        var160 = 99999.0;
                                    } else {
                                        var170 = e.cx + e.xr - (parent4.cx + parent4.xr);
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
        var var56: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item2: en.Mob;
        var parent2: Entity;
        var var21: Float;
        var var67: Float;
        var var74: Float;
        var var87: Float;
        var var92: Float;
        var var94: Float;
        var var96: Float;
        var var108: Float;
        var var125: Float;
        var var144: tool.DecisionHelper.DecisionElement;
        var var170: tool.DecisionHelper.DecisionElement;
        var var197: tool.DecisionHelper.DecisionElement;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.getDangerousMobs() : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var8 in 0...dhElementsCount) {
            if (!dh.all[var8].out) {
                var56 = dh.all[var8];
                score2 = var56.score;
                item2 = dh.all[var8].item;
                if (this.cd.fastCheck.exists(1551892480)) {
                    parent2 = this.parent;
                    if (item2 == null) {
                        var21 = 99999.0;
                    } else {
                        if (item2 == null) {
                            var67 = 99999.0;
                        } else {
                            var74 = parent2.cx + parent2.xr - (item2.cx + item2.xr);
                            var87 = parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei - (item2.cy + item2.yr - 0.020833333333333332 * item2.hei);
                            var67 = var74 * var74 + var87 * var87;
                        }
                        var21 = Math.sqrt(var67);
                    }
                    var92 = -var21;
                } else {
                    if (item2 == null) {
                        var94 = 99999.0;
                    } else {
                        if (item2 == null) {
                            var96 = 99999.0;
                        } else {
                            var108 = this.cx + this.xr - (item2.cx + item2.xr);
                            var125 = this.cy + this.yr - 0.020833333333333332 * this.hei - (item2.cy + item2.yr - 0.020833333333333332 * item2.hei);
                            var96 = var108 * var108 + var125 * var125;
                        }
                        var94 = Math.sqrt(var96);
                    }
                    var92 = -var94;
                }
                var56.score = score2 + var92 * 10.0;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var135 in 0...dhElementsCount2) {
            if (!dh.all[var135].out) {
                var144 = dh.all[var135];
                var144.score += ((dh.all[var135].item : en.Mob).aTarget == this.parent ? 3.0 : 0.0);
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var161 in 0...dhElementsCount3) {
            if (!dh.all[var161].out) {
                var170 = dh.all[var161];
                var170.score += ((dh.all[var161].item : en.Mob).isFacing(this.parent) ? 2.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var188 in 0...dhElementsCount4) {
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
        this.chargingSkill.playChargeSfx(null, null, false, 0.0, null);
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
                var30 = ((arg0ChargingTarget.cx + arg0ChargingTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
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
            if (get2 == null || var57 >= get2.frames || !false) {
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
            this.chargingSkill.playReleaseSfx(null, null, false, 0.0, null);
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
        var var5: Float;
        var var36: Float;
        var var42: Float;
        var var55: Float;
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd3: tool.Cooldown;
        var var112: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var arg0Parent: Entity = this.parent;
        if (arg0Parent == null) {
            var5 = 99999.0;
        } else {
            if (arg0Parent == null) {
                var36 = 99999.0;
            } else {
                var42 = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                var55 = this.cy + this.yr - 0.020833333333333332 * this.hei - (arg0Parent.cy + arg0Parent.yr - 0.020833333333333332 * arg0Parent.hei);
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
            if (get2 == null || var76 >= get2.frames) {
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
            var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(494927872);
            if (get3 != null) {
                arg0Cd2.cdList.remove(get3);
                get3.frames = 0.0;
                arg0Cd2.fastCheck.remove(get3.k);
            }
            this.tailUpdate = () -> {
        if (this.cd.fastCheck.exists(377487360) && !this.cd.fastCheck.exists(494927872)) {
            var fx2: Fx = this._level.fx;
            var var25: Float = 0.1 + 0.9 * this.cd._getRatio(377487360);
            fx2.tailLine(this, flesh12, var25, 0.5, null);
            return;
        }
        return;
        };
            if (this.sacrifice) {
                arg0Cd3 = this.cd;
                var112 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = arg0Cd3.fastCheck.get(1556086784);
                if (get4 == null || var112 >= get4.frames || !false) {
                    if (var112 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            arg0Cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            arg0Cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var112;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1556086784, var112);
                            arg0Cd3.fastCheck.set(1556086784, cdInst2);
                            arg0Cd3.cdList.push(cdInst2);
                        }
                    }
                }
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
        var target: tool.Team.TeamIterator;
        var var118: Float;
        var var119: Float;
        var var121: en.mob.S_ProtectorMushroom;
        var cx3: Int;
        var cx2: Float;
        var var122: en.mob.S_ProtectorMushroom;
        var xr2: Float;
        var var123: Float;
        var target1Cx: Int;
        var target1Cx2: Float;
        var target1Xr: Float;
        var var127: Float;
        var var128: en.mob.S_ProtectorMushroom;
        var cy2: Int;
        var cy3: Float;
        var var131: en.mob.S_ProtectorMushroom;
        var yr2: Float;
        var var133: Float;
        var var134: en.mob.S_ProtectorMushroom;
        var hei2: Float;
        var var136: Float;
        var target1Cy2: Int;
        var target1Cy3: Float;
        var target1Yr: Float;
        var var140: Float;
        var target1Hei: Float;
        var var142: Float;
        var var150: en.mob.S_ProtectorMushroom;
        var var12: Entity;
        var is2: Bool;
        var var27: Bool;
        var var153: en.mob.S_ProtectorMushroom;
        var var24: LevelMap;
        var target1Cx3: Int;
        var target1Cy: Int;
        var wid2: Int;
        var var168: en.mob.S_ProtectorMushroom;
        var target1Cx4: Int;
        var var171: Int;
        var target1Cy4: Int;
        var sightCheckCase2: Bool;
        var var173: en.mob.S_ProtectorMushroom;
        var target1Cx5: Int;
        var var176: Int;
        var target1Cy5: Int;
        var var181: Bool;
        var var182: Bool;
        var var183: en.mob.S_ProtectorMushroom;
        var cx4: Int;
        var cx5: Float;
        var var186: en.mob.S_ProtectorMushroom;
        var xr3: Float;
        var var193: Int;
        var var194: en.mob.S_ProtectorMushroom;
        var cy4: Int;
        var cy5: Float;
        var var197: en.mob.S_ProtectorMushroom;
        var yr3: Float;
        var var201: Float;
        var var202: en.mob.S_ProtectorMushroom;
        var hei3: Float;
        var var209: Int;
        var target1Cx6: Int;
        var target1Cx7: Float;
        var target1Xr2: Float;
        var var218: Int;
        var target1Cy6: Int;
        var target1Cy7: Float;
        var target1Yr2: Float;
        var var224: Float;
        var target1Hei3: Float;
        var var231: Int;
        var var232: Int;
        var var37: Int;
        var var38: Int;
        var var39: Int;
        var var234: LevelMap;
        var wid3: Int;
        var var253: Bool;
        var wid5: Int;
        var var30: LevelMap;
        var var272: Array<Int>;
        var var273: Int;
        var var275: Int;
        var var277: Int;
        var var45: Bool;
        var var320: LevelMap;
        var var322: Int;
        var wid6: Int;
        var var325: Int;
        var var48: Bool;
        var fastSpots2: Array<Dynamic>;
        var var49: SpotFlags;
        var var330: Int;
        var var336: LevelMap;
        var wid7: Int;
        var var358: Bool;
        var wid8: Int;
        var var43: LevelMap;
        var var377: Array<Int>;
        var var378: Int;
        var var380: Int;
        var var382: Int;
        var var52: Bool;
        var var427: LevelMap;
        var var429: Int;
        var wid9: Int;
        var var432: Int;
        var var53: Bool;
        var fastSpots3: Array<Dynamic>;
        var var437: SpotFlags;
        var var441: Int;
        var var446: Bool;
        var var449: Int;
        var var450: Int;
        var var452: Int;
        var var454: Int;
        var var455: Bool;
        var var456: Int;
        var var457: Int;
        var var458: Int;
        var var459: Int;
        var var461: Int;
        var var465: Int;
        var var57: Int;
        var var58: Int;
        var var466: Bool;
        var var60: Int;
        var var469: LevelMap;
        var wid4: Int;
        var var488: Bool;
        var wid10: Int;
        var var502: LevelMap;
        var var508: Array<Int>;
        var var509: Int;
        var var511: Int;
        var var513: Int;
        var var66: Bool;
        var var556: LevelMap;
        var var558: Int;
        var wid11: Int;
        var var561: Int;
        var var68: Bool;
        var fastSpots4: Array<Dynamic>;
        var var566: SpotFlags;
        var var570: Int;
        var var576: Int;
        var var582: Int;
        var var585: LevelMap;
        var wid12: Int;
        var var607: Bool;
        var wid13: Int;
        var var621: LevelMap;
        var var627: Array<Int>;
        var var628: Int;
        var var630: Int;
        var var632: Int;
        var var676: Bool;
        var var678: LevelMap;
        var var680: Int;
        var wid14: Int;
        var var683: Int;
        var var686: Bool;
        var fastSpots5: Array<Dynamic>;
        var var689: SpotFlags;
        var var693: Int;
        var var699: Int;
        var var703: Int;
        var var704: Int;
        var var705: Int;
        var var706: Int;
        var var707: en.mob.S_ProtectorMushroom;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var711: Int;
        var var712: Int;
        var var714: Int;
        var var716: Int;
        var var717: Bool;
        var var718: Int;
        var var719: Int;
        var var720: Int;
        var var721: Int;
        var var725: Int;
        var var729: Int;
        var var730: Int;
        var var731: Int;
        var var732: Bool;
        var var735: Int;
        var var737: Bool;
        var var739: Int;
        var var745: Int;
        var var747: Bool;
        var var749: Int;
        var var755: Float;
        var var757: Float;
        var var759: en.mob.S_ProtectorMushroom;
        var cx6: Int;
        var cx7: Float;
        var var762: en.mob.S_ProtectorMushroom;
        var xr4: Float;
        var var764: Float;
        var target1Cx8: Int;
        var target1Cx9: Float;
        var target1Xr3: Float;
        var var769: Float;
        var var770: en.mob.S_ProtectorMushroom;
        var cy6: Int;
        var cy7: Float;
        var var773: en.mob.S_ProtectorMushroom;
        var yr4: Float;
        var var775: Float;
        var var776: en.mob.S_ProtectorMushroom;
        var hei4: Float;
        var var779: Float;
        var target1Cy8: Int;
        var target1Cy9: Float;
        var target1Yr3: Float;
        var var783: Float;
        var target1Hei2: Float;
        var var785: Float;
        var dc: Float;
        var ratio: Float;
        var var812: Float;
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
        var atk: tool.atk.AttackData;
        var var943: Int;
        var var944: en.mob.S_ProtectorMushroom;
        var cx8: Int;
        var cx9: Float;
        var var947: en.mob.S_ProtectorMushroom;
        var xr5: Float;
        var var949: Float;
        var target1Cx10: Int;
        var target1Cx11: Float;
        var target1Xr4: Float;
        var var1002: Bool;
        var var1036: Float;
        var var1038: Float;
        var var1040: en.mob.S_ProtectorMushroom;
        var cx10: Int;
        var cx11: Float;
        var var1043: en.mob.S_ProtectorMushroom;
        var xr6: Float;
        var var1045: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var1050: Float;
        var var1051: en.mob.S_ProtectorMushroom;
        var cy8: Int;
        var cy9: Float;
        var var1054: en.mob.S_ProtectorMushroom;
        var yr5: Float;
        var var1056: Float;
        var var1057: en.mob.S_ProtectorMushroom;
        var hei5: Float;
        var var1060: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var1064: Float;
        var entityHei: Float;
        var var1067: Float;
        var var1074: Float;
        var var1076: Float;
        var var1078: en.mob.S_ProtectorMushroom;
        var cx12: Int;
        var cx13: Float;
        var var1081: en.mob.S_ProtectorMushroom;
        var xr7: Float;
        var var1083: Float;
        var entityCx3: Int;
        var entityCx4: Float;
        var entityXr2: Float;
        var var1088: Float;
        var var1089: en.mob.S_ProtectorMushroom;
        var cy10: Int;
        var cy11: Float;
        var var1092: en.mob.S_ProtectorMushroom;
        var yr6: Float;
        var var1094: Float;
        var var1095: en.mob.S_ProtectorMushroom;
        var hei6: Float;
        var var1098: Float;
        var entityCy3: Int;
        var entityCy4: Float;
        var entityYr2: Float;
        var var1102: Float;
        var entityHei2: Float;
        var var1105: Float;
        var entityRadius: Float;
        var var1114: Float;
        var var1127: en.mob.S_ProtectorMushroom;
        var item3: tool.InventItem;
        var var1129: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var power4: Dynamic;
        var var1134: Float;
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
        var var1272: en.mob.S_ProtectorMushroom;
        var var1289: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var range: Float = inf.radius;
        var fullDist: Int = 3;
        this.hei = 48.0;
        this.radius = 48.0;
        if (this._team == null) {
            target = null;
        } else {
            var var115: tool.Team = this._team;
            target = var115.opponentsIterator.reset(var115);
        }
        while (target.hasNext()) {
            var target1: Entity = target.next();
            if (target1 == null) {
                var118 = 99999.0;
            } else {
                if (target1 == null) {
                    var119 = 99999.0;
                } else {
                    var121 = this;
                    cx3 = var121.cx;
                    cx2 = var121.cx;
                    var122 = this;
                    xr2 = var122.xr;
                    var123 = cx2 + var122.xr;
                    target1Cx = target1.cx;
                    target1Cx2 = target1.cx;
                    target1Xr = target1.xr;
                    var127 = var123 - (target1Cx2 + target1.xr);
                    var128 = this;
                    cy2 = var128.cy;
                    cy3 = var128.cy;
                    var131 = this;
                    yr2 = var131.yr;
                    var133 = cy3 + var131.yr;
                    var134 = this;
                    hei2 = var134.hei;
                    var136 = var133 - 0.020833333333333332 * var134.hei;
                    target1Cy2 = target1.cy;
                    target1Cy3 = target1.cy;
                    target1Yr = target1.yr;
                    var140 = target1Cy3 + target1.yr;
                    target1Hei = target1.hei;
                    var142 = var140 - 0.020833333333333332 * target1.hei;
                    var119 = var127 * var127 + (var136 - var142) * (var136 - var142);
                }
                var118 = Math.sqrt(var119);
            }
            if (range >= var118) {
                var var148: en.mob.S_ProtectorMushroom = this;
                var target1CanBeHitBy: Bool = target1.canBeHitBy(var148);
                if (target1CanBeHitBy) {
                    var150 = this;
                    var12 = var150;
                    is2 = Std.is(target1, en.inter.Door);
                    if (!is2 && !Std.is(target1, en.active.EtheralDoorSocle)) {
                        var27 = false;
                    } else {
                        var153 = this;
                        if (var153._level == null) {
                            var24 = null;
                        } else {
                            var24 = this._level.map;
                        }
                        target1Cx3 = target1.cx;
                        target1Cy = target1.cy;
                        if (target1Cx3 >= 0 && target1Cx3 < var24.wid && target1Cy >= 0 && target1Cy < var24.hei) {
                            wid2 = var24.wid;
                            var27 = var24.collisions[target1Cx3 + target1Cy * var24.wid] & 1 != 0;
                        } else {
                            var27 = true;
                        }
                    }
                    if (var27) {
                        var168 = this;
                        target1Cx4 = target1.cx;
                        var171 = target1.cx - 1;
                        target1Cy4 = target1.cy;
                        sightCheckCase2 = var168.sightCheckCase(var171, target1.cy, false, null);
                        if (!sightCheckCase2) {
                            var173 = this;
                            target1Cx5 = target1.cx;
                            var176 = target1.cx + 1;
                            target1Cy5 = target1.cy;
                            var181 = var173.sightCheckCase(var176, target1.cy, false, null);
                        } else {
                            var181 = true;
                        }
                        var182 = var181;
                    } else {
                        var183 = this;
                        cx4 = var183.cx;
                        cx5 = var183.cx;
                        var186 = this;
                        xr3 = var186.xr;
                        var193 = Std.int((cx5 + var186.xr) * 24.0 / 24.0);
                        var194 = this;
                        cy4 = var194.cy;
                        cy5 = var194.cy;
                        var197 = this;
                        yr3 = var197.yr;
                        var201 = (cy5 + var197.yr) * 24.0;
                        var202 = this;
                        hei3 = var202.hei;
                        var209 = Std.int((var201 - var202.hei * 0.5) / 24.0);
                        target1Cx6 = target1.cx;
                        target1Cx7 = target1.cx;
                        target1Xr2 = target1.xr;
                        var218 = Std.int((target1Cx7 + target1.xr) * 24.0 / 24.0);
                        target1Cy6 = target1.cy;
                        target1Cy7 = target1.cy;
                        target1Yr2 = target1.yr;
                        var224 = (target1Cy7 + target1.yr) * 24.0;
                        target1Hei3 = target1.hei;
                        var231 = Std.int((var224 - target1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var232 = var193;
                            var37 = var209;
                            var38 = var218;
                            var39 = var231;
                            if (var12._level == null) {
                                var234 = null;
                            } else {
                                var234 = var12._level.map;
                            }
                            if (var193 >= 0 && var193 < var234.wid && var209 >= 0 && var209 < var234.hei) {
                                if (var193 >= 0 && var193 < var234.wid && var209 >= 0 && var209 < var234.hei) {
                                    wid3 = var234.wid;
                                    var253 = var234.collisions[var193 + var209 * var234.wid] & 1 != 0;
                                } else {
                                    var253 = true;
                                }
                                if (var253) {
                                    wid5 = var234.wid;
                                    if (var234.collisions[var193 + var209 * var234.wid] & 4 == 0) {
                                        if (var12._level == null) {
                                            var30 = null;
                                        } else {
                                            var30 = var12._level.map;
                                        }
                                        if (var193 >= 0 && var193 < var30.wid && var209 >= 0 && var209 < var30.hei) {
                                            var272 = var30.collisions;
                                            var273 = var30.wid;
                                            var275 = var193 + var209 * var273;
                                            var277 = var272[var275];
                                            if (var277 & 8 != 0) {
                                                if (var193 < 0 || var193 >= var30.wid || var209 + 1 < 0 || var209 + 1 >= var30.hei || var30.collisions[var193 + (var209 + 1) * var30.wid] & 1 != 0) {
                                                    var45 = var193 >= 0 && var193 < var30.wid && var209 - 1 >= 0 && var209 - 1 < var30.hei && var30.collisions[var193 + (var209 - 1) * var30.wid] & 512 != 0;
                                                } else {
                                                    var45 = true;
                                                }
                                            } else {
                                                var45 = false;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = true;
                                }
                            } else {
                                if (var12._level == null) {
                                    var30 = null;
                                } else {
                                    var30 = var12._level.map;
                                }
                                if (var193 >= 0 && var193 < var30.wid && var209 >= 0 && var209 < var30.hei) {
                                    var272 = var30.collisions;
                                    var273 = var30.wid;
                                    var275 = var193 + var209 * var273;
                                    var277 = var272[var275];
                                    if (var277 & 8 != 0) {
                                        if (var193 < 0 || var193 >= var30.wid || var209 + 1 < 0 || var209 + 1 >= var30.hei || var30.collisions[var193 + (var209 + 1) * var30.wid] & 1 != 0) {
                                            var45 = var193 >= 0 && var193 < var30.wid && var209 - 1 >= 0 && var209 - 1 < var30.hei && var30.collisions[var193 + (var209 - 1) * var30.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            }
                            if (!var45) {
                                if (var12._level == null) {
                                    var320 = null;
                                } else {
                                    var320 = var12._level.map;
                                }
                                var322 = cast(null, Int);
                                wid6 = var320.wid;
                                var325 = var193 + var209 * var320.wid;
                                if (var325 >= var320.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    fastSpots2 = var320.fastSpots;
                                    var49 = var320.fastSpots[var325];
                                    if (var49 != null) {
                                        if (var322 > 31) {
                                            var330 = var49.high;
                                        } else {
                                            var330 = var49.low;
                                        }
                                        var48 = var330 & 1 << var322 != 0;
                                    } else {
                                        var48 = false;
                                    }
                                }
                            } else {
                                var48 = true;
                            }
                            if (var48) {
                                if (var12._level == null) {
                                    var336 = null;
                                } else {
                                    var336 = var12._level.map;
                                }
                                if (var218 >= 0 && var218 < var336.wid && var231 >= 0 && var231 < var336.hei) {
                                    if (var218 >= 0 && var218 < var336.wid && var231 >= 0 && var231 < var336.hei) {
                                        wid7 = var336.wid;
                                        var358 = var336.collisions[var218 + var231 * var336.wid] & 1 != 0;
                                    } else {
                                        var358 = true;
                                    }
                                    if (var358) {
                                        wid8 = var336.wid;
                                        if (var336.collisions[var218 + var231 * var336.wid] & 4 == 0) {
                                            if (var12._level == null) {
                                                var43 = null;
                                            } else {
                                                var43 = var12._level.map;
                                            }
                                            if (var218 >= 0 && var218 < var43.wid && var231 >= 0 && var231 < var43.hei) {
                                                var377 = var43.collisions;
                                                var378 = var43.wid;
                                                var380 = var218 + var231 * var378;
                                                var382 = var377[var380];
                                                if (var382 & 8 != 0) {
                                                    if (var218 < 0 || var218 >= var43.wid || var231 + 1 < 0 || var231 + 1 >= var43.hei || var43.collisions[var218 + (var231 + 1) * var43.wid] & 1 != 0) {
                                                        var52 = var218 >= 0 && var218 < var43.wid && var231 - 1 >= 0 && var231 - 1 < var43.hei && var43.collisions[var218 + (var231 - 1) * var43.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    if (var12._level == null) {
                                        var43 = null;
                                    } else {
                                        var43 = var12._level.map;
                                    }
                                    if (var218 >= 0 && var218 < var43.wid && var231 >= 0 && var231 < var43.hei) {
                                        var377 = var43.collisions;
                                        var378 = var43.wid;
                                        var380 = var218 + var231 * var378;
                                        var382 = var377[var380];
                                        if (var382 & 8 != 0) {
                                            if (var218 < 0 || var218 >= var43.wid || var231 + 1 < 0 || var231 + 1 >= var43.hei || var43.collisions[var218 + (var231 + 1) * var43.wid] & 1 != 0) {
                                                var52 = var218 >= 0 && var218 < var43.wid && var231 - 1 >= 0 && var231 - 1 < var43.hei && var43.collisions[var218 + (var231 - 1) * var43.wid] & 512 != 0;
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                }
                                if (!var52) {
                                    if (var12._level == null) {
                                        var427 = null;
                                    } else {
                                        var427 = var12._level.map;
                                    }
                                    var429 = cast(null, Int);
                                    wid9 = var427.wid;
                                    var432 = var218 + var231 * var427.wid;
                                    if (var432 >= var427.fastSpots.length) {
                                        var53 = false;
                                    } else {
                                        fastSpots3 = var427.fastSpots;
                                        var437 = var427.fastSpots[var432];
                                        if (var437 != null) {
                                            if (var429 > 31) {
                                                var441 = var437.high;
                                            } else {
                                                var441 = var437.low;
                                            }
                                            var53 = var441 & 1 << var429 != 0;
                                        } else {
                                            var53 = false;
                                        }
                                    }
                                } else {
                                    var53 = true;
                                }
                                var446 = !var53;
                            } else {
                                var446 = true;
                            }
                            if (var446) {
                                var182 = false;
                            } else {
                                var449 = var231 - var209;
                                var450 = var218 - var193;
                                var452 = (var449 < 0 ? -var449 : var449);
                                var454 = (var450 < 0 ? -var450 : var450);
                                var455 = var452 > var454;
                                if (var452 > var454) {
                                    var232 = var209;
                                    var37 = var193;
                                    var38 = var231;
                                    var39 = var218;
                                }
                                if (var38 < var232) {
                                    var456 = var232;
                                    var232 = var38;
                                    var38 = var456;
                                    var457 = var37;
                                    var37 = var39;
                                    var39 = var457;
                                }
                                var458 = var38 - var232;
                                var459 = var39 - var37;
                                var461 = Math.floor((var39 - var37 < 0 ? -var459 : var459));
                                var465 = Math.floor(var458 / 2.0);
                                var57 = var37;
                                var58 = (var37 < var39 ? 1 : -1);
                                var466 = true;
                                if (var455) {
                                    var60 = var38 + 1;
                                    for (var467 in var232...var60) {
                                        if (var12._level == null) {
                                            var469 = null;
                                        } else {
                                            var469 = var12._level.map;
                                        }
                                        if (var57 >= 0 && var57 < var469.wid && var467 >= 0 && var467 < var469.hei) {
                                            if (var57 >= 0 && var57 < var469.wid && var467 >= 0 && var467 < var469.hei) {
                                                wid4 = var469.wid;
                                                var488 = var469.collisions[var57 + var467 * var469.wid] & 1 != 0;
                                            } else {
                                                var488 = true;
                                            }
                                            if (var488) {
                                                wid10 = var469.wid;
                                                if (var469.collisions[var57 + var467 * var469.wid] & 4 == 0) {
                                                    if (var12._level == null) {
                                                        var502 = null;
                                                    } else {
                                                        var502 = var12._level.map;
                                                    }
                                                    if (var57 >= 0 && var57 < var502.wid && var467 >= 0 && var467 < var502.hei) {
                                                        var508 = var502.collisions;
                                                        var509 = var502.wid;
                                                        var511 = var57 + var467 * var509;
                                                        var513 = var508[var511];
                                                        if (var513 & 8 != 0) {
                                                            if (var57 < 0 || var57 >= var502.wid || var467 + 1 < 0 || var467 + 1 >= var502.hei || var502.collisions[var57 + (var467 + 1) * var502.wid] & 1 != 0) {
                                                                var66 = var57 >= 0 && var57 < var502.wid && var467 - 1 >= 0 && var467 - 1 < var502.hei && var502.collisions[var57 + (var467 - 1) * var502.wid] & 512 != 0;
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = true;
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            if (var12._level == null) {
                                                var502 = null;
                                            } else {
                                                var502 = var12._level.map;
                                            }
                                            if (var57 >= 0 && var57 < var502.wid && var467 >= 0 && var467 < var502.hei) {
                                                var508 = var502.collisions;
                                                var509 = var502.wid;
                                                var511 = var57 + var467 * var509;
                                                var513 = var508[var511];
                                                if (var513 & 8 != 0) {
                                                    if (var57 < 0 || var57 >= var502.wid || var467 + 1 < 0 || var467 + 1 >= var502.hei || var502.collisions[var57 + (var467 + 1) * var502.wid] & 1 != 0) {
                                                        var66 = var57 >= 0 && var57 < var502.wid && var467 - 1 >= 0 && var467 - 1 < var502.hei && var502.collisions[var57 + (var467 - 1) * var502.wid] & 512 != 0;
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        }
                                        if (!var66) {
                                            if (var12._level == null) {
                                                var556 = null;
                                            } else {
                                                var556 = var12._level.map;
                                            }
                                            var558 = cast(null, Int);
                                            wid11 = var556.wid;
                                            var561 = var57 + var467 * var556.wid;
                                            if (var561 >= var556.fastSpots.length) {
                                                var68 = false;
                                            } else {
                                                fastSpots4 = var556.fastSpots;
                                                var566 = var556.fastSpots[var561];
                                                if (var566 != null) {
                                                    if (var558 > 31) {
                                                        var570 = var566.high;
                                                    } else {
                                                        var570 = var566.low;
                                                    }
                                                    var68 = var570 & 1 << var558 != 0;
                                                } else {
                                                    var68 = false;
                                                }
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                        if (!var68) {
                                            var466 = false;
                                            break;
                                        }
                                        var576 = var465 - var461;
                                        var465 = var576;
                                        if (var576 < 0) {
                                            var57 += var58;
                                            var465 += var458;
                                        }
                                    }
                                } else {
                                    var582 = var38 + 1;
                                    for (var583 in var232...var582) {
                                        if (var12._level == null) {
                                            var585 = null;
                                        } else {
                                            var585 = var12._level.map;
                                        }
                                        if (var583 >= 0 && var583 < var585.wid && var57 >= 0 && var57 < var585.hei) {
                                            if (var583 >= 0 && var583 < var585.wid && var57 >= 0 && var57 < var585.hei) {
                                                wid12 = var585.wid;
                                                var607 = var585.collisions[var583 + var57 * var585.wid] & 1 != 0;
                                            } else {
                                                var607 = true;
                                            }
                                            if (var607) {
                                                wid13 = var585.wid;
                                                if (var585.collisions[var583 + var57 * var585.wid] & 4 == 0) {
                                                    if (var12._level == null) {
                                                        var621 = null;
                                                    } else {
                                                        var621 = var12._level.map;
                                                    }
                                                    if (var583 >= 0 && var583 < var621.wid && var57 >= 0 && var57 < var621.hei) {
                                                        var627 = var621.collisions;
                                                        var628 = var621.wid;
                                                        var630 = var583 + var57 * var628;
                                                        var632 = var627[var630];
                                                        if (var632 & 8 != 0) {
                                                            if (var583 < 0 || var583 >= var621.wid || var57 + 1 < 0 || var57 + 1 >= var621.hei || var621.collisions[var583 + (var57 + 1) * var621.wid] & 1 != 0) {
                                                                var676 = var583 >= 0 && var583 < var621.wid && var57 - 1 >= 0 && var57 - 1 < var621.hei && var621.collisions[var583 + (var57 - 1) * var621.wid] & 512 != 0;
                                                            } else {
                                                                var676 = true;
                                                            }
                                                        } else {
                                                            var676 = false;
                                                        }
                                                    } else {
                                                        var676 = false;
                                                    }
                                                } else {
                                                    var676 = true;
                                                }
                                            } else {
                                                var676 = true;
                                            }
                                        } else {
                                            if (var12._level == null) {
                                                var621 = null;
                                            } else {
                                                var621 = var12._level.map;
                                            }
                                            if (var583 >= 0 && var583 < var621.wid && var57 >= 0 && var57 < var621.hei) {
                                                var627 = var621.collisions;
                                                var628 = var621.wid;
                                                var630 = var583 + var57 * var628;
                                                var632 = var627[var630];
                                                if (var632 & 8 != 0) {
                                                    if (var583 < 0 || var583 >= var621.wid || var57 + 1 < 0 || var57 + 1 >= var621.hei || var621.collisions[var583 + (var57 + 1) * var621.wid] & 1 != 0) {
                                                        var676 = var583 >= 0 && var583 < var621.wid && var57 - 1 >= 0 && var57 - 1 < var621.hei && var621.collisions[var583 + (var57 - 1) * var621.wid] & 512 != 0;
                                                    } else {
                                                        var676 = true;
                                                    }
                                                } else {
                                                    var676 = false;
                                                }
                                            } else {
                                                var676 = false;
                                            }
                                        }
                                        if (!var676) {
                                            if (var12._level == null) {
                                                var678 = null;
                                            } else {
                                                var678 = var12._level.map;
                                            }
                                            var680 = cast(null, Int);
                                            wid14 = var678.wid;
                                            var683 = var583 + var57 * var678.wid;
                                            if (var683 >= var678.fastSpots.length) {
                                                var686 = false;
                                            } else {
                                                fastSpots5 = var678.fastSpots;
                                                var689 = var678.fastSpots[var683];
                                                if (var689 != null) {
                                                    if (var680 > 31) {
                                                        var693 = var689.high;
                                                    } else {
                                                        var693 = var689.low;
                                                    }
                                                    var686 = var693 & 1 << var680 != 0;
                                                } else {
                                                    var686 = false;
                                                }
                                            }
                                        } else {
                                            var686 = true;
                                        }
                                        if (!var686) {
                                            var466 = false;
                                            break;
                                        }
                                        var699 = var465 - var461;
                                        var465 = var699;
                                        if (var699 < 0) {
                                            var57 += var58;
                                            var465 += var458;
                                        }
                                    }
                                }
                                var182 = var466;
                            }
                        } else {
                            var703 = var193;
                            var704 = var209;
                            var705 = var218;
                            var706 = var231;
                            var707 = this;
                            isPositionEmptyWithoutOneWay2 = var707.isPositionEmptyWithoutOneWay;
                            if (isPositionEmptyWithoutOneWay2(var193, var209) && isPositionEmptyWithoutOneWay2(var218, var231)) {
                                var711 = var231 - var209;
                                var712 = var218 - var193;
                                var714 = (var711 < 0 ? -var711 : var711);
                                var716 = (var712 < 0 ? -var712 : var712);
                                var717 = var714 > var716;
                                if (var714 > var716) {
                                    var703 = var209;
                                    var704 = var193;
                                    var705 = var231;
                                    var706 = var218;
                                }
                                if (var705 < var703) {
                                    var718 = var703;
                                    var703 = var705;
                                    var705 = var718;
                                    var719 = var704;
                                    var704 = var706;
                                    var706 = var719;
                                }
                                var720 = var705 - var703;
                                var721 = var706 - var704;
                                var725 = Math.floor((var706 - var704 < 0 ? -var721 : var721));
                                var729 = Math.floor(var720 / 2.0);
                                var730 = var704;
                                var731 = (var704 < var706 ? 1 : -1);
                                var732 = true;
                                if (var717) {
                                    var735 = var705 + 1;
                                    for (var736 in var703...var735) {
                                        var737 = isPositionEmptyWithoutOneWay2(var730, var736);
                                        if (!var737) {
                                            var732 = false;
                                            break;
                                        }
                                        var739 = var729 - var725;
                                        var729 = var739;
                                        if (var739 < 0) {
                                            var730 += var731;
                                            var729 += var720;
                                        }
                                    }
                                } else {
                                    var745 = var705 + 1;
                                    for (var746 in var703...var745) {
                                        var747 = isPositionEmptyWithoutOneWay2(var746, var730);
                                        if (!var747) {
                                            var732 = false;
                                            break;
                                        }
                                        var749 = var729 - var725;
                                        var729 = var749;
                                        if (var749 < 0) {
                                            var730 += var731;
                                            var729 += var720;
                                        }
                                    }
                                }
                                var182 = var732;
                            } else {
                                var182 = false;
                            }
                        }
                    }
                } else {
                    var182 = false;
                }
            } else {
                var182 = false;
            }
            if (var182) {
                if (target1 == null) {
                    var755 = 99999.0;
                } else {
                    if (target1 == null) {
                        var757 = 99999.0;
                    } else {
                        var759 = this;
                        cx6 = var759.cx;
                        cx7 = var759.cx;
                        var762 = this;
                        xr4 = var762.xr;
                        var764 = cx7 + var762.xr;
                        target1Cx8 = target1.cx;
                        target1Cx9 = target1.cx;
                        target1Xr3 = target1.xr;
                        var769 = var764 - (target1Cx9 + target1.xr);
                        var770 = this;
                        cy6 = var770.cy;
                        cy7 = var770.cy;
                        var773 = this;
                        yr4 = var773.yr;
                        var775 = cy7 + var773.yr;
                        var776 = this;
                        hei4 = var776.hei;
                        var779 = var775 - 0.020833333333333332 * var776.hei;
                        target1Cy8 = target1.cy;
                        target1Cy9 = target1.cy;
                        target1Yr3 = target1.yr;
                        var783 = target1Cy9 + target1.yr;
                        target1Hei2 = target1.hei;
                        var785 = var783 - 0.020833333333333332 * target1.hei;
                        var757 = var769 * var769 + (var779 - var785) * (var779 - var785);
                    }
                    var755 = Math.sqrt(var757);
                }
                var target1Radius: Float = target1.radius;
                dc = var755 - target1.radius / 24.0;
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
                if (power3 == null) {
                    var812 = 0.0;
                } else {
                    typeof2 = Type.typeof(power3);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var812 = cast(power3, Float);
                        case TBool:
                            var812 = (cast(power3, Bool) == true ? 1.0 : 0.0);
                        case TClass(var76):
                            if (var76 != hl.types.ArrayBase) {
                                if (var76 != String) {
                                    var812 = 0.0;
                                } else {
                                    if (power3 == null) {
                                        var85 = null;
                                    } else {
                                        var85 = Std.string(power3);
                                    }
                                    var812 = cast(Std.parseInt("0x" + var85.substr(1, 999)), Int);
                                }
                            } else {
                                var79 = power3;
                                if (var79.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var831 = var79[0];
                                        if (null == null) {
                                            var839 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            seed2 = null.seed;
                                            var844 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var844;
                                            var839 = 0.9 + ((Std.int(var844) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var856 = var831 * var839;
                                        typeof3 = Type.typeof(var79[0]);
                                        var83 = Type.ValueType.TInt;
                                        if (typeof3 == var83) {
                                            var869 = Std.int((var856 > 0.0 ? var856 + 0.5 : (var856 < 0.0 ? var856 - 0.5 : 0.0)));
                                        } else {
                                            var869 = var856;
                                        }
                                        var812 = var869;
                                    } else {
                                        var812 = var79[0];
                                    }
                                } else {
                                    if (false) {
                                        var812 = (var79[0] + var79[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var887 = var79[0];
                                            var812 = var887 + Math.random() * (var79[1] - var887);
                                        } else {
                                            var903 = var79[0];
                                            seed3 = null.seed;
                                            var911 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var911;
                                            var812 = var903 + ((Std.int(var911) & 1073741823) : Int) % 10007 / 10007.0 * (var79[1] - var903);
                                        }
                                    }
                                }
                            }
                        default:
                            var812 = 0.0;
                    }
                }
                var var937: en.mob.S_ProtectorMushroom = this;
                atk = tool.atk.AttackUtils.createFromHeroItem(var937, item2, var812 * ratio);
                tool.atk.AttackUtils.hit(atk, target1);
                if (atk.isSuccess()) {
                    if (target1 == null) {
                        var943 = this.dir;
                    } else {
                        var944 = this;
                        cx8 = var944.cx;
                        cx9 = var944.cx;
                        var947 = this;
                        xr5 = var947.xr;
                        var949 = cx9 + var947.xr;
                        target1Cx10 = target1.cx;
                        target1Cx11 = target1.cx;
                        target1Xr4 = target1.xr;
                        var943 = ((target1Cx11 + target1.xr) * 24.0 < var949 * 24.0 ? -1 : 1);
                    }
                    target1.bump(0.5 * var943 * ratio, ratio * -0.5, null);
                }
            }
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_mushroom_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        if (this._level != null) {
            var var96: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var1002 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var1002 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var96 != null) {
                        var1002 = infosFlagsProps.gameplayFlags & 1 << cast(var96, Int) != 0;
                    } else {
                        if (null != null) {
                            var1002 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var1002 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var1002 = false;
        }
        if (var1002) {
            for (entity in this._level.listCurrentQuadElements) {
                if (entity == null) {
                    var1036 = 99999.0;
                } else {
                    if (entity == null) {
                        var1038 = 99999.0;
                    } else {
                        var1040 = this;
                        cx10 = var1040.cx;
                        cx11 = var1040.cx;
                        var1043 = this;
                        xr6 = var1043.xr;
                        var1045 = cx11 + var1043.xr;
                        entityCx = entity.cx;
                        entityCx2 = entity.cx;
                        entityXr = entity.xr;
                        var1050 = var1045 - (entityCx2 + entity.xr);
                        var1051 = this;
                        cy8 = var1051.cy;
                        cy9 = var1051.cy;
                        var1054 = this;
                        yr5 = var1054.yr;
                        var1056 = cy9 + var1054.yr;
                        var1057 = this;
                        hei5 = var1057.hei;
                        var1060 = var1056 - 0.020833333333333332 * var1057.hei;
                        entityCy = entity.cy;
                        entityCy2 = entity.cy;
                        entityYr = entity.yr;
                        var1064 = entityCy2 + entity.yr;
                        entityHei = entity.hei;
                        var1067 = var1064 - 0.020833333333333332 * entity.hei;
                        var1038 = var1050 * var1050 + (var1060 - var1067) * (var1060 - var1067);
                    }
                    var1036 = Math.sqrt(var1038);
                }
                if (range >= var1036) {
                    if (entity == null) {
                        var1074 = 99999.0;
                    } else {
                        if (entity == null) {
                            var1076 = 99999.0;
                        } else {
                            var1078 = this;
                            cx12 = var1078.cx;
                            cx13 = var1078.cx;
                            var1081 = this;
                            xr7 = var1081.xr;
                            var1083 = cx13 + var1081.xr;
                            entityCx3 = entity.cx;
                            entityCx4 = entity.cx;
                            entityXr2 = entity.xr;
                            var1088 = var1083 - (entityCx4 + entity.xr);
                            var1089 = this;
                            cy10 = var1089.cy;
                            cy11 = var1089.cy;
                            var1092 = this;
                            yr6 = var1092.yr;
                            var1094 = cy11 + var1092.yr;
                            var1095 = this;
                            hei6 = var1095.hei;
                            var1098 = var1094 - 0.020833333333333332 * var1095.hei;
                            entityCy3 = entity.cy;
                            entityCy4 = entity.cy;
                            entityYr2 = entity.yr;
                            var1102 = entityCy4 + entity.yr;
                            entityHei2 = entity.hei;
                            var1105 = var1102 - 0.020833333333333332 * entity.hei;
                            var1076 = var1088 * var1088 + (var1098 - var1105) * (var1098 - var1105);
                        }
                        var1074 = Math.sqrt(var1076);
                    }
                    entityRadius = entity.radius;
                    dc = var1074 - entity.radius / 24.0;
                    var1114 = fullDist;
                    if (var1114 >= dc) {
                        ratio = 1.0;
                    } else {
                        ratio = 0.6 + 0.4 * (1.0 - (dc - fullDist) / (inf.radius - fullDist));
                    }
                    var1127 = this;
                    item3 = var1127.item;
                    var1129 = inf;
                    power4 = var1129.power;
                    if (power4 == null) {
                        var1134 = 0.0;
                    } else {
                        typeof4 = Type.typeof(power4);
                        switch (typeof4) {
                            case TInt, TFloat:
                                var1134 = cast(power4, Float);
                            case TBool:
                                var1134 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                            case TClass(var1142):
                                if (var1142 != hl.types.ArrayBase) {
                                    if (var1142 != String) {
                                        var1134 = 0.0;
                                    } else {
                                        if (power4 == null) {
                                            var1263 = null;
                                        } else {
                                            var1263 = Std.string(power4);
                                        }
                                        var1134 = cast(Std.parseInt("0x" + var1263.substr(1, 999)), Int);
                                    }
                                } else {
                                    var1146 = power4;
                                    if (var1146.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var1159 = var1146[0];
                                            if (null == null) {
                                                var1168 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed4 = null.seed;
                                                var1173 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1173;
                                                var1168 = 0.9 + ((Std.int(var1173) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var1186 = var1159 * var1168;
                                            typeof5 = Type.typeof(var1146[0]);
                                            var1195 = Type.ValueType.TInt;
                                            if (typeof5 == var1195) {
                                                var1202 = Std.int((var1186 > 0.0 ? var1186 + 0.5 : (var1186 < 0.0 ? var1186 - 0.5 : 0.0)));
                                            } else {
                                                var1202 = var1186;
                                            }
                                            var1134 = var1202;
                                        } else {
                                            var1134 = var1146[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1134 = (var1146[0] + var1146[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var1220 = var1146[0];
                                                var1134 = var1220 + Math.random() * (var1146[1] - var1220);
                                            } else {
                                                var1236 = var1146[0];
                                                seed5 = null.seed;
                                                var1244 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1244;
                                                var1134 = var1236 + ((Std.int(var1244) & 1073741823) : Int) % 10007 / 10007.0 * (var1146[1] - var1236);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1134 = 0.0;
                        }
                    }
                    var1272 = this;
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
        if (parent2 != null) {
            var parent3: en.Hero = (cast this.parent : en.Hero);
            var1289 = parent3.life > 0 && !parent3.destroyed;
        } else {
            var1289 = false;
        }
        if (var1289) {
            var cd2: tool.Cooldown = (cast this.parent : en.Hero).cd;
            var var1303: Float = Math.ffloor(99999.0 * (cast this.parent : en.Hero).cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(778043392);
            if (get2 == null || var1303 >= get2.frames || !false) {
                if (var1303 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var1303;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(778043392, var1303);
                        cd2.fastCheck.set(778043392, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(1556086784)) {
            this.triggerSacrifice();
        }
        return;
    };
    }

    public function mushExplose(range: Float): Void {
        var ang: Float;
        var var109: pr.Level;
        var var114: Float;
        var var115: Float;
        var var118: Float;
        var var127: Float;
        var var128: Float;
        var var147: Float;
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 11141120, range * 24.0 * 1.3, 2.5, 1.5, null);
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, range * 24.0, 11141120, 12277077);
        this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 1);
        this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -1);
        var n: Int = 12;
        var dist: Int = 12;
        for (x in 0...n) {
            ang = Math.PI * 2.0 / n * x;
            var109 = this._level;
            var114 = (this.cx + this.xr) * 24.0;
            var115 = Math.cos(ang);
            var118 = var114 + var115 * dist;
            var127 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var128 = Math.sin(ang);
            Splatter.directionalThin(var109, var118, var127 + var128 * dist, ang, 100.0 + Math.random() * 50.0);
            var147 = ang + (0.1 + Math.random() * 0.4) * (Std.random(2) * 2 - 1);
            ang = var147;
            Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + Math.cos(ang) * dist * (1.5 + Math.random() * 0.5), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(ang) * dist * (1.5 + Math.random() * 0.5), ang, 100.0 + Math.random() * 50.0);
        }
        Splatter.explosion(this);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        super.depop();
    }

    public function triggerSacrifice(): Void {
        var var18: String = "";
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
        var cdInst: tool.Cooldown.CdInst;
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0 && s != this.chargingSkill) {
                s.interrupt();
            }
        }
        super.unlockAi();
        this._level.fx.wakeUp(this);
        var cd2: tool.Cooldown = this.cd;
        var var33: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1551892480);
        if (get2 == null || var33 >= get2.frames || !false) {
            if (var33 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1551892480, var33);
                    cd2.fastCheck.set(1551892480, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var a: tool.atk.AttackData;
        var factor: Float;
        var nnFactor: Float;
        var propsPower2: Dynamic;
        var var106: Float;
        var typeof2: Type.ValueType;
        var var50: String;
        var var42: Array<Float>;
        var var122: Float;
        var var32: Float;
        var var45: Float;
        var var152: Float;
        var var170: Float;
        var var185: Float;
        var var191: Float;
        var eCd: tool.Cooldown;
        var var246: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onTouch(e);
        if (this.cd.fastCheck.exists(134217728) && e == this.chargingTarget) {
            if (Std.is(this.parent, en.Hero)) {
                (cast this.parent : en.Hero).onInvisibilityBreakingAction();
            }
            if (this.cd.fastCheck.exists(1551892480)) {
                this.explosion.prepare(null);
            } else {
                a = tool.atk.AttackUtils.createFromHeroItem(this, this.item, this.chargingSkillInf.power);
                tool.atk.AttackUtils.hit(a, e);
                this._level.fx.playEnmAnim("fxPetHardyCharge/fxPetHardyCharge", (this.cx + this.xr) * 24.0 + this.dir * 24 * 0.5, (this.cy + this.yr) * 24.0, this.dir, 0.75, null, null);
                if (a.isSuccess()) {
                    factor = e.getDiminishingFactor(58, 1, 3, null);
                    nnFactor = Math.max(0.25, factor);
                    e.bump(cast(this.chargingSkillInf.props.x, Float) * this.dir * nnFactor, cast(this.chargingSkillInf.props.y, Float) * nnFactor, null);
                    e.setAffectS(8, factor * 0.5, 0.0, null);
                    propsPower2 = this.chargingSkillInf.props.power2;
                    if (propsPower2 == null) {
                        var106 = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsPower2);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var106 = cast(propsPower2, Float);
                            case TBool:
                                var106 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(var39):
                                if (var39 != hl.types.ArrayBase) {
                                    if (var39 != String) {
                                        var106 = 0.0;
                                    } else {
                                        if (propsPower2 == null) {
                                            var50 = null;
                                        } else {
                                            var50 = Std.string(propsPower2);
                                        }
                                        var106 = cast(Std.parseInt("0x" + var50.substr(1, 999)), Int);
                                    }
                                } else {
                                    var42 = propsPower2;
                                    if (var42.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var122 = var42[0];
                                            if (null == null) {
                                                var32 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var45 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var45;
                                                var32 = 0.9 + ((Std.int(var45) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var45 = var122 * var32;
                                            if (Type.typeof(var42[0]) == Type.ValueType.TInt) {
                                                var152 = Std.int((var45 > 0.0 ? var45 + 0.5 : (var45 < 0.0 ? var45 - 0.5 : 0.0)));
                                            } else {
                                                var152 = var45;
                                            }
                                            var106 = var152;
                                        } else {
                                            var106 = var42[0];
                                        }
                                    } else {
                                        if (false) {
                                            var106 = (var42[0] + var42[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var170 = var42[0];
                                                var106 = var170 + Math.random() * (var42[1] - var170);
                                            } else {
                                                var185 = var42[0];
                                                var191 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var191;
                                                var106 = var185 + ((Std.int(var191) & 1073741823) : Int) % 10007 / 10007.0 * (var42[1] - var185);
                                            }
                                        }
                                    }
                                }
                            default:
                                var106 = 0.0;
                        }
                    }
                    var45 = Const.scaleHeroValueToTier(var106, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                    var45 *= 1.0 + this.item.getDamageBonus();
                    var45 *= nnFactor;
                    e.setAffectS(104, 0.66, var45, null);
                    eCd = e.cd;
                    var246 = Math.ffloor(cast(this.chargingSkillInf.props.delay, Float) * e.cd.baseFps * 1000.0) / 1000.0;
                    get2 = eCd.fastCheck.get(1553989632);
                    if (get2 == null || var246 >= get2.frames || !false) {
                        if (var246 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                eCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                eCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var246;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1553989632, var246);
                                eCd.fastCheck.set(1553989632, cdInst);
                                eCd.cdList.push(cdInst);
                            }
                        }
                    }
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
        var chargingTarget2: en.Mob;
        var var41: Bool;
        var var48: Bool;
        var length2: Int;
        if (this.parent.life <= 0 || this.cd.fastCheck.exists(73400320) || this.explosion.chargeF > 0.0 || this.chargingSkill.chargeF > 0.0) {
            return;
        }
        if (this.cd.fastCheck.exists(134217728)) {
            if (this.parent.affects[48].length <= 0 && this.chargingTarget != null) {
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
        var var2: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.cd.fastCheck.exists(134217728)) {
            var2 = this.chargingSkillInf.props.speed;
        } else {
            var2 = super.moveSpeedDistMul();
        }
        return moveSpeedMul * cast(var2, Float);
    }

    public function stopCharging(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 0 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 2 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 3 * 5, (this.cy + this.yr) * 24.0, this.dir);
        }
        if (this.cd.fastCheck.exists(134217728)) {
            super.lockAiS(this.chargingSkillInf.lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            var var116: Float = Math.ffloor(this.chargingSkillInf.lockAiAfter * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(780140544);
            if (get2 == null || var116 >= get2.frames || !false) {
                if (var116 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var116;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(780140544, var116);
                        cd2.fastCheck.set(780140544, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(134217728);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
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
        var var4: String;
        var var18: Bool;
        var var34: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var52: Bool;
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var4 = anim.stack[0].group;
        } else {
            var4 = null;
        }
        if (var4 == "charge") {
            var cd2: tool.Cooldown = this.cd;
            var var29: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(987758592)) {
                var18 = true;
            } else {
                var34 = Math.ffloor(var29 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(987758592);
                if (get2 == null || var34 >= get2.frames || !false) {
                    if (var34 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var34;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(987758592, var34);
                            cd2.fastCheck.set(987758592, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var18 = false;
            }
            var52 = !var18;
        } else {
            var52 = false;
        }
        if (var52) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function noPetReaction(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "U30_HARDY_NOPAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var25, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var18: Float;
        var var37: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var25: String = GetText.inlineL113(Lang.t, "U30_HARDY_PAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var25, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var18 = 0.0;
                } else {
                    var18 = get2.frames;
                }
                var37 = Math.ffloor(var18 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var37 >= get3.frames || !false) {
                    if (var37 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var37;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var37);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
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
