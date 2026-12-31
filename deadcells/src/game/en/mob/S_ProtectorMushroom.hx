// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Platform;
import level.Room;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class S_ProtectorMushroom extends en.pet.PetMob {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem): en.mob.S_ProtectorMushroom {
        var e: en.mob.S_ProtectorMushroom = new en.mob.S_ProtectorMushroom(lvl, x, y, dmgTier, lifeTier, parent, item);
        e.init();
        return e;
    }

    public var sacrifice: Bool;
    public var chargingSkill: tool.skill.OldMobSkill;
    public var chargingSkillInf: Rows.MobSkillRow;
    public var explosion: OldSkill;
    public var chargingDir: Int;
    public var chargingTarget: en.Mob;
    public var explosionTexts: Array<String> = [Lang.t.get("Pourquoi ?", null), Lang.t.get("Bien maman !", null), Lang.t.get("Je voulais pas...", null), Lang.t.get("Aaah !", null)];

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem) {
        super(lvl, x, y, "S_ProtectorMushroom", dmgTier, lifeTier, parent, item);
        this.hei = 24.0;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        super.setAffectS(5, 99999.0);
        this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
        this.canBePet = true;
    }

    @:generated public static var __eclids: Array<Int> = [8604, 35936, 32068, 38538];

    public override function getDepopSound(): hxd.res.Sound {
        return hxd.Res.sfx.enm.enm_sidekick_worm_die;
    }

    public override function getUseSound(): hxd.res.Sound {
        return hxd.Res.sfx.active.active_mushroom_use;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Hardypet.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Hardypet0_n));
        this.spr.get_anim().registerStateAnim("jump", 20, null, function(): Bool {
        var frames: Float;
        if (this.cd.has("teleJumping")) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("teleJumping"));
            if (toolCdInst == null) {
                frames = 0.0;
            } else {
                frames = toolCdInst.frames;
            }
            return frames / this.cd.baseFps >= 0.1;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var frames2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap2: LevelMap;
        var n2: Int;
        var n3: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !flag2;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        var frames2: Float;
        var frames: Bool;
        if (this.cd.has("drifting")) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("drifting"));
            if (toolCdInst == null) {
                frames2 = 0.0;
            } else {
                frames2 = toolCdInst.frames;
            }
            frames = frames2 / this.cd.baseFps > 0.15;
        } else {
            frames = false;
        }
        if (!frames) {
            var affect = this.affects[8];
            return affect.length > 0 && this.getHighestAffectDurationS(8) > 0.15;
        }
        return true;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var frames2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap2: LevelMap;
        var n2: Int;
        var n3: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("charge", 5, 1.5, () -> this.cd.has("charging"));
        this.spr.get_anim().registerStateAnim("run", 1, 1.1, () -> this.isWalking());
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
    }

    public override function getJumpingSpot(): { var x: Int; var y: Int; } {
        var pts: Array<{ var x: Int; var y: Int; }>;
        var dist: Float;
        var distSq: Float;
        var inRange: Bool;
        var list: Array<{ var x: Int; var y: Int; }>;
        var item2: { var x: Int; var y: Int; };
        var flag2: Bool;
        var item3: { var x: Int; var y: Int; };
        var levelMap: LevelMap;
        var result: Float;
        var item4: { var x: Int; var y: Int; };
        var room: Room;
        var levelMap2: LevelMap;
        if (this.cd.has("explode")) {
            pts = ([] : Array<{ var x: Int; var y: Int; }>);
            for (e in (cast this._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
                if (e._team != this.parent._team && e.get_pf() != null) {
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    inRange = dist <= this.teleJumpInf.radius;
                } else {
                    inRange = false;
                }
                if (inRange) {
                    list = ([] : Array<{ var x: Int; var y: Int; }>);
                    for (point in e.get_pf().getPoints()) {
                        list.push({ x: point.cx, y: point.cy });
                    }
                    pts = cast pts.concat(list);
                }
            }
            var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper<{ var x: Int; var y: Int; }>((cast pts : Array<{ var x: Int; var y: Int; }>));
            dh.score(function(element1) {
                item2 = element1;
                var viewport: Viewport = this._level.viewport;
                var margin: Int = 100;
                var value5: Float = item2.x * 24 - viewport.x;
                if ((value5 < 0.0 ? -value5 : value5) <= ((viewport.wid >> 1) + margin : Float)) {
                    var value6: Float = item2.y * 24 - viewport.y;
                    flag2 = (value6 < 0.0 ? -value6 : value6) <= ((viewport.hei >> 1) + margin : Float);
                } else {
                    flag2 = false;
                }
                return flag2 ? 100.0 : 0.0;
            });
            dh.score(function(element2) {
                item3 = element2;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var platformGrid: Platform = levelMap.platformGrid[item3.x + (item3.y + 1) * levelMap.wid];
                if (platformGrid == null) {
                    result = 0.0;
                } else {
                    var mobs: Array<en.Mob> = ([] : Array<en.Mob>);
                    for (item in (cast this._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
                        if (item.get_pf() == platformGrid) {
                            mobs.push(item);
                        }
                    }
                    result = mobs.length * 10.0 / platformGrid.wid;
                }
                return result;
            });
            dh.score(function(element3) {
                item4 = element3;
                var cellX: Float = this.cx + this.xr;
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value9: Float = item4.x + 0.5;
                var value10: Float = item4.y + 0.5;
                return -Math.sqrt((cellX - value9) * (cellX - value9) + (centerY - value10) * (centerY - value10));
            });
            dh.score(function(element4) {
                element4;
                return Math.random();
            });
            var pt: { var x: Int; var y: Int; } = dh.getBest();
            var parent: Entity = this.parent;
            if (parent._level == null) {
                room = null;
            } else {
                if (parent._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = parent._level.map;
                }
                room = levelMap2.getRoomAt(parent.cx, parent.cy);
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
        if (this.cd.has("explode")) {
            var parent2: Entity = this.parent;
            var reset: tool.Team.TeamMobIterator;
            if (parent2._team == null) {
                reset = null;
            } else {
                var team: tool.Team;
                team = parent2._team;
                reset = team.opponentMobsIterator.reset(team);
            }
            while (reset.team.opposingTeams != null) {
                if (reset.teamIdx >= reset.team.opposingTeams.length) {
                    break;
                }
                if (reset.team.opposingTeams[reset.teamIdx] != null) {
                    if (reset.memberIdx >= reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                        break;
                    }
                    e = reset.next();
                    var flag: Bool;
                    if (e.get_pf() == super.get_pf() && e.life > 0 && !e.destroyed) {
                        if (e.affects[5].length <= 0) {
                            if (e.affects[76].length <= 0 && this.parent.isOpponent(e)) {
                                var dist: Float;
                                if (e == null) {
                                    dist = 99999.0;
                                } else {
                                    var distSq: Float;
                                    if (e == null) {
                                        distSq = 99999.0;
                                    } else {
                                        var dx: Float;
                                        dx = this.cx + this.xr - (e.cx + e.xr);
                                        var centerY: Float;
                                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                        distSq = dx * dx + centerY * centerY;
                                    }
                                    dist = Math.sqrt(distSq);
                                }
                                flag = dist < cast(this.chargingSkillInf.props.range, Int);
                            } else {
                                flag = false;
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        ret.push(e);
                    }
                } else {
                    break;
                }
            }
        } else {
            var parent3: Entity = this.parent;
            var reset2: tool.Team.TeamMobIterator;
            if (parent3._team == null) {
                reset2 = null;
            } else {
                var team2: tool.Team;
                team2 = parent3._team;
                reset2 = team2.opponentMobsIterator.reset(team2);
            }
            while (reset2.team.opposingTeams != null) {
                if (reset2.teamIdx >= reset2.team.opposingTeams.length) {
                    break;
                }
                if (reset2.team.opposingTeams[reset2.teamIdx] != null) {
                    if (reset2.memberIdx >= reset2.team.opposingTeams[reset2.teamIdx].asMobs.length) {
                        break;
                    }
                    e = reset2.next();
                    var flag2: Bool;
                    if (e.get_pf() == super.get_pf() && e.life > 0 && !e.destroyed) {
                        if (e.affects[5].length <= 0) {
                            if (e.affects[76].length <= 0 && this.parent.isOpponent(e)) {
                                var parent4: Entity;
                                parent4 = this.parent;
                                var dist: Float;
                                if (parent4 == null) {
                                    dist = 99999.0;
                                } else {
                                    var distSq: Float;
                                    if (parent4 == null) {
                                        distSq = 99999.0;
                                    } else {
                                        var dx: Float;
                                        dx = e.cx + e.xr - (parent4.cx + parent4.xr);
                                        var eCenterY: Float;
                                        eCenterY = e.cy + e.yr - 0.020833333333333332 * e.hei - (parent4.cy + parent4.yr - 0.020833333333333332 * parent4.hei);
                                        distSq = dx * dx + eCenterY * eCenterY;
                                    }
                                    dist = Math.sqrt(distSq);
                                }
                                flag2 = dist < cast(this.chargingSkillInf.props.range, Int);
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2 && !e.cd.has("friendlyHardyBumped")) {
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
            var all: tool.DecisionHelper.DecisionElement<en.Mob>;
            var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper((cast this.getDangerousMobs() : Array<en.Mob>));
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var all2: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[i];
                    var score: Float = all2.score;
                    item2 = dh.all[i].item;
                    var negDist: Float;
                    if (this.cd.has("explode")) {
                        parent2 = this.parent;
                        var dist: Float;
                        if (item2 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (item2 == null) {
                                distSq = 99999.0;
                            } else {
                                var rpHalf = 0.020833333333333332;
                                var dx: Float = parent2.cx + parent2.xr - (item2.cx + item2.xr);
                                var parentCenterY: Float = parent2.cy + parent2.yr - rpHalf * parent2.hei - (item2.cy + item2.yr - rpHalf * item2.hei);
                                distSq = dx * dx + parentCenterY * parentCenterY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        negDist = -dist;
                    } else {
                        var dist: Float;
                        if (item2 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq:Float;                    if (item2 == null) {
                                distSq = 99999.0;
                            } else {
                                var rpHalf2 = 0.020833333333333332;
                                var dx: Float = this.cx + this.xr - (item2.cx + item2.xr);
                                var centerY: Float = this.cy + this.yr - rpHalf2 * this.hei - (item2.cy + item2.yr - rpHalf2 * item2.hei);
                                distSq = dx * dx + centerY * centerY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        negDist = -dist;
                    }
                    all2.score = score + negDist * 10.0;
                }
            }
            for (i2 in 0...dh.elementsCount) {
                if (!dh.all[i2].out) {
                    var all3: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[i2];
                    all3.score += ((dh.all[i2].item : en.Mob).aTarget == this.parent ? 3.0 : 0.0);
                }
            }
            for (i3 in 0...dh.elementsCount) {
                if (!dh.all[i3].out) {
                    var all4: tool.DecisionHelper.DecisionElement<en.Mob> = dh.all[i3];
                    all4.score += ((dh.all[i3].item : en.Mob).isFacing(this.parent) ? 2.0 : 0.0);
                }
            }
            for (i4 in 0...dh.elementsCount) {
                if (!dh.all[i4].out) {
                    all = dh.all[i4];
                    all.score += (!this.parent.isFacing(dh.all[i4].item) ? 1.0 : 0.0);
                }
            }
            this.chargingTarget = dh.getBest();
            if (this.chargingTarget == null) {
                this.chargingSkill.interrupt();
                return;
            }
            this.aTarget = this.chargingTarget;
            var play: AnimManager = this.spr.get_anim().play(this.chargingSkillInf.chargeAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(this.chargingSkillInf.chargeAnimSpd, Float);
            }
            play.stopOnLastFrame();
            var dir: Int = (this.chargingDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.chargingSkill.playChargeSfx(null, null);
            this._level.fx.wakeUp(this);
            var startX2: Array<Float> = startX;
            startX2[0] = (this.cx + this.xr) * 24.0;
            return;
        };
        this.chargingSkill.dynOnChargeComplete = function() {
            var dir2: Int;
            var cdInst: tool.Cooldown.ToolCdInst;
            if (this.chargingTarget != null && this.chargingTarget.life > 0) {
                var arg0ChargingTarget: en.Mob = this.chargingTarget;
                if (arg0ChargingTarget == null) {
                    dir2 = this.dir;
                } else {
                    var px=(this.cx+this.xr)*24.0;            dir2 = ((arg0ChargingTarget.cx + arg0ChargingTarget.xr) * 24.0 < px ? -1 : 1);
                }
                var dir3: Int = (dir2 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir3) {
                    this.onDirChange(dir3);
                }
                @:bypassAccessor this.dir = dir3;
                this.move.goto(this.chargingTarget.cx + this.dir, this.chargingTarget.cy);
                var arg0Cd: tool.Cooldown = this.cd;
                var frames: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var toolCdInst: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(arg0Cd.key("charging"));
                if (toolCdInst != null && frames < toolCdInst.frames && false) {} else {
                    if (frames <= 0.0 && toolCdInst != null) {
                        if (toolCdInst != null) {
                            arg0Cd.cdList.remove(toolCdInst);
                            toolCdInst.frames = 0.0;
                            arg0Cd.fastCheck.remove(toolCdInst.k);
                        }
                    } else {
                        if (toolCdInst != null) {
                            toolCdInst.frames = frames;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(134217728, frames);
                            arg0Cd.fastCheck.set(arg0Cd.key("charging"), cdInst);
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
            if (this.cd.has("explode")) {
                this.explosion.prepare(null);
            }
        };
        this.teleJump.chargeAnimSequence = function() {
            var play: AnimManager = this.spr.get_anim().play("idleJumpLoad", null, null);
            play.play(this.teleJumpInf.chargeAnim, 99999, true);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(this.teleJumpInf.chargeAnimSpd, Float);
            }
        };
        this.teleJump.dynOnExecute = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            var arg0Parent: Entity = this.parent;
            var dist: Float;
            if (arg0Parent == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (arg0Parent == null) {
                    distSq = 99999.0;
                } else {
                    var rpHalf3 = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                    var centerY: Float = this.cy + this.yr - rpHalf3 * this.hei - (arg0Parent.cy + arg0Parent.yr - rpHalf3 * arg0Parent.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (this.teleJumpInf.radius < dist) {
                this.tpTo(this.parent);
                this.teleJump.interrupt();
            }
            this.sacrifice = false;
            var pt: { var x: Int; var y: Int; } = this.getJumpingSpot();
            if (pt != null && (this.parent.get_pf() != this.get_pf() || this.cd.has("explode"))) {
                this.teleJump.defaultOnExecute(ratio);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var col: Int = cast(this._infos.flesh1, Int);
                var arg0Cd: tool.Cooldown = this.cd;
                var frames2: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var toolCdInst: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(arg0Cd.key("tail"));
                if (toolCdInst == null || !(frames2 < toolCdInst.frames)) {
                    if (frames2 <= 0.0 && toolCdInst != null) {
                        if (toolCdInst != null) {
                            arg0Cd.cdList.remove(toolCdInst);
                            toolCdInst.frames = 0.0;
                            arg0Cd.fastCheck.remove(toolCdInst.k);
                        }
                    } else {
                        if (toolCdInst != null) {
                            toolCdInst.frames = frames2;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(377487360, frames2);
                            arg0Cd.fastCheck.set(arg0Cd.key("tail"), cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                var arg0Cd2: tool.Cooldown = this.cd;
                arg0Cd2.unset("tailDelay");
                var pet:en.pet.PetMob = this;        this.tailUpdate = () -> {
                    if(!(pet.cd.has("tail") && !pet.cd.has("tailDelay"))) return;
                    var fx2: Fx = pet._level.fx;
                    var alpha: Float = 0.1 + 0.9 * pet.cd._getRatio(pet.cd.key("tail"));
                    fx2.tailLine(pet, col, alpha, 0.5, null);
                    return;
                };
                if (this.sacrifice) {
                    this.cd.setS("sacrifice", 99999.0, false);
                }
            } else {
                this.teleJump.interrupt();
                this.teleJump.resetCoolDown();
            }
        };
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("explosion");
        this.explosion = super.createOldSkill(inf.id, null);
        this.explosion.setTimers(inf.charge, inf.coolDown, null);
        this.explosion.dynOnChargeComplete = () -> {
            var all: en.mob.S_ProtectorMushroom;
            var dir2: LevelMap;
            var n2: Int;
            var n3: Int;
            var frames: Int;
            var n4: Int;
            var n5: Int;
            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
            var ratio: Float;
            var typeof2: Type.ValueType;
            var str: String;
            var values: Array<Float>;
            var value14: Float;
            var value15: Float;
            var seed2: Float;
            var value16: Float;
            var value17: Float;
            var typeof3: Type.ValueType;
            var valueType: Type.ValueType;
            var value18: Float;
            var value19: Float;
            var value20: Float;
            var seed3: Float;
            var value21: Float;
            var inf2: Rows.MobSkillRow;
            var typeof4: Type.ValueType;
            var str2: String;
            var values2: Array<Float>;
            var value22: Float;
            var value23: Float;
            var seed4: Float;
            var value24: Float;
            var value25: Float;
            var typeof5: Type.ValueType;
            var valueType2: Type.ValueType;
            var value28: Float;
            var value29: Float;
            var value30: Float;
            var seed5: Float;
            var value31: Float;
            var cdInst: tool.Cooldown.ToolCdInst;
            var range: Float = inf.radius;
            var fullDist: Int = 3;
            this.hei = 48.0;
            this.radius = 48.0;
            var target: tool.Team.TeamIterator;
            if (this._team == null) {
                target = null;
            } else {
                var team: tool.Team = this._team;
                target = team.opponentsIterator.reset(team);
            }
            var dc: Float;
            var atk: tool.atk.AttackData;
            while (target.hasNext()) {
                var target: Entity = target.next();
                var dist: Float;
                if (target == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (target == null) {
                        distSq = 99999.0;
                    } else {
                        var scale=0.020833333333333332;var dx=this.cx+this.xr-(target.cx+target.xr);var dy=this.cy+this.yr-scale*this.hei-(target.cy+target.yr-scale*target.hei); distSq=dx*dx+dy*dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr0_var361_2: Bool;
                if(range>=dist && target.canBeHitBy(this)){
                    var levelMap: level.LevelMap;
                    var levelMap2: level.LevelMap;
                    var levelMap3: level.LevelMap;
                    var levelMap4: level.LevelMap;
                    var fastSpot: level.LevelTypes.SpotFlags;
                    var levelMap5: level.LevelMap;
                    var levelMap6: level.LevelMap;
                    var levelMap7: level.LevelMap;
                    var fastSpot2: level.LevelTypes.SpotFlags;
                    var tr0_var354: Int;
                    var levelMap8: level.LevelMap;
                    var levelMap9: level.LevelMap;
                    var levelMap10: level.LevelMap;
                    var fastSpot3: level.LevelTypes.SpotFlags;
                    var levelMap11: level.LevelMap;
                    var levelMap12: level.LevelMap;
                    var levelMap13: level.LevelMap;
                    var fastSpot4: level.LevelTypes.SpotFlags;
                    var tr0_var615: Int;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = this;
                    var hasColl: Bool;
                    if (Std.is(target, en.inter.Door) || Std.is(target, en.active.EtheralDoorSocle)) {
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var tr0_eCx: Int = target.cx;
                        var tr0_eCy: Int = target.cy;
                        hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        hasColl = false;
                    }
                    if (hasColl) {
                        tr0_var361_2 = this.sightCheckCase(target.cx - 1, target.cy, (null : Null<Int>)) || this.sightCheckCase(target.cx + 1, target.cy, (null : Null<Int>));
                    } else {
                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var targetCx: Int = Std.int((target.cx + target.xr) * 24.0 / 24.0);
                        var targetCenterCy: Int = Std.int(((target.cy + target.yr) * 24.0 - target.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = cx;
                            var tr0_var29: Int = centerCy;
                            var tr0_var30: Int = targetCx;
                            var tr0_var31: Int = targetCenterCy;
                            if (tr0_rtOwner0._level == null) {
                                levelMap2 = null;
                            } else {
                                levelMap2 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = tr0_rtOwner0._level.map;
                                }
                                if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                    if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(cx, centerCy + 1)) {
                                            var tr0_rtIndex = centerCy - 1;
                                            tr0_var37 = cx >= 0 && cx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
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
                                    levelMap4 = null;
                                } else {
                                    levelMap4 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = cx + centerCy * levelMap4.wid;
                                if (cellIdx >= levelMap4.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    fastSpot = levelMap4.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                if (tr0_rtOwner0._level == null) {
                                    levelMap5 = null;
                                } else {
                                    levelMap5 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(targetCx >= 0 && targetCx < levelMap5.wid && targetCenterCy >= 0 && targetCenterCy < levelMap5.hei) || levelMap5.hasColl(targetCx, targetCenterCy) && levelMap5.collisions[targetCx + targetCenterCy * levelMap5.wid] & 4 == 0) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = tr0_rtOwner0._level.map;
                                    }
                                    if (targetCx >= 0 && targetCx < levelMap6.wid && targetCenterCy >= 0 && targetCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[targetCx + targetCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(targetCx, targetCenterCy + 1)) {
                                                var tr0_rtIndex = targetCenterCy - 1;
                                                tr0_var44 = targetCx >= 0 && targetCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[targetCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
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
                                        levelMap7 = null;
                                    } else {
                                        levelMap7 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = targetCx + targetCenterCy * levelMap7.wid;
                                    if (cellIdx >= levelMap7.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                                        if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                    }
                                } else {
                                    tr0_var45 = true;
                                }
                                tr0_var341 = !tr0_var45;
                            } else {
                                tr0_var341 = true;
                            }
                            if (tr0_var341) {
                                tr0_var361_2 = false;
                            } else {
                                var diff: Int = targetCenterCy - centerCy;
                                var diff2: Int = targetCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var350: Bool = absDiff > absDiff2;
                                if (tr0_var350) {
                                    tr0_var127 = centerCy;
                                    tr0_var29 = cx;
                                    tr0_var30 = targetCenterCy;
                                    tr0_var31 = targetCx;
                                }
                                if (tr0_var30 < tr0_var127) {
                                    var tr0_var351: Int = tr0_var127;
                                    tr0_var127 = tr0_var30;
                                    tr0_var30 = tr0_var351;
                                    var tr0_var352: Int = tr0_var29;
                                    tr0_var29 = tr0_var31;
                                    tr0_var31 = tr0_var352;
                                }
                                var diff3: Int = tr0_var30 - tr0_var127;
                                var diff4: Int = tr0_var31 - tr0_var29;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr0_var360: Int = Math.floor(diff3 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (i in tr0_var127...(tr0_var30 + 1)) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap8 = null;
                                        } else {
                                            levelMap8 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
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
                                                levelMap10 = null;
                                            } else {
                                                levelMap10 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                            if (cellIdx >= levelMap10.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                fastSpot3 = levelMap10.fastSpots[cellIdx];
                                                if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                            }
                                        } else {
                                            tr0_var60 = true;
                                        }
                                        if (!tr0_var60) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var360 - absDiff4;
                                        tr0_var360 = diff;
                                        if (diff < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr0_var127...(tr0_var30 + 1)) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap11 = null;
                                        } else {
                                            levelMap11 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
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
                                                levelMap13 = null;
                                            } else {
                                                levelMap13 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                            if (cellIdx >= levelMap13.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                fastSpot4 = levelMap13.fastSpots[cellIdx];
                                                if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                            }
                                        } else {
                                            tr0_var581 = true;
                                        }
                                        if (!tr0_var581) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var360 - absDiff4;
                                        tr0_var360 = diff;
                                        if (diff < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += diff3;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = cx;
                            var tr0_var599: Int = centerCy;
                            var tr0_var600: Int = targetCx;
                            var tr0_var601: Int = targetCenterCy;
                            var tr0_var61: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
                            if (!(tr0_var61(cx, centerCy) && tr0_var61(targetCx, targetCenterCy))) {
                                tr0_var361_2 = false;
                            } else {
                                var diff: Int = targetCenterCy - centerCy;
                                var diff2: Int = targetCx - cx;
                                var absDiff: Int = (diff < 0 ? -diff : diff);
                                var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                var tr0_var611: Bool = absDiff > absDiff2;
                                if (tr0_var611) {
                                    tr0_var598 = centerCy;
                                    tr0_var599 = cx;
                                    tr0_var600 = targetCenterCy;
                                    tr0_var601 = targetCx;
                                }
                                if (tr0_var600 < tr0_var598) {
                                    var tr0_var612: Int = tr0_var598;
                                    tr0_var598 = tr0_var600;
                                    tr0_var600 = tr0_var612;
                                    var tr0_var613: Int = tr0_var599;
                                    tr0_var599 = tr0_var601;
                                    tr0_var601 = tr0_var613;
                                }
                                var diff3: Int = tr0_var600 - tr0_var598;
                                var diff4: Int = tr0_var601 - tr0_var599;
                                var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                var absDiff4: Int = Math.floor(absDiff3);
                                var tr0_var623: Int = Math.floor(diff3 / 2.0);
                                var tr0_var624: Int = tr0_var599;
                                var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                var tr0_var626: Bool = true;
                                if (tr0_var611) {
                                    for (i in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var624, i)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var623 - absDiff4;
                                        tr0_var623 = diff;
                                        if (diff < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += diff3;
                                        }
                                    }
                                } else {
                                    for (i in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(i, tr0_var624)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var diff: Int = tr0_var623 - absDiff4;
                                        tr0_var623 = diff;
                                        if (diff < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += diff3;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var626;
                            }
                        }
                    }
                }else tr0_var361_2=false;
                if (tr0_var361_2) {
                    var dist: Float;
                    if (target == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (target == null) {
                            distSq = 99999.0;
                        } else {
                            var scale=0.020833333333333332;var dx=this.cx+this.xr-(target.cx+target.xr);var dy=this.cy+this.yr-scale*this.hei-(target.cy+target.yr-scale*target.hei); distSq=dx*dx+dy*dy;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    var target1Radius: Float = target.radius;
                    dc = dist - target1Radius / 24.0;
                    var fullDist2: Float = fullDist;
                    if (fullDist2 >= dc) {
                        ratio = 1.0;
                    } else {
                        ratio = 0.6 + 0.4 * (1.0 - (dc - fullDist) / (inf.radius - fullDist));
                    }
                    var this2: en.mob.S_ProtectorMushroom = this;
                    var item2: tool.InventItem = this2.item;
                    var inf3: Rows.MobSkillRow = inf;
                    var power3: Dynamic = inf3.power;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    var power: Float;
                    if (power3 == null) {
                        power = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(power3);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                power = cast(power3, Float);
                            case TBool:
                                power = (cast(power3, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float> = power3;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        power = trR0_var15[0];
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
                                        power = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        power = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            power = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            power = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                power = cast(Std.parseInt("0x" + (power3 == null ? null : Std.string(power3)).substr(1, 999)), Int);
                            default:
                                power = 0.0;
                        }
                    }
                    var this3: en.mob.S_ProtectorMushroom = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(this3, item2, power * ratio);
                    tool.atk.AttackUtils.hit(atk, target);
                    if (atk.isSuccess()) {
                        target.bump(0.5*(target==null?this.dir:((this.cx+this.xr)*24.0>(target.cx+target.xr)*24.0?-1:1))*ratio,ratio*-0.5,null);
                    }
                }
            }
            this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_mushroom_die, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var flag: Bool;
            if (this._level != null) {
                var rpGen: Null<Int> = null;
                var rpLoot: Null<Int> = null;
                var n: Null<Int> = 5;
                var rpMeta: Null<Int> = null;
                var rpVisual: Null<Int> = null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
                if (rpGen != null) {
                    flag = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
                } else {
                    if (rpLoot != null) {
                        flag = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
                    } else {
                        if (n != null) {
                            flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                        } else {
                            if (rpMeta != null) {
                                flag = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                            } else {
                                if (rpVisual != null) {
                                    flag = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                                } else {
                                    flag = true;
                                }
                            }
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                for (entity in this._level.listCurrentQuadElements) {
                    var dist: Float;
                    if (entity == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (entity == null) {
                            distSq = 99999.0;
                        } else {
                            var this4: en.mob.S_ProtectorMushroom = this;
                            var cx10: Int = this4.cx;
                            var cx11: Float = cx10;
                            var this5: en.mob.S_ProtectorMushroom = this;
                            var xr6: Float = this5.xr;
                            var value36: Float = cx11 + xr6;
                            var entityCx: Int = entity.cx;
                            var entityCx2: Float = entity.cx;
                            var entityXr: Float = entity.xr;
                            var value37: Float = value36 - (entityCx2 + entityXr);
                            var this6: en.mob.S_ProtectorMushroom = this;
                            var cy8: Int = this6.cy;
                            var cy9: Float = cy8;
                            var this7: en.mob.S_ProtectorMushroom = this;
                            var yr5: Float = this7.yr;
                            var value38: Float = cy9 + yr5;
                            var this8: en.mob.S_ProtectorMushroom = this;
                            var hei5: Float = this8.hei;
                            var value39: Float = value38 - 0.020833333333333332 * hei5;
                            var entityCy: Int = entity.cy;
                            var entityCy2: Float = entity.cy;
                            var entityYr: Float = entity.yr;
                            var value40: Float = entityCy2 + entityYr;
                            var entityHei: Float = entity.hei;
                            var value41: Float = value40 - 0.020833333333333332 * entityHei;
                            distSq = value37 * value37 + (value39 - value41) * (value39 - value41);
                        }
                        dist = Math.sqrt(distSq);
                    }
                    if (range >= dist) {
                        var dist: Float;
                        if (entity == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (entity == null) {
                                distSq = 99999.0;
                            } else {
                                var this9: en.mob.S_ProtectorMushroom = this;
                                var cx12: Int = this9.cx;
                                var cx13: Float = cx12;
                                var this10: en.mob.S_ProtectorMushroom = this;
                                var xr7: Float = this10.xr;
                                var value44: Float = cx13 + xr7;
                                var entityCx3: Int = entity.cx;
                                var entityCx4: Float = entityCx3;
                                var entityXr2: Float = entity.xr;
                                var value45: Float = value44 - (entityCx4 + entityXr2);
                                var this11: en.mob.S_ProtectorMushroom = this;
                                var cy10: Int = this11.cy;
                                var cy11: Float = cy10;
                                var this12: en.mob.S_ProtectorMushroom = this;
                                var yr6: Float = this12.yr;
                                var value46: Float = cy11 + yr6;
                                var this13: en.mob.S_ProtectorMushroom = this;
                                var hei6: Float = this13.hei;
                                var value47: Float = value46 - 0.020833333333333332 * hei6;
                                var entityCy3: Int = entity.cy;
                                var entityCy4: Float = entityCy3;
                                var entityYr2: Float = entity.yr;
                                var value48: Float = entityCy4 + entityYr2;
                                var entityHei2: Float = entity.hei;
                                var value49: Float = value48 - 0.020833333333333332 * entityHei2;
                                distSq = value45 * value45 + (value47 - value49) * (value47 - value49);
                            }
                            dist = Math.sqrt(distSq);
                        }
                        var entityRadius: Float = entity.radius;
                        dc = dist - entityRadius / 24.0;
                        var fullDist3: Float = fullDist;
                        if (fullDist3 >= dc) {
                            ratio = 1.0;
                        } else {
                            ratio = 0.6 + 0.4 * (1.0 - (dc - fullDist) / (inf.radius - fullDist));
                        }
                        var this14: en.mob.S_ProtectorMushroom = this;
                        var item3: tool.InventItem = this14.item;
                        inf2 = inf;
                        var power4: Dynamic = inf2.power;
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        var power2: Float;
                        if (power4 == null) {
                            power2 = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(power4);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    power2 = cast(power4, Float);
                                case TBool:
                                    power2 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float> = power4;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            power2 = trR1_var15[0];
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
                                            power2 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            power2 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                power2 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                power2 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    power2 = cast(Std.parseInt("0x" + (power4 == null ? null : Std.string(power4)).substr(1, 999)), Int);
                                default:
                                    power2 = 0.0;
                            }
                        }
                        var this15: en.mob.S_ProtectorMushroom = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(this15, item3, power2 * ratio);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
            this.mushExplose(range);
            var text: String = Lang.t.get("Pourquoi ?",null);
            this.popText(text, 11141120);
            Achievements.setAchievement(EAchievement.FEAT_EXPLODE_MUSHROOM_BOI);
            var parent2: en.Hero = (cast this.parent : en.Hero);
            var flag2: Bool;
            if (parent2 != null) {
                var parent3: en.Hero = (cast this.parent : en.Hero);
                flag2 = parent3.life > 0 && !parent3.destroyed;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var cd2: tool.Cooldown = (cast this.parent : en.Hero).cd;
                cd2.setF("killedMushroomBoi", 99999.0 * (cast this.parent : en.Hero).cd.baseFps, false);
            }
            if (this.cd.has("sacrifice")) {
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
            var level2: pr.Level;
            level2 = this._level;
            var xPx: Float;
            xPx = (this.cx + this.xr) * 24.0;
            var cosVal: Float;
            cosVal = Math.cos(ang);
            var x2: Float;
            x2 = xPx + cosVal * dist;
            var centerY: Float;
            centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var sinVal: Float;
            sinVal = Math.sin(ang);
            Splatter.directionalThin(level2, x2, centerY + sinVal * dist, ang, 100.0 + Math.random() * 50.0);
            var ang2: Float;
            ang2 = ang + (0.1 + Math.random() * 0.4) * (Std.random(2) * 2 - 1);
            ang = ang2;
            Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + Math.cos(ang) * dist * (1.5 + Math.random() * 0.5), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(ang) * dist * (1.5 + Math.random() * 0.5), ang, 100.0 + Math.random() * 50.0);
        }
        Splatter.explosion(this);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        super.depop();
    }

    public function triggerSacrifice(): Void {
        var kindId: String;
        var flag: Bool;
        for (e in (cast this._level.entitiesByClass.get(38784) : Array<en.inter.npc.TickPriest>)) {
            e.reactToSacrifice();
        }
        var hero: en.Hero = (cast this.parent : en.Hero);
        var itemToRemove: tool.InventItem = hero.inventory.getByPermanentId(this.item.permanentId);
        if (itemToRemove != null) {
            kindId = itemToRemove.getKindId();
            var enumParam2: String = "SpawnFriendlyHardy";
            if (kindId != "SpawnFriendlyHardy") {
                flag = itemToRemove.getKindId() == "ExplodeFriendlyHardy";
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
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
        cd2.setF("explode", 99999.0 * this.cd.baseFps, false);
        var length: Int = this.getDangerousMobs().length;
        if (length > 0) {
            if (!this.cd.has("charging") && !(0.0 < this.chargingSkill.chargeF)) {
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
        if (this.cd.has("charging") && e == this.chargingTarget) {
            if (Std.is(this.parent, en.Hero)) {
                (cast this.parent : en.Hero).onInvisibilityBreakingAction();
            }
            if (this.cd.has("explode")) {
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
                    var propsPower: Dynamic;
                    propsPower = this.chargingSkillInf.props.power2;
                    var propsPower3: Float;
                    var value: Float;
                    var rangeRng: libs.Rand = null;
                    var rangeDeterministic: Bool = false;
                    if (propsPower == null) {
                        propsPower3 = 0.0;
                    } else {
                        switch (Type.typeof(propsPower)) {
                            case TInt, TFloat:
                                propsPower3 = cast(propsPower, Float);
                            case TBool:
                                propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var range: Array<Float> = propsPower;
                                if (range.length == 1) {
                                    if (rangeDeterministic || Cdb.NO_RANDOM) {
                                        propsPower3 = range[0];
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
                                        propsPower3 = rounded;
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        propsPower3 = (range[0] + range[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var low: Float = range[0];
                                            var high: Float = range[1];
                                            propsPower3 = low + Math.random() * (high - low);
                                        } else {
                                            var low2: Float = range[0];
                                            propsPower3 = low2 + rangeRng.rand() * (range[1] - low2);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower3 = cast(Std.parseInt("0x" + ((propsPower == null ? null : Std.string(propsPower))).substr(1, 999)), Int);
                            default:
                                propsPower3 = 0.0;
                        }
                    }
                    var tierF: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                    e.setAffectS(104, 0.66, Const.scaleHeroValueToTier(propsPower3, Std.int(tierF)) * (1.0 + this.item.getDamageBonus()) * nnFactor, null);
                    e.cd.setF("friendlyHardyBumped", cast(this.chargingSkillInf.props.delay, Float) * e.cd.baseFps, false);
                }
                this.stopCharging();
            }
        }
    }

    public override function onTeleJumpEnd(): Void {
        if (this.cd.has("explode") && this.getDangerousMobs().length == 0) {
            this.explosion.prepare(null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("buffed") && !this.cd.has("explode")) {
            this.giveExplodeOrder();
        }
    }

    public override function behaviourAi(): Void {
        if (this.parent.life <= 0 || this.cd.has("teleJumping") || this.explosion.chargeF > 0.0 || this.chargingSkill.chargeF > 0.0) {
            return;
        }
        var flag: Bool;
        if (this.cd.has("charging")) {
            var flag2: Bool;
            if (this.parent.affects[48].length <= 0 && this.chargingTarget != null) {
                var chargingTarget: en.Mob;
                chargingTarget = this.chargingTarget;
                flag2 = !(chargingTarget.life > 0 && !chargingTarget.destroyed);
            } else {
                flag2 = true;
            }
            flag = flag2 || this.chargingTarget.get_pf() != super.get_pf() || !this.move.goto(this.chargingTarget.cx, this.chargingTarget.cy);
        } else {
            flag = false;
        }
        if (flag) {
            this.stopCharging();
        } else {
            if (this.parent.get_pf() != null && this.parent.get_pf() != super.get_pf() && !this.cd.has("explode")) {
                this.teleJump.prepare(null);
            } else {
                if (super.get_pf() != null) {
                    if (this.cd != null && this.cd.has("tempDeath") || this.life <= 0 || this.destroyed || super.aiLocked()) {
                        if (this.shouldFollowParent()) {
                            this.followParent();
                        }
                    } else {
                        if (this.affects[23].length <= 0) {
                            if (!this.cd.has("charging")) {
                                var length: Int;
                                length = this.getDangerousMobs().length;
                                if (length > 0 && this.chargingSkill.canUse()) {
                                    this.chargingSkill.prepare(null);
                                } else {
                                    if (this.cd.has("explode")) {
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
            return !this.cd.has("explode");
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
        var speed: Null<Float> = (this.cd.has("charging") ? this.chargingSkillInf.props.speed : super.moveSpeedDistMul());
        return moveSpeedMul * cast(speed, Float);
    }

    public function stopCharging(): Void {
        if (this.cd.has("charging")) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 0 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 2 * 5, (this.cy + this.yr) * 24.0, this.dir);
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0 + this.dir * 3 * 5, (this.cy + this.yr) * 24.0, this.dir);
        }
        if (this.cd.has("charging")) {
            super.lockAiS(this.chargingSkillInf.lockAiAfter);
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("drifting", this.chargingSkillInf.lockAiAfter * this.cd.baseFps, false);
        }
        var cd3: tool.Cooldown = this.cd;
        cd3.unset("charging");
        this.chargingSkill.interrupt();
        this.chargingSkill.startCooldown(null);
        if (this.cd.has("explode")) {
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
        if (!this.cd.has("charging")) {
            return super.canApplyRepelling();
        }
        return false;
    }

    public override function postUpdate(): Void {
        var anim: AnimManager = this.spr.get_anim();
        var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        if (group == "charge" && !this.cd.hasSetS("chargeFx", 0.1, false)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function noPetReaction(): Void {
        var text: String = Lang.t.get("U30_HARDY_NOPAT",null);
        if (this.life > 0 && !this.destroyed) {
            super.say(text, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var text: String = Lang.t.get("U30_HARDY_PAT",null);
        if (this.life > 0 && !this.destroyed) {
            super.say(text, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_ProtectorMushroom.__eclids;
    }
}
