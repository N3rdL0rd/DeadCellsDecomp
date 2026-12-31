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
        var frames: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
            return frames / this.cd.baseFps >= 0.1;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get3: LevelMap;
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
        if (this.cd.fastCheck.exists(780140544)) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(780140544);
            if (get2 == null) {
                frames2 = 0.0;
            } else {
                frames2 = get2.frames;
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
        var get3: LevelMap;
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
        var value: Float;
        var value2: Float;
        var flag: Bool;
        var list: Array<{ var x: Int; var y: Int; }>;
        var item2: { var x: Int; var y: Int; };
        var flag2: Bool;
        var item3: { var x: Int; var y: Int; };
        var levelMap: LevelMap;
        var result: Float;
        var item4: { var x: Int; var y: Int; };
        var room: Room;
        var levelMap2: LevelMap;
        if (this.cd.fastCheck.exists(1551892480)) {
            pts = ([] : Array<{ var x: Int; var y: Int; }>);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (e._team != this.parent._team && e.get_pf() != null) {
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        if (e == null) {
                            value2 = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var value3: Float = this.cx + this.xr - (e.cx + e.xr);
                            var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value <= this.teleJumpInf.radius;
                } else {
                    flag = false;
                }
                if (flag) {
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
                    for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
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
                var value7: Float = this.cx + this.xr;
                var value8: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value9: Float = item4.x + 0.5;
                var value10: Float = item4.y + 0.5;
                return -Math.sqrt((value7 - value9) * (value7 - value9) + (value8 - value10) * (value8 - value10));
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
        if (this.cd.fastCheck.exists(1551892480)) {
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
                                var value: Float;
                                if (e == null) {
                                    value = 99999.0;
                                } else {
                                    var value2: Float;
                                    if (e == null) {
                                        value2 = 99999.0;
                                    } else {
                                        var value3: Float;
                                        value3 = this.cx + this.xr - (e.cx + e.xr);
                                        var value4: Float;
                                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                        value2 = value3 * value3 + value4 * value4;
                                    }
                                    value = Math.sqrt(value2);
                                }
                                flag = value < cast(this.chargingSkillInf.props.range, Int);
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
                                var value5: Float;
                                if (parent4 == null) {
                                    value5 = 99999.0;
                                } else {
                                    var value6: Float;
                                    if (parent4 == null) {
                                        value6 = 99999.0;
                                    } else {
                                        var value7: Float;
                                        value7 = e.cx + e.xr - (parent4.cx + parent4.xr);
                                        var value8: Float;
                                        value8 = e.cy + e.yr - 0.020833333333333332 * e.hei - (parent4.cy + parent4.yr - 0.020833333333333332 * parent4.hei);
                                        value6 = value7 * value7 + value8 * value8;
                                    }
                                    value5 = Math.sqrt(value6);
                                }
                                flag2 = value5 < cast(this.chargingSkillInf.props.range, Int);
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2 && !e.cd.fastCheck.exists(1553989632)) {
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
                    var value2: Float;
                    if (this.cd.fastCheck.exists(1551892480)) {
                        parent2 = this.parent;
                        var value3: Float;
                        if (item2 == null) {
                            value3 = 99999.0;
                        } else {
                            var value4: Float;
                            if (item2 == null) {
                                value4 = 99999.0;
                            } else {
                                var rpHalf = 0.020833333333333332;
                                var value5: Float = parent2.cx + parent2.xr - (item2.cx + item2.xr);
                                var value6: Float = parent2.cy + parent2.yr - rpHalf * parent2.hei - (item2.cy + item2.yr - rpHalf * item2.hei);
                                value4 = value5 * value5 + value6 * value6;
                            }
                            value3 = Math.sqrt(value4);
                        }
                        value2 = -value3;
                    } else {
                        var value7: Float;
                        if (item2 == null) {
                            value7 = 99999.0;
                        } else {
                            var n:Float;                    if (item2 == null) {
                                n = 99999.0;
                            } else {
                                var rpHalf2 = 0.020833333333333332;
                                var value8: Float = this.cx + this.xr - (item2.cx + item2.xr);
                                var value9: Float = this.cy + this.yr - rpHalf2 * this.hei - (item2.cy + item2.yr - rpHalf2 * item2.hei);
                                n = value8 * value8 + value9 * value9;
                            }
                            value7 = Math.sqrt(n);
                        }
                        value2 = -value7;
                    }
                    all2.score = score + value2 * 10.0;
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
                var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(134217728);
                if (get2 != null && frames < get2.frames && false) {} else {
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
                            cdInst = new tool.Cooldown.ToolCdInst(134217728, frames);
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
            var play: AnimManager = this.spr.get_anim().play("idleJumpLoad", null, null);
            play.play(this.teleJumpInf.chargeAnim, 99999, true);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(this.teleJumpInf.chargeAnimSpd, Float);
            }
        };
        this.teleJump.dynOnExecute = function(ratio: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            var arg0Parent: Entity = this.parent;
            var value: Float;
            if (arg0Parent == null) {
                value = 99999.0;
            } else {
                var value10: Float;
                if (arg0Parent == null) {
                    value10 = 99999.0;
                } else {
                    var rpHalf3 = 0.020833333333333332;
                    var value11: Float = this.cx + this.xr - (arg0Parent.cx + arg0Parent.xr);
                    var value12: Float = this.cy + this.yr - rpHalf3 * this.hei - (arg0Parent.cy + arg0Parent.yr - rpHalf3 * arg0Parent.hei);
                    value10 = value11 * value11 + value12 * value12;
                }
                value = Math.sqrt(value10);
            }
            if (this.teleJumpInf.radius < value) {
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
                var flesh: Int = cast(this._infos.flesh1, Int);
                var arg0Cd: tool.Cooldown = this.cd;
                var frames2: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(377487360);
                if (get2 == null || !(frames2 < get2.frames)) {
                    if (frames2 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames2;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(377487360, frames2);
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
                    var value13: Float = 0.1 + 0.9 * pet.cd._getRatio(377487360);
                    fx2.tailLine(pet, flesh, value13, 0.5, null);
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
                var target1: Entity = target.next();
                var value26: Float;
                if (target1 == null) {
                    value26 = 99999.0;
                } else {
                    var value27: Float;
                    if (target1 == null) {
                        value27 = 99999.0;
                    } else {
                        var scale=0.020833333333333332;var dx=this.cx+this.xr-(target1.cx+target1.xr);var dy=this.cy+this.yr-scale*this.hei-(target1.cy+target1.yr-scale*target1.hei); value27=dx*dx+dy*dy;
                    }
                    value26 = Math.sqrt(value27);
                }
                var tr0_var361_2: Bool;
                if(range>=value26 && target1.canBeHitBy(this)){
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
                        tr0_var361_2 = this.sightCheckCase(target1.cx - 1, target1.cy, (null : Null<Int>)) || this.sightCheckCase(target1.cx + 1, target1.cy, (null : Null<Int>));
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
                                tr0_var361_2 = false;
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
                                tr0_var361_2 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var182;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
                            if (!(tr0_var61(tr0_var95, tr0_var182) && tr0_var61(tr0_var115, tr0_var126))) {
                                tr0_var361_2 = false;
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
                                tr0_var361_2 = tr0_var626;
                            }
                        }
                    }
                }else tr0_var361_2=false;
                if (tr0_var361_2) {
                    var value32: Float;
                    if (target1 == null) {
                        value32 = 99999.0;
                    } else {
                        var value33: Float;
                        if (target1 == null) {
                            value33 = 99999.0;
                        } else {
                            var scale=0.020833333333333332;var dx=this.cx+this.xr-(target1.cx+target1.xr);var dy=this.cy+this.yr-scale*this.hei-(target1.cy+target1.yr-scale*target1.hei); value33=dx*dx+dy*dy;
                        }
                        value32 = Math.sqrt(value33);
                    }
                    var target1Radius: Float = target1.radius;
                    dc = value32 - target1Radius / 24.0;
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
                    tool.atk.AttackUtils.hit(atk, target1);
                    if (atk.isSuccess()) {
                        target1.bump(0.5*(target1==null?this.dir:((this.cx+this.xr)*24.0>(target1.cx+target1.xr)*24.0?-1:1))*ratio,ratio*-0.5,null);
                    }
                }
            }
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_mushroom_die.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
                    var value34: Float;
                    if (entity == null) {
                        value34 = 99999.0;
                    } else {
                        var value35: Float;
                        if (entity == null) {
                            value35 = 99999.0;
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
                            value35 = value37 * value37 + (value39 - value41) * (value39 - value41);
                        }
                        value34 = Math.sqrt(value35);
                    }
                    if (range >= value34) {
                        var value42: Float;
                        if (entity == null) {
                            value42 = 99999.0;
                        } else {
                            var value43: Float;
                            if (entity == null) {
                                value43 = 99999.0;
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
                                value43 = value45 * value45 + (value47 - value49) * (value47 - value49);
                            }
                            value42 = Math.sqrt(value43);
                        }
                        var entityRadius: Float = entity.radius;
                        dc = value42 - entityRadius / 24.0;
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
            var inlineL113: String = GetText.inlineL113(Lang.t, "Pourquoi ?", null);
            this.popText(inlineL113, 11141120);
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
            var level2: pr.Level;
            level2 = this._level;
            var value: Float;
            value = (this.cx + this.xr) * 24.0;
            var value2: Float;
            value2 = Math.cos(ang);
            var value3: Float;
            value3 = value + value2 * dist;
            var value4: Float;
            value4 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value5: Float;
            value5 = Math.sin(ang);
            Splatter.directionalThin(level2, value3, value4 + value5 * dist, ang, 100.0 + Math.random() * 50.0);
            var value6: Float;
            value6 = ang + (0.1 + Math.random() * 0.4) * (Std.random(2) * 2 - 1);
            ang = value6;
            Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + Math.cos(ang) * dist * (1.5 + Math.random() * 0.5), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(ang) * dist * (1.5 + Math.random() * 0.5), ang, 100.0 + Math.random() * 50.0);
        }
        Splatter.explosion(this);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        super.depop();
    }

    public function triggerSacrifice(): Void {
        var enumParam: String;
        var itemToRemoveKind2: tool.InventItemKind;
        var flag: Bool;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38784) : Array<en.inter.npc.TickPriest>)) {
            e.reactToSacrifice();
        }
        var hero: en.Hero = (cast this.parent : en.Hero);
        var itemToRemove: tool.InventItem = hero.inventory.getByPermanentId(this.item.permanentId);
        if (itemToRemove != null) {
            var itemToRemoveKind: tool.InventItemKind = itemToRemove.kind;
            switch (itemToRemoveKind) {
                case Weapon(enumParam58):
                    enumParam = enumParam58;
                case Active(enumParam59):
                    enumParam = enumParam59;
                case Talisman(enumParam60):
                    enumParam = enumParam60;
                case BagItem(enumParam61):
                    enumParam = enumParam61;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam62):
                    enumParam = enumParam62;
                case PreciousLoot(enumParam63):
                    enumParam = enumParam63;
                case Meta(enumParam64):
                    enumParam = enumParam64;
                case Perk(enumParam65):
                    enumParam = enumParam65;
                case Skin(enumParam66):
                    enumParam = enumParam66;
                case Head(enumParam67):
                    enumParam = enumParam67;
                case Aspect(enumParam68):
                    enumParam = enumParam68;
                case BossRushStatueUnlock(enumParam69):
                    enumParam = enumParam69;
            }
            var enumParam2: String = "SpawnFriendlyHardy";
            if (enumParam != "SpawnFriendlyHardy") {
                itemToRemoveKind2 = itemToRemove.kind;
                switch (itemToRemoveKind2) {
                    case Weapon(enumParam70):
                        enumParam2 = enumParam70;
                    case Active(enumParam71):
                        enumParam2 = enumParam71;
                    case Talisman(enumParam72):
                        enumParam2 = enumParam72;
                    case BagItem(enumParam73):
                        enumParam2 = enumParam73;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam74):
                        enumParam2 = enumParam74;
                    case PreciousLoot(enumParam75):
                        enumParam2 = enumParam75;
                    case Meta(enumParam76):
                        enumParam2 = enumParam76;
                    case Perk(enumParam77):
                        enumParam2 = enumParam77;
                    case Skin(enumParam78):
                        enumParam2 = enumParam78;
                    case Head(enumParam79):
                        enumParam2 = enumParam79;
                    case Aspect(enumParam80):
                        enumParam2 = enumParam80;
                    case BossRushStatueUnlock(enumParam81):
                        enumParam2 = enumParam81;
                }
                flag = enumParam2 == "ExplodeFriendlyHardy";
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
        cd2._setF(1551892480, 99999.0 * this.cd.baseFps, false);
        var length: Int = this.getDangerousMobs().length;
        if (length > 0) {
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
        var flag: Bool;
        if (this.cd.fastCheck.exists(134217728)) {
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
                                var length: Int;
                                length = this.getDangerousMobs().length;
                                if (length > 0 && this.chargingSkill.canUse()) {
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
        var speed: Null<Float> = (this.cd.fastCheck.exists(134217728) ? this.chargingSkillInf.props.speed : super.moveSpeedDistMul());
        return moveSpeedMul * cast(speed, Float);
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
        var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        if (group == "charge" && !this.cd._hasSetF(987758592, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.driftDirtAndSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -this.dir);
        }
        super.postUpdate();
    }

    public override function noPetReaction(): Void {
        var inlineL113: String = GetText.inlineL113(Lang.t, "U30_HARDY_NOPAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(inlineL113, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var inlineL113: String = GetText.inlineL113(Lang.t, "U30_HARDY_PAT", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(inlineL113, null, null, null);
            if (this.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_ProtectorMushroom.__eclids;
    }
}
