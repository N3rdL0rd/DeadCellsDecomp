// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Ninja extends en.Mob {
    public static var __eclids: Array<Int> = [11511, 32068, 38538];

    @:s public var crawlX: Int;
    public var teleportTo: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Ninja", dmgTier, lifeTier);
        if (Main.GAME_VERSION < 2) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.hei = 52.800000000000004;
        this.radius = 18.240000000000002;
        this.crawlX = -1;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Ninja {
        var e: en.mob.Ninja = new en.mob.Ninja(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var atlas = Assets.lib.get("atlas/ninja.atlas");
        super.initSprite(atlas, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.ninja_n));
        this.spr.get_anim().registerStateAnim("roll", 12, cast 3, () -> this.crawlX >= 0);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        var levelMap: LevelMap;
        var n: Int;
        var n2: Int;
        var flag2: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                flag = (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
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
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.has("crouching"));
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var flag: Bool;
        var levelMap: LevelMap;
        var n: Int;
        var n2: Int;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                flag = (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                });
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim5: AnimManager = this.spr.get_anim();
        var value = ["land"];
        var list: Array<String> = ["idle"];
        for (item in value) {
            for (item2 in list) {
                anim5.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "atkA" && f == 7) {
                var fx2: Fx = this._level.fx;
                var anim2: AnimManager = this.spr.get_anim();
                fx2.playMobAttackAnim(this, "ninjaFxAtkA", null, (1.0 : Null<Float>), (anim2.genSpeed : Float) * ((!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[anim2.stack.length - 1].speed : 1.0) : Float));
            }
        }
        var anim4: AnimManager = this.spr.get_anim();
        if (!anim4.destroyed && anim4.stack.length > 0) {
            if (anim4.stack[0].group == "atkB" && f == 1) {
                var fx3: Fx = this._level.fx;
                var anim3: AnimManager = this.spr.get_anim();
                fx3.playMobAttackAnim(this, "ninjaFxAtkB", null, (1.0 : Null<Float>), (anim3.genSpeed : Float) * ((!anim3.destroyed && anim3.stack.length > 0 ? anim3.stack[anim3.stack.length - 1].speed : 1.0) : Float));
            }
        }
    };
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
        if (this.crawlX >= 0) {
            dx = dy = 0.0;
        }
        super.bump(dx, dy, ignoreResist);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function onAttackTargetChange(old: Entity): Void {
        super.onAttackTargetChange(old);
        if (this.aTarget != null) {
            for (e in (cast this._level.entitiesByClass.get(11511) : Array<en.mob.Ninja>)) {
                if (e != this && e.get_pf() == super.get_pf() && e.aTarget == null) {
                    e.addThreat(this.aTarget, 100.0);
                }
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.addFrontCircle(inf.radius, null, null);
        a.canUse = () -> !this.cd.has("opportunity");
        a.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        a.playChargeSfx(null, null);
        return;
    };
        a.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkA", null, null);
        a.playReleaseSfx(null, null);
        return;
    };
        a.dynOnTouchEntity = (e) -> {
        var power: Dynamic = inf.power;
        var tier: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, tier);
        tool.atk.AttackUtils.hit(a, e);
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("heavy");
        var a2: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var w: Float = inf1.radius * 24.0;
        var h: Float = 36.0;
        var area: tool.Area = new tool.Area(w, h);
        area.setRelativePos(this, w * 0.5, this.hei / 2.0 - h / 2.0);
        a2.areas.push(area);
        a2.canUse = () -> this.cd.has("opportunity");
        a2.dynOnChargeStart = () -> {
        this.cancelVelocities();
        this.spr.get_anim().play("atkLoadB", null, null).loop(null);
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 21, (this.cy + this.yr) * 24.0 - 53.0, inf1.charge, 11836390);
        a2.playChargeSfx(null, null);
        return;
    };
        a2.dynOnAttackAnim = () -> {
        var fx2: Fx = this._level.fx;
        var castSpeed: Float = a2.getCastSpeed();
        fx2.playMobAttackAnim(this, "ninjaFxAtkB", null, 1.0, castSpeed);
        this.spr.get_anim().play("atkB", null, null);
        a2.playReleaseSfx(null, null);
        return;
    };
        a2.dynOnExecute = function(_arg: Float) {
        var arg0Cd: tool.Cooldown = this.cd;
        var toolCdInst: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(arg0Cd.key("opportunity"));
        if (toolCdInst != null) {
            arg0Cd.cdList.remove(toolCdInst);
            toolCdInst.frames = 0.0;
            arg0Cd.fastCheck.remove(toolCdInst.k);
        }
    };
        a2.dynOnTouchEntity = (inf) -> {
        var power: Dynamic = inf1.power;
        var tier: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, tier);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("crawl");
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.dynOnChargeStart = function() {
        for (e in (cast this._level.entitiesByClass.get(11511) : Array<en.mob.Ninja>)) {
            var eCd: tool.Cooldown = e.cd;
            var frames: Float = Math.ffloor(1.2 * e.cd.baseFps * 1000.0) / 1000.0;
            var fastCheck: haxe.ds.IntMap<Dynamic> = eCd.fastCheck;
            var toolCdInst: tool.Cooldown.ToolCdInst = eCd.fastCheck.get(eCd.key("crawlLock"));
            if (toolCdInst != null && frames < toolCdInst.frames && false) {
                continue;
            }
            if (frames <= 0.0 && toolCdInst != null) {
                if (toolCdInst != null) {
                    eCd.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    eCd.fastCheck.remove(toolCdInst.k);
                }
            } else {
                if (toolCdInst != null) {
                    toolCdInst.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-2101346304, frames);
                    eCd.fastCheck.set(eCd.key("crawlLock"), cdInst);
                    eCd.cdList.push(cdInst);
                }
            }
        }
    };
        s.setTimers(inf2.charge, inf2.coolDown, null);
        s.dynOnExecute = function(_arg: Float) {
        if (this.aTarget == null) {
            return;
        }
        var arg0ATarget: Entity = this.aTarget;
        var aTargetCx: Int = this.aTarget.cx;
        var dir: Int = (arg0ATarget == null ? this.dir : ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var tcx: Int = aTargetCx + dir * 3;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var arg0Cy: Int = this.cy;
        if (!(levelMap.hasColl(tcx, arg0Cy))) {
            this.spr.get_anim().stopWithStateAnims();
            this.disableRepellingForS(99999.0, true);
            this.cancelVelocities();
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.unlockAi();
            var arg0ATarget2: Entity = this.aTarget;
            var dir2: Int = (arg0ATarget2 == null ? this.dir : ((arg0ATarget2.cx + arg0ATarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.dx = dir2 * 1.2;
            this.crawlX = tcx;
            var arg0Cd: tool.Cooldown = this.cd;
            var frames2: Float = Math.ffloor(1.33 * this.cd.baseFps * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(arg0Cd.key("opportunity"));
            if (toolCdInst == null || !(frames2 < toolCdInst.frames) || !false) {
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
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-2103443456, frames2);
                        arg0Cd.fastCheck.set(arg0Cd.key("opportunity"), cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
        }
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("jumpBack");
        s = super.createOldSkill(inf3.id, null);
        s.useSoundsFromMob(inf3);
        s.dynOnChargeStart = () -> {
        this.spr.get_anim().play("stun", null, null).loop(null);
        s.playChargeSfx(null, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var frames3: Float = Math.ffloor((0.8 + Math.random() * 0.5999999999999999) * cd3.baseFps * 1000.0) / 1000.0;
        var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("avoiding"));
        if (toolCdInst == null || !(frames3 < toolCdInst.frames) || !false) {
            if (frames3 <= 0.0 && toolCdInst != null) {
                if (toolCdInst != null) {
                    cd2.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    cd2.fastCheck.remove(toolCdInst.k);
                }
            } else {
                if (toolCdInst != null) {
                    toolCdInst.frames = frames3;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(-2099249152, frames3);
                    cd2.fastCheck.set(cd2.key("avoiding"), cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        s.dynOnExecute = (e) -> {
        this.spr.get_anim().stopWithStateAnims();
        this.get_mvWalk().hJump(-this.dir * cast(inf3.props.distance, Float), 0.6, 1.4, false);
        a2.playReleaseSfx(null, null);
        return;
    };
        s.setTimers(inf3.charge, inf3.coolDown, null);
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var s2: OldSkill = super.createOldSkill(inf4.id, function(value: Float): Void {
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 9711313);
            var teleportToCx: Int = this.teleportTo.cx;
            var dir3: Int;
            if (this.cx < teleportToCx) {
                dir3 = 1;
            } else {
                var teleportToCx2: Int = this.teleportTo.cx;
                if (teleportToCx2 < this.cx) {
                    dir3 = -1;
                } else {
                    dir3 = this.dir;
                }
            }
            var dir4: Int = (dir3 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
            this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
            this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_tp, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            s.playReleaseSfx(null, null);
            this.interruptRunningEliteSkills();
        });
        s2.useSoundsFromMob(inf4);
        s2.setTimers(inf4.charge, inf4.coolDown, null);
        s2.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 9711313); };
        s2.dynOnChargeStart = () -> {
        var dist: Float;
        var distSq: Float;
        var inRange: Bool;
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_tp_charge, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        for (e in (cast this._level.entitiesByClass.get(11511) : Array<en.mob.Ninja>)) {
            if (e != this) {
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
                inRange = dist <= 5.0;
            } else {
                inRange = false;
            }
            if (inRange) {
                var eCd: tool.Cooldown = e.cd;
                var eCd2: tool.Cooldown = e.cd;
                eCd.setF("blockTeleport", cast(inf4.props.stunTime, Float) * (0.8 + Math.random() * 0.3999999999999999) * eCd2.baseFps, false);
            }
        }
        return;
    };
    }

    public function cancelCrawl(): Void {
        this.crawlX = -1;
        super.enableRepelling();
    }

    public override function aiLocked(): Bool {
        return super.aiLocked() || this.crawlX >= 0;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var flag: Bool;
        if (this.life > 0 && !this.destroyed && a.source != null && Std.is(a.source, en.Hero)) {
            var aSource2: Entity = a.source;
            var dist: Float;
            if (aSource2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aSource2 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (aSource2.cx + aSource2.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aSource2.cy + aSource2.yr - 0.020833333333333332 * aSource2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist <= 9.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var aSource3: Entity = a.source;
            flag2 = aSource3.dir == ((this.cx + this.xr) * 24.0 < (aSource3.cx + aSource3.xr) * 24.0 ? -1 : 1);
        } else {
            flag2 = false;
        }
        var tooFar: Bool;
        if (flag2) {
            var aSource4: Entity = a.source;
            var aSource: Entity = a.source;
            var dir: Int = (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var absDiff: Float;
            if (aSource4.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var aSourceCellX: Float;
                aSourceCellX = aSource4.cx + aSource4.xr;
                var left: Int;
                if (dir == -1) {
                    left = aSource4.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = aSource4.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = aSourceCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            tooFar = absDiff >= 3.0;
        } else {
            tooFar = false;
        }
        if (tooFar) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("wantToFlee", 2.0 * this.cd.baseFps, false);
        }
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag || super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var inRange: Bool;
            if (super.canTeleportNow() && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf()) {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var dist: Float;
                if (aTarget5 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget5 == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var dx: Float;
                        dx = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget5.cy + aTarget5.yr - roundtripScale * aTarget5.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                inRange = dist <= 40.0;
            } else {
                inRange = false;
            }
            if (inRange && super.getOldSkill("teleport").isReady() && !this.cd.has("blockTeleport") && !this.cd.hasSetS("teleportCheck", 0.3, false) && !super.moveBlocked()) {
                var pfCells: Array<Int>;
                pfCells = ([] : Array<Int>);
                var pf: Platform;
                pf = this.aTarget.get_pf();
                var x: { function hasNext(): Bool; function next(): Int; };
                x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                while (x.hasNext()) {
                    var x2: Int;
                    x2 = x.next();
                    pfCells.push(x2);
                }
                var dh: tool.DecisionHelper<Int> = new tool.DecisionHelper<Int>((cast pfCells : Array<Int>));
                dh.score(function(c1) return c1 == this.aTarget.cx ? -10.0 : 0.0);
                dh.score(function(c2) {
                    var d: Int = c2 - this.aTarget.cx;
                    return (d < 0 ? -d : d) < 3 ? -5.0 : 0.0;
                });
                dh.score(function(c3) return this.aTarget.dir == -1 && this.aTarget.cx < c3 || this.aTarget.dir == 1 && c3 < this.aTarget.cx ? 3.0 : 0.0);
                dh.score(function(c4) {
                    var d: Int = c4 - this.aTarget.cx;
                    return -(d < 0 ? -d : d);
                });
                var x2: Null<Int>;
                x2 = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
                if (x2 != null) {
                    if (this.teleportTo == null) {
                        this.teleportTo = new tool.CPoint(0, 0);
                    }
                    var teleportTo: tool.CPoint;
                    teleportTo = this.teleportTo;
                    var walkY2: Int;
                    walkY2 = this.aTarget.get_pf().walkY;
                    teleportTo.cx = cast(x2, Int);
                    teleportTo.cy = walkY2;
                    super.getOldSkill("teleport").prepare(null);
                }
            }
            if (this.aTarget.get_pf() == super.get_pf()) {
                if (!this.cd.has("crawlLock") && !super.hasSkillCharging() && super.getOldSkill("crawl").isReady()) {
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var dist: Float;
                    if (aTarget6 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget6 == null) {
                            distSq = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var dx: Float;
                            dx = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                            var centerY: Float;
                            centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget6.cy + aTarget6.yr - roundtripScale * aTarget6.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    var flag3: Bool;
                    if (dist <= 9.0) {
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        flag3 = aTarget2.dir == ((aTarget2.cx + aTarget2.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                    } else {
                        flag3 = false;
                    }
                    var tooFar: Bool;
                    if (flag3) {
                        var aTarget7: Entity;
                        aTarget7 = this.aTarget;
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        var dir3: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (aTarget7.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var aTargetCellX: Float;
                            aTargetCellX = aTarget7.cx + aTarget7.xr;
                            var left: Int;
                            if (dir3 == -1) {
                                left = aTarget7.get_pf().left;
                            } else {
                                var pf2: Platform;
                                pf2 = aTarget7.get_pf();
                                left = pf2.left + pf2.wid - 1 + 1;
                            }
                            var diff: Float;
                            diff = aTargetCellX - left;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        tooFar = absDiff >= 3.0;
                    } else {
                        tooFar = false;
                    }
                    if (tooFar) {
                        if (this.cd.has("wantToFlee")) {
                            super.getOldSkill("crawl").prepare(null);
                        } else {
                            for (e in (cast this._level.entitiesByClass.get(11511) : Array<en.mob.Ninja>)) {
                                var inRange: Bool;
                                if (e != this) {
                                    var dist: Float;
                                    if (e == null) {
                                        dist = 99999.0;
                                    } else {
                                        var distSq: Float;
                                        if (e == null) {
                                            distSq = 99999.0;
                                        } else {
                                            var roundtripScale: Float = 0.020833333333333332;
                                            var dx: Float;
                                            dx = this.cx + this.xr - (e.cx + e.xr);
                                            var centerY: Float;
                                            centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                                            distSq = dx * dx + centerY * centerY;
                                        }
                                        dist = Math.sqrt(distSq);
                                    }
                                    inRange = dist <= 6.0;
                                } else {
                                    inRange = false;
                                }
                                var flag6: Bool;
                                if (inRange) {
                                    var aTarget8: Entity;
                                    aTarget8 = this.aTarget;
                                    var aTarget9: Entity;
                                    aTarget9 = this.aTarget;
                                    var dir4: Int = (aTarget8 == null ? e.dir : ((e.cx + e.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                                    var dir5: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                                    flag6 = dir4 == dir5;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    super.getOldSkill("crawl").prepare(null);
                                    return;
                                }
                            }
                        }
                    }
                }
                var inRange: Bool;
                if (!this.cd.has("jumpLock") && !super.hasSkillCharging()) {
                    var aTarget10: Entity;
                    aTarget10 = this.aTarget;
                    var dist: Float;
                    if (aTarget10 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget10 == null) {
                            distSq = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var dx: Float;
                            dx = this.cx + this.xr - (aTarget10.cx + aTarget10.xr);
                            var centerY: Float;
                            centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget10.cy + aTarget10.yr - roundtripScale * aTarget10.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    inRange = dist <= 5.0;
                } else {
                    inRange = false;
                }
                var flag8: Bool;
                if (inRange) {
                    var aTarget11: Entity;
                    aTarget11 = this.aTarget;
                    var dir: Int;
                    dir = this.dir;
                    var dir6: Int = (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1));
                    flag8 = dir == dir6;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var aTarget12: Entity;
                    aTarget12 = this.aTarget;
                    var dir7: Int = (aTarget12 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget12.cx + aTarget12.xr) * 24.0 ? -1 : 1));
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float;
                        cellX = this.cx + this.xr;
                        var left2: Int;
                        if (-dir7 == -1) {
                            left2 = super.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = super.get_pf();
                            left2 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = cellX - left2;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    var flag9: Bool;
                    if (absDiff > 4.0 && super.getOldSkill("jumpBack").isReady()) {
                        if (Std.is(this.aTarget, en.Hero)) {
                            var aTarget4: en.Hero;
                            aTarget4 = (cast this.aTarget : en.Hero);
                            if (en.Hero.MAX_NEARBY_DIST < 5) {
                                throw 'Cannot count nearby mobs at dist ${5} (max=${en.Hero.MAX_NEARBY_DIST})';
                            }
                            flag9 = aTarget4.nearbyMobCounts[5] >= 3;
                        } else {
                            flag9 = true;
                        }
                    } else {
                        flag9 = false;
                    }
                    if (flag9) {
                        for (e in (cast this._level.entitiesByClass.get(11511) : Array<en.mob.Ninja>)) {
                            var inRange: Bool;
                            if (e != this) {
                                var dist: Float;
                                if (e == null) {
                                    dist = 99999.0;
                                } else {
                                    var distSq: Float;
                                    if (e == null) {
                                        distSq = 99999.0;
                                    } else {
                                        var roundtripScale: Float = 0.020833333333333332;
                                        var dx: Float;
                                        dx = this.cx + this.xr - (e.cx + e.xr);
                                        var centerY: Float;
                                        centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                                        distSq = dx * dx + centerY * centerY;
                                    }
                                    dist = Math.sqrt(distSq);
                                }
                                inRange = dist <= 3.0;
                            } else {
                                inRange = false;
                            }
                            if (inRange) {
                                var eCd: tool.Cooldown;
                                eCd = e.cd;
                                var frames: Float;
                                frames = Math.ffloor(e.cd.baseFps * 1000.0) / 1000.0;
                                var toolCdInst: tool.Cooldown.ToolCdInst;
                                toolCdInst = eCd.fastCheck.get(eCd.key("jumpLock"));
                                if (toolCdInst != null && frames < toolCdInst.frames && false) {
                                    continue;
                                }
                                if (frames <= 0.0 && toolCdInst != null) {
                                    if (toolCdInst != null) {
                                        eCd.cdList.remove(toolCdInst);
                                        toolCdInst.frames = 0.0;
                                        eCd.fastCheck.remove(toolCdInst.k);
                                    }
                                } else {
                                    if (toolCdInst != null) {
                                        toolCdInst.frames = frames;
                                    } else {
                                        var cdInst: tool.Cooldown.ToolCdInst;
                                        cdInst = new tool.Cooldown.ToolCdInst(538968064, frames);
                                        eCd.fastCheck.set(eCd.key("jumpLock"), cdInst);
                                        eCd.cdList.push(cdInst);
                                    }
                                }
                            }
                        }
                        super.getOldSkill("jumpBack").prepare(null);
                    }
                }
                var flag11: Bool;
                if (!this.cd.has("avoiding")) {
                    var aTarget13: Entity;
                    aTarget13 = this.aTarget;
                    var dist: Float;
                    if (aTarget13 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (aTarget13 == null) {
                            distSq = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var dx: Float;
                            dx = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                            var centerY: Float;
                            centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget13.cy + aTarget13.yr - roundtripScale * aTarget13.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag11 = dist <= 3.0;
                } else {
                    flag11 = true;
                }
                if (flag11) {
                    super.lookAtDelayed(this.aTarget);
                    this.move.stop();
                } else {
                    this.move.goto(this.aTarget.cx, this.aTarget.cy);
                }
            } else {
                var dx: Float;
                dx = this.cx - this.aTarget.cx;
                if ((dx < 0.0 ? -dx : dx) <= 4.0) {
                    this.move.stop();
                } else {
                    var aTarget14: Entity;
                    aTarget14 = this.aTarget;
                    var dir8: Int = (aTarget14 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget14.cx + aTarget14.xr) * 24.0 ? -1 : 1));
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float;
                        cellX = this.cx + this.xr;
                        var left3: Int;
                        if (dir8 == -1) {
                            left3 = super.get_pf().left;
                        } else {
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            left3 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = cellX - left3;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (absDiff <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        var move: tool.AutoMove;
                        move = this.move;
                        var pf5: Platform;
                        pf5 = super.get_pf();
                        var aTarget15: Entity;
                        aTarget15 = this.aTarget;
                        move.goto(((aTarget15 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget15.cx + aTarget15.xr) * 24.0 ? -1 : 1)) == -1 ? pf5.left : pf5.left + pf5.wid - 1), super.get_pf().walkY);
                    }
                }
            }
        }
        return;
    }

    public override function fixedUpdate(): Void {
        if (this.crawlX >= 0) {
            this.bdx = this.bdy = 0.0;
        }
        super.fixedUpdate();
        if (this.crawlX >= 0 && (super.moveBlocked() || super.isUnconscious())) {
            this.cancelCrawl();
        }
        if (this.crawlX >= 0) {
            if (this.cx == this.crawlX) {
                this.dx *= 0.5;
                super.lookAt(this.aTarget);
                this.cancelCrawl();
            } else {
                this.dx += 0.45 * (this.crawlX < this.cx ? -1 : 1);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Ninja.__eclids;
    }
}
