// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.LifeBar;

class SewerTtcl extends en.Mob {
    public static function canSpawnAt(level_: pr.Level, cx: Int, cy: Int): tool.CPoint {
        var level_Map: LevelMap = level_.map;
        var pf: Platform = level_Map.platformGrid[cx + cy * level_Map.wid];
        if (pf == null) {
            return null;
        }
        var level_Map2: LevelMap = level_.map;
        var n: Int = cy + 1;
        var flag: Bool;
        if (cx >= 0 && cx < level_Map2.wid && n >= 0 && n < level_Map2.hei) {
            if (cx >= 0 && cx < level_Map2.wid && n >= 0 && n < level_Map2.hei) {
                if (level_Map2.collisions[cx + n * level_Map2.wid] & 8 != 0) {
                    if (level_Map2.hasColl(cx, n + 1)) {
                        flag = ({ var probeY: Int = n - 1; cx >= 0 && cx < level_Map2.wid && probeY >= 0 && probeY < level_Map2.hei && level_Map2.collisions[cx + probeY * level_Map2.wid] & 512 != 0; });
                    } else {
                        flag = true;
                    }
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
            var notPassThrough: Array<{ var cx: Int; var wid: Int; }> = ([] : Array<{ var cx: Int; var wid: Int; }>);
            var count: Int = 0;
            for (i in 0...pf.wid) {
                var level_Map3: LevelMap;
                level_Map3 = level_.map;
                var n2: Int;
                n2 = pf.left + i;
                var n3: Int;
                n3 = cy + 1;
                var flag2: Bool;
                if (n2 >= 0 && n2 < level_Map3.wid && n3 >= 0 && n3 < level_Map3.hei) {
                    if (n2 >= 0 && n2 < level_Map3.wid && n3 >= 0 && n3 < level_Map3.hei) {
                        if (level_Map3.collisions[n2 + n3 * level_Map3.wid] & 8 != 0) {
                            if (level_Map3.hasColl(n2, n3 + 1)) {
                                flag2 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < level_Map3.wid && probeY >= 0 && probeY < level_Map3.hei && level_Map3.collisions[n2 + probeY * level_Map3.wid] & 512 != 0; });
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                if (!flag2) {
                    count++;
                } else {
                    if (count > 0) {
                        notPassThrough.push({ cx: i - count, wid: count });
                        count = 0;
                    }
                }
            }
            if (notPassThrough.length == 0) {
                return null;
            }
            notPassThrough.sort(((((a, b) -> a.wid - b.wid) == null ? null : (a, b) -> a.wid - b.wid)));
            var spanWid: Int = notPassThrough[0].wid;
            var spanX: Int = notPassThrough[0].cx;
            cx = spanX + Std.random(spanWid + 1);
        }
        if (level_.map.hasColl(cx, cy)) {
            return null;
        }
        return new tool.CPoint(cx, cy);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.SewerTtcl {
        var e: en.mob.SewerTtcl = new en.mob.SewerTtcl(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public var isInGround: Bool;
    @:s public var bLevel: Int;
    @:s public var idLevel: String;
    @:s public var heiC: Int;
    public var destX: Null<Int>;
    public var timeLeftOffGround: Float;
    public var fxSweep: HSprite;
    public var fxSweepVisible: Bool;
    public var strokeAtk: tool.skill.OldMobSkill;
    public var isStrokeAttk: Bool;
    public var isSweepingAttk: Bool;
    public var sweepArea: tool.Area;
    public var sweepAtk: tool.skill.OldMobSkill;
    public var sweepBeginX: Int;
    public var sweepEndX: Int;
    public var resistRoot: Float = 0.6;
    public var resistStun: Float = 0.2;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "SewerTtcl", dmgTier, lifeTier);
        this.heiC = 3;
        this.hei = 0.0;
        this.radius = 0.0;
        this.bLevel = 1;
        this.multGlobalCD = 0.0;
        var flag: Bool;
        if (this.bLevel < 2) {
            var random: Float = Math.random();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = random < cast(this._infos.props.prct, Float);
        } else {
            flag = false;
        }
        if (flag) {
            this.levelUp();
        }
    }

    public static var __eclids: Array<Int> = [42996, 32068, 38538];

    public function set_isInGround(v: Bool): Bool {
        var _tween: Tween;
        if (v) {
            this.radius = 0.0;
            this.hei = this.radius;
            _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.sprScaleY;
            }, function(_setV: Dynamic): Void {
                this.sprScaleY = cast(_setV, Float);
            }, null, 0.0, 50.0);
            super.removeAllAffects(23);
            super.removeAllAffects(8);
            super.removeAllAffects(15);
            super.setAffectS(5, 99999.0);
            super.removeAllAffects(88);
        } else {
            _tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.sprScaleY;
            }, function(_setV: Dynamic): Void {
                this.sprScaleY = cast(_setV, Float);
            }, null, 0.75, 50.0);
            this.hei = this.heiC * 24;
            this.radius = this.hei * 0.25;
            super.setAffectResist(23, 0.0);
            super.setAffectResist(8, this.resistStun);
            super.setAffectResist(15, this.resistRoot);
            super.removeAllAffects(5);
        }
        this.isInGround = v;
        return v;
    }

    public override function init(): Void {
        this.fxSweepVisible = false;
        this.isSweepingAttk = false;
        this.isStrokeAttk = false;
        super.init();
        this.set_isInGround(true);
        var newPos: tool.CPoint = en.mob.SewerTtcl.canSpawnAt(this._level, this.cx, this.cy);
        if (newPos == null) {
            super.destroy();
            return;
        }
        super.setPosCase(newPos.cx, newPos.cy, null, null);
        this.delayer.addS(null, function() {
        var e: Event = this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_beholder_tentacleloop.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
        e.volume = 0.0;
        e.holdWhile(this.isAlive, true, 0.25, function(chan: hxd.snd.Channel) {
        var sqSpeed: Float = this.dx * this.dx + this.dy * this.dy;
        var target: Float = (sqSpeed > 0.0 ? 0.33 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
        });
    }, Math.random() * 0.33);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var strokeArea: tool.Area = new tool.Area(48.0, (this.heiC * 24 : Float));
        strokeArea.setRelativePos(this, 0.0, 0.0);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("stroke");
        this.strokeAtk = super.createOldMobSkill(inf);
        this.strokeAtk.areas.push(strokeArea);
        this.strokeAtk.dynOnChargeStart = function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); };
        this.strokeAtk.dynOnExecute = (this_) -> {
        var n: Float;
        var value: Float;
        this.set_isInGround(false);
        this.isStrokeAttk = true;
        var lockAiAfter2: Float = inf.lockAiAfter;
        switch (this.bLevel) {
            case 1:
                n = 1.0;
            case 2:
                n = 0.75;
            case 3:
                n = 0.5;
            default:
                throw "this bLevel " + this.bLevel + " is not handled";
        }
        this.lockAiS(lockAiAfter2 * n + 0.5);
        this._level.fx.tentacleOut((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 20.0);
        var anim: AnimManager = this.spr.get_anim();
        anim.play("groundTentacleAtk" + this.idLevel, null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 30.0;
        }
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var lockAiAfter3: Float = inf.lockAiAfter;
        switch (this.bLevel) {
            case 1:
                value = 1.0;
            case 2:
                value = 0.75;
            case 3:
                value = 0.5;
            default:
                throw "this bLevel " + this.bLevel + " is not handled";
        }
        cd2._setF(2074083328, lockAiAfter3 * value * cd3.baseFps, false);
        this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_beholder_tentaclepop.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
        return;
    };
        this.strokeAtk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        this.strokeAtk.dynOnInterrupt = function(_arg: Float) {
        var value2: Float;
        if (this.isStrokeAttk) {
            this.delayer.cancelEverything();
            this.set_isInGround(true);
            this.isStrokeAttk = false;
            this.unlockAi();
            this.strokeAtk.startCooldown(null);
            var arg0StrokeAtk: tool.skill.OldMobSkill = this.strokeAtk;
            var value3: Float = 1.0 + Math.random();
            var arg0BLevel: Int = this.bLevel;
            switch (arg0BLevel) {
                case 1:
                    value2 = 1.0;
                case 2:
                    value2 = 0.5;
                case 3:
                    value2 = 0.0;
                default:
                    throw "this bLevel " + this.bLevel + " is not handled";
            }
            arg0StrokeAtk.coolDownF *= value3 * value2;
        }
    };
        this.strokeAtk.canUse = () -> !this.isSweepingAttk;
        if (!this.isPfLongEnoughForSweep()) {
            return;
        }
        this.sweepArea = new tool.Area(24.0, 0.5 * this.heiC * 24.0);
        this.sweepArea.setRelativePos(this, 0.0, 0.0);
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("sweep");
        this.sweepAtk = super.createOldMobSkill(inf1);
        this.sweepAtk.dynOnExecute = function(_arg: Float) {
        var left2: Int;
        this.isSweepingAttk = true;
        var left: Int = this.getPfEnd(-1);
        var right: Int = this.getPfEnd(1);
        var n: Int = this.aTarget.cx - left;
        var n2: Int = this.aTarget.cx - right;
        if ((n < 0 ? -n : n) > (n2 < 0 ? -n2 : n2)) {
            left2 = left;
        } else {
            left2 = right;
        }
        this.sweepBeginX = left2;
        this.move.goto(this.sweepBeginX, this.cy);
    };
        this.sweepAtk.canUse = function(): Bool {
        if (this.get_pf() == null) {
            return false;
        }
        if (this.isStrokeAttk) {
            return false;
        }
        var inlineL41: Array<en.mob.SewerTtcl> = pr.Level.inlineL41(this._level.entitiesByClass, 42996);
        for (ttcl in inlineL41) {
            if (ttcl.isSweepingAttk) {
                return false;
            }
        }
        return true;
    };
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.iceClones != null) {
            for (iceClone in this.iceClones) {
                var e2: HSprite;
                e2 = iceClone.e;
                if (e2 != null && e2.parent != null) {
                    e2.parent.removeChild(e2);
                }
            }
        }
        this.iceClones = null;
        var idLevel: String = switch (this.bLevel) {
            case 1: "A";
            case 2: "B";
            case 3: "C";
            default: "A";
        }
        this.idLevel = idLevel;
        super.initSprite(Assets.lib.get("atlas/beholder.atlas"), ("groundTentacleIdle" + this.idLevel), 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("groundTentacleIdle" + this.idLevel, 0, this.getSpeedAnim(), null);
        this.spr.get_anim().registerTransition("groundTentacleAtk" + this.idLevel, "groundTentacleIdle" + this.idLevel, "groundTentacleAtkIdle" + this.idLevel, null, null, null);
        var spr: HSprite = this.spr;
        spr.scaleX = 0.75;
        spr.scaleY = 0.75;
        this.sprScaleY = (this.isInGround ? 0.0 : 0.75);
        if (this.sweepAtk != null) {
            var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxDashBeholderA", 0);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.fxSweep = hSprite;
            var fxSweepPivot: SpritePivot = this.fxSweep.pivot;
            fxSweepPivot.centerFactorX = 1.0;
            fxSweepPivot.centerFactorY = 1.0;
            fxSweepPivot.usingFactor = true;
            fxSweepPivot.isUndefined = false;
            this.fxSweep.get_anim().play("fxDashBeholderA", null, null).loop(null);
            this.fxSweep.get_anim().genSpeed = 0.5;
            this.fxSweep.alpha = 0.0;
            this._level.scroller.addChildAt(this.fxSweep, Const.DP_ROOM_MAIN);
        }
        super.set_easeSpritePos(true);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "endStroke":
                if (this.isStrokeAttk) {
                    this.delayer.cancelEverything();
                    this.set_isInGround(true);
                    this.isStrokeAttk = false;
                    super.unlockAi();
                    this.strokeAtk.startCooldown(null);
                    var strokeAtk: tool.skill.OldMobSkill = this.strokeAtk;
                    var coolDownF: Float = 1.0 + Math.random();
                    var mult: Float;
                    switch (this.bLevel) {
                        case 1:
                            mult = 1.0;
                        case 2:
                            mult = 0.5;
                        case 3:
                            mult = 0.0;
                        default:
                            throw "this bLevel " + this.bLevel + " is not handled";
                    }
                    strokeAtk.coolDownF *= coolDownF * mult;
                }
            case "endSweeping":
                if (this.isSweepingAttk) {
                    this.set_isInGround(true);
                    this.isSweepingAttk = false;
                    this.sweepAtk.startCooldown(null);
                }
        }
    }

    public inline function setGenSpeed(anim: AnimManager, v: Float): Void {
        anim.genSpeed = v;
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 133 && this.fxSweep != null) {
            var anim: AnimManager = this.fxSweep.get_anim();
            this.setGenSpeed(anim, isActive ? super.get_slowFactor() : 0.5);
        }
        if ((x == 23 || x == 8 || x == 15) && this.isStrokeAttk) {
            if (isActive) {
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(2074083328);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                this.timeLeftOffGround = frames / this.cd.baseFps;
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(2074083328);
                if (this.fxSweep != null) {
                    this.setGenSpeed(this.fxSweep.get_anim(), 0.0);
                }
            } else {
                if (this.fxSweep != null) {
                    this.setGenSpeed(this.fxSweep.get_anim(), 0.5);
                }
                this.cd._setS(2074083328, this.timeLeftOffGround, false);
            }
        }
        if (x == 24 && this.fxSweep != null) {
            this.setGenSpeed(this.fxSweep.get_anim(), isActive ? 0.05 : 0.5);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public override function behaviourAi(): Void {
        var left: Int;
        var pf: Platform;
        var flag: Bool;
        var flag2: Bool;
        if (this.life <= 0 || this.destroyed || super.aiLocked() || this.isSweepingAttk || this.isStrokeAttk) {
            return;
        }
        if (!super.hasSkillCharging() && !this.isSweepingAttk) {
            if (!this.strokeAtk.isReady()) {
                if (super.get_pf() != null && (this.destX == null || this.cx == this.destX)) {
                    left = super.get_pf().left;
                    pf = super.get_pf();
                    this.destX = left + Std.random(pf.left + pf.wid - 1 - left + 1);
                } else {
                    this.move.goto(cast(this.destX, Int), this.cy);
                }
            } else {
                super.behaviourAi();
            }
        }
        if (this.aTarget != null) {
            var aTarget: Entity = this.aTarget;
            flag = aTarget.life > 0 && !aTarget.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.aTarget.get_pf() == super.get_pf() && !super.hasSkillCharging() && !this.isStrokeAttk && !this.isSweepingAttk) {
            if (this.sweepAtk != null && this.sweepAtk.isReady() && this.sweepAtk.canUse()) {
                this.sweepAtk.prepare(null);
            } else {
                if (this.strokeAtk != null && this.strokeAtk.isReady() && this.strokeAtk.getTouchingAreaFor(this.aTarget) != null) {
                    this.strokeAtk.prepareOnOwnerTarget(null, null);
                }
            }
        }
        var map: LevelMap = this._level.map;
        var n: Int = this.cx + this.dir;
        var n2: Int = this.cy + 1;
        if (n >= 0 && n < map.wid && n2 >= 0 && n2 < map.hei) {
            if (n >= 0 && n < map.wid && n2 >= 0 && n2 < map.hei) {
                if (map.collisions[n + n2 * map.wid] & 8 != 0) {
                    if (map.hasColl(n, n2 + 1)) {
                        flag2 = n >= 0 && n < map.wid && n2 - 1 >= 0 && n2 - 1 < map.hei && map.collisions[n + (n2 - 1) * map.wid] & 512 != 0;
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            if (this.isSweepingAttk) {
                if (this.cx == this.sweepBeginX && this.isInGround) {
                    return;
                }
                if (this.isSweepingAttk) {
                    this.set_isInGround(true);
                    this.isSweepingAttk = false;
                    this.sweepAtk.startCooldown(null);
                }
            }
            this.move.stop();
            var dir: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isSweepingAttk && super.get_pf() != null) {
            if (this.cx == this.sweepBeginX && this.isInGround) {
                var dir: Int;
                dir = ((this.sweepBeginX == super.get_pf().left + 1 ? 1 : -1) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir) {
                    this.onDirChange(dir);
                }
                @:bypassAccessor this.dir = dir;
                var flag: Bool;
                if (this.aTarget != null) {
                    var aTarget: Entity;
                    aTarget = this.aTarget;
                    var dir2: Int = (aTarget == null ? this.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    flag = dir2 != this.dir;
                } else {
                    flag = true;
                }
                if (flag) {
                    if (this.isSweepingAttk) {
                        this.set_isInGround(true);
                        this.isSweepingAttk = false;
                        this.sweepAtk.startCooldown(null);
                    }
                    return;
                }
                this.sweepEndX = this.getPfEnd(this.dir);
                this.move.goto(this.sweepEndX, this.cy);
                this.set_isInGround(false);
                this.spr.get_anim().play("groundTentacleDash" + this.idLevel, null, null).loop(null);
            } else {
                if (this.cx == this.sweepEndX && !this.isInGround) {
                    if (this.isSweepingAttk) {
                        this.set_isInGround(true);
                        this.isSweepingAttk = false;
                        this.sweepAtk.startCooldown(null);
                    }
                } else {
                    if (!this.move.hasTarget()) {
                        if (!this.isInGround) {
                            this.move.goto(this.sweepEndX, this.cy);
                        } else {
                            this.move.goto(this.sweepBeginX, this.cy);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.lifeBar != null) {
            var lifeBar: LifeBar = this.lifeBar;
            lifeBar.visible = !this.isInGround && this.life > 0 && !this.destroyed;
            lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
            for (line in lifeBar.lines) {
                line.visible = lifeBar.visible;
            }
        }
        if (this.isInGround && !this.cd._hasSetF(2076180480, 0.05 * this.cd.baseFps, false)) {
            this._level.fx.dirtSpout((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, (this.dx != 0.0 ? 20.0 : 10.0));
        }
        if (this.fxSweep != null) {
            var fxSweep2: HSprite = this.fxSweep;
            fxSweep2.x = this.spr.x;
            fxSweep2.y = this.spr.y;
            if (!this.isInGround && this.isSweepingAttk && this.dx != 0.0) {
                var fxSweep3: HSprite;
                fxSweep3 = this.fxSweep;
                fxSweep3.scaleX = this.dir;
                if (!this.fxSweepVisible) {
                    this.fxSweepVisible = true;
                    var tw2: Tweenie;
                    tw2 = this.tw;

                    tw2.create_(function(): Dynamic { return this.fxSweep.alpha; }, function(alpha: Dynamic): Void { this.fxSweep.alpha = cast(alpha, Float); }, null, 0.5, null, 200.0);
                }
            } else {
                if (this.fxSweepVisible) {
                    this.fxSweepVisible = false;
                    var tw3: Tweenie;
                    tw3 = this.tw;

                    tw3.create_(function(): Dynamic { return this.fxSweep.alpha; }, function(alpha: Dynamic): Void { this.fxSweep.alpha = cast(alpha, Float); }, null, 0.0, null, 200.0);
                }
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.fxSweep != null) {
            var fxSweep: HSprite = this.fxSweep;
            if (fxSweep != null && fxSweep.parent != null) {
                fxSweep.parent.removeChild(fxSweep);
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (dir != this.dir) {
            return;
        }
        super.contactAttack(e);
        var flag: Bool;
        if (this.isSweepingAttk) {
            var dx2: Float = this.dx;
            flag = (dx2 < 0.0 ? -dx2 : dx2) >= 0.05;
        } else {
            flag = false;
        }
        if (flag) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("sweep");
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this._level.game.hero);
            Boot.ME.slowMo(0.4, 0.3, true, null);
            if (Std.is(e, en.Hero)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(2078277632, 0.2 * this.cd.baseFps, false);
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (!this.isInGround) {
            return super.canBeHitBy(by);
        }
        return false;
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return !Std.is(e, en.mob.SewerTtcl);
    }

    public override function getMoveSpeedMul(): Float {
        if (this.isSweepingAttk) {
            return super.getMoveSpeedMul() * this.bLevel;
        }
        return super.getMoveSpeedMul() * (this.strokeAtk.coolDownF > 0.0 ? 0.5 : 1.0) * this.bLevel * 0.75;
    }

    public function levelUp(): Int {
        var life3: Float;
        var value: Float;
        var bLevel3: Int = ++this.bLevel;
        this.bLevel = (bLevel3 < 3 ? bLevel3 : 3);
        this.resistStun = this.bLevel * 0.2;
        var oldRatio: Float = super.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life: Dynamic = this._infos.life;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        if (life == null) {
            life3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(life);
            switch (typeof) {
                case TInt, TFloat:
                    life3 = cast(life, Float);
                case TBool:
                    life3 = (cast(life, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var life4: Array<Float> = life;
                    if (life4.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            life3 = life4[0];
                        } else {
                            var life5: Float = life4[0];
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                value = 0.9 + rand.rand() * 0.20000000000000007;
                            }
                            var value2: Float = life5 * value;
                            var value3: Float = (Type.typeof(life4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            life3 = value3;
                        }
                    } else {
                        if (flag) {
                            life3 = (life4[0] + life4[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var life6: Float = life4[0];
                                var life7: Float = life4[1];
                                life3 = life6 + Math.random() * (life7 - life6);
                            } else {
                                var life8: Float = life4[0];
                                life3 = life8 + rand.rand() * (life4[1] - life8);
                            }
                        }
                    }
                case TClass(String):
                    life3 = cast(Std.parseInt("0x" + (life == null ? null : Std.string(life)).substr(1, 999)), Int);
                default:
                    life3 = 0.0;
            }
        }
        super.initLife(Const.scaleMobLifeToTier(life3, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) + (this.bLevel - 1)), null);
        this.life = Const.getIdealMobTier(Std.int(this.maxLife * oldRatio));
        if (this.iceClones != null) {
            for (iceClone in this.iceClones) {
                var e2: HSprite = iceClone.e;
                if (e2 != null && e2.parent != null) {
                    e2.parent.removeChild(e2);
                }
            }
        }
        this.iceClones = null;
        var bLevel: Int = this.bLevel;
        var idLevel: String = switch (bLevel) {
            case 1: "A";
            case 2: "B";
            case 3: "C";
            default: "A";
        }
        this.idLevel = idLevel;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var str: String = "groundTentacleIdle" + this.idLevel;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, str, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("groundTentacleIdle" + this.idLevel, 0, this.getSpeedAnim(), null);
        this.spr.get_anim().registerTransition("groundTentacleAtk" + this.idLevel, "groundTentacleIdle" + this.idLevel, "groundTentacleAtkIdle" + this.idLevel, null, null, null);
        var spr: HSprite = this.spr;
        spr.scaleX = 0.75;
        spr.scaleY = 0.75;
        this.sprScaleY = (this.isInGround ? 0.0 : 0.75);
        return this.bLevel;
    }

    public function getSpeedAnim(): Float {
        var bLevel: Int = this.bLevel;
        switch (bLevel) {
            case 1:
                return 1.0;
            case 2:
                return 1.5;
            case 3:
                return 2.0;
            default:
                return 1.0;
        }
    }

    public function getPfEnd(dir: Int): Int {
        var flag: Bool;
        var flag2: Bool;
        var end: Int = this.cx;
        var tooFar: ((Int) -> Bool) = (this_) -> {
            if (dir == -1 && this.get_pf().left + 1 >= this_) {
                return true;
            }
            if (dir == 1) {
                var pf: Platform = this.get_pf();
                return this_ >= pf.left + pf.wid - 1 - 1;
            }
            return false;
        };
        while (true) {
            var tooFar2: Bool = tooFar(end);
            if (!tooFar2) {
                var map: LevelMap = this._level.map;
                var n: Int = end + dir;
                var n2: Int = this.cy + 1;
                if (n >= 0 && n < map.wid && n2 >= 0 && n2 < map.hei) {
                    if (map.collisions[n + n2 * map.wid] & 8 != 0) {
                        if (map.hasColl(n, n2 + 1)) {
                            flag = n >= 0 && n < map.wid && n2 - 1 >= 0 && n2 - 1 < map.hei && map.collisions[n + (n2 - 1) * map.wid] & 512 != 0;
                        } else {
                            flag = true;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            if (!flag2) {
                break;
            }
            end += dir;
        }
        return end;
    }

    public function isPfLongEnoughForSweep(): Bool {
        var self = this;
        if (super.get_pf() == null) {
            return false;
        }
        var rightCount: Int = 0;
        while (true) {
            var n: Int = this.cx + rightCount + 1;
            var cy2: Int = this.cy;
            var levelMap: LevelMap = (self._level == null ? null : self._level.map);
            var flag: Bool;
            if (levelMap.hasColl(n, cy2 + 1)) {
                var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                flag = !(levelMap2.hasColl(n, cy2));
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                var n2: Int = cy2 + 1;
                var flag3: Bool;
                if (n >= 0 && n < levelMap3.wid && cy2 + 1 >= 0 && cy2 + 1 < levelMap3.hei) {
                    if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                        if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(n, n2 + 1)) {
                                flag3 = n >= 0 && n < levelMap3.wid && n2 - 1 >= 0 && n2 - 1 < levelMap3.hei && levelMap3.collisions[n + (n2 - 1) * levelMap3.wid] & 512 != 0;
                            } else {
                                flag3 = true;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
                flag2 = !flag3;
            } else {
                flag2 = false;
            }
            if (!flag2) {
                break;
            }
            rightCount++;
        }
        var leftCount: Int = 0;
        while (true) {
            var n3: Int = this.cx - leftCount - 1;
            var cy3: Int = this.cy;
            var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
            var flag4: Bool;
            if (levelMap4.hasColl(n3, cy3 + 1)) {
                var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                flag4 = !(levelMap5.hasColl(n3, cy3));
            } else {
                flag4 = false;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap6: LevelMap = (self._level == null ? null : self._level.map);
                var n4: Int = cy3 + 1;
                var flag6: Bool;
                if (n3 >= 0 && n3 < levelMap6.wid && cy3 + 1 >= 0 && cy3 + 1 < levelMap6.hei) {
                    if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                        if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                            if (levelMap6.hasColl(n3, n4 + 1)) {
                                flag6 = n3 >= 0 && n3 < levelMap6.wid && n4 - 1 >= 0 && n4 - 1 < levelMap6.hei && levelMap6.collisions[n3 + (n4 - 1) * levelMap6.wid] & 512 != 0;
                            } else {
                                flag6 = true;
                            }
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = false;
                }
                flag5 = !flag6;
            } else {
                flag5 = false;
            }
            if (!flag5) {
                break;
            }
            leftCount++;
        }
        return 1 + leftCount + rightCount >= 10;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.SewerTtcl.__eclids;
    }
}
